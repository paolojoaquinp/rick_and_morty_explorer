import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:oxidized/oxidized.dart';
import 'package:rick_and_morty_explorer/src/features/search/domain/repositories/search_repository.dart';
import 'package:rick_and_morty_explorer/src/features/search/presentation/bloc/search_bloc.dart';
import 'package:rick_and_morty_explorer/src/features/shared/data/models/character_model.dart';
import 'package:rick_and_morty_explorer/src/features/shared/data/models/info_model.dart';
import 'package:rick_and_morty_explorer/src/features/shared/data/models/location_model.dart';
import 'package:rick_and_morty_explorer/src/features/shared/data/models/response_characters_model.dart';

// Mock classes
class MockSearchRepository extends Mock implements SearchRepository {}

// Mock data
final mockLocation = const LocationModel(name: 'Earth', url: 'https://api.com');

final mockCharacters = [
  CharacterModel(
    id: 1,
    name: 'Rick Sanchez',
    status: 'Alive',
    species: 'Human',
    type: '',
    gender: 'Male',
    origin: mockLocation,
    location: mockLocation,
    image: 'https://rickandmortyapi.com/api/character/avatar/1.jpeg',
    episode: ['https://rickandmortyapi.com/api/episode/1'],
    url: 'https://rickandmortyapi.com/api/character/1',
    created: DateTime(2017, 11, 4),
  ),
  CharacterModel(
    id: 2,
    name: 'Morty Smith',
    status: 'Alive',
    species: 'Human',
    type: '',
    gender: 'Male',
    origin: mockLocation,
    location: mockLocation,
    image: 'https://rickandmortyapi.com/api/character/avatar/2.jpeg',
    episode: ['https://rickandmortyapi.com/api/episode/1'],
    url: 'https://rickandmortyapi.com/api/character/2',
    created: DateTime(2017, 11, 4),
  ),
  CharacterModel(
    id: 3,
    name: 'Summer Smith',
    status: 'Alive',
    species: 'Human',
    type: '',
    gender: 'Female',
    origin: mockLocation,
    location: mockLocation,
    image: 'https://rickandmortyapi.com/api/character/avatar/3.jpeg',
    episode: ['https://rickandmortyapi.com/api/episode/1'],
    url: 'https://rickandmortyapi.com/api/character/3',
    created: DateTime(2017, 11, 4),
  ),
];

final mockInfo = const InfoModel(count: 3, pages: 1, next: null, prev: null);

final mockResponse = ResponseCharactersModel(
  info: mockInfo,
  results: mockCharacters,
);

final emptyResponse = const ResponseCharactersModel(
  info: InfoModel(count: 0, pages: 0, next: null, prev: null),
  results: [],
);

// Generate large dataset for stress tests
List<CharacterModel> generateLargeDataset(int count) {
  return List.generate(
    count,
    (index) => CharacterModel(
      id: index + 100,
      name: 'Character $index',
      status: index.isEven ? 'Alive' : 'Dead',
      species: 'Human',
      type: '',
      gender: index.isEven ? 'Male' : 'Female',
      origin: mockLocation,
      location: mockLocation,
      image: 'https://rickandmortyapi.com/api/character/avatar/${index + 100}.jpeg',
      episode: ['https://rickandmortyapi.com/api/episode/1'],
      url: 'https://rickandmortyapi.com/api/character/${index + 100}',
      created: DateTime(2017, 11, 4),
    ),
  );
}

void main() {
  group('SearchBloc', () {
    late SearchRepository searchRepository;
    late SearchBloc searchBloc;

    setUp(() {
      searchRepository = MockSearchRepository();
      searchBloc = SearchBloc(searchRepository: searchRepository);
    });

    tearDown(() {
      searchBloc.close();
    });

    test('initial state is SearchInitial', () {
      expect(searchBloc.state, isA<SearchInitial>());
    });

    // ============= BASIC SEARCH TESTS =============

    group('SearchCharactersEvent', () {
      blocTest<SearchBloc, SearchState>(
        'emits [LoadingState, LoadedState] when search is successful',
        build: () {
          when(() => searchRepository.searchCharacters(
                name: 'Rick',
                status: null,
                species: null,
                type: null,
                gender: null,
              )).thenAnswer((_) async => Result.ok(mockResponse));
          return searchBloc;
        },
        act: (bloc) => bloc.add(const SearchCharactersEvent(query: 'Rick')),
        expect: () => [
          isA<SearchLoadingState>(),
          isA<SearchLoadedState>(),
        ],
        verify: (_) {
          verify(() => searchRepository.searchCharacters(
                name: 'Rick',
                status: null,
                species: null,
                type: null,
                gender: null,
              )).called(1);
        },
      );

      blocTest<SearchBloc, SearchState>(
        'emits [LoadingState, ErrorState] when search fails',
        build: () {
          when(() => searchRepository.searchCharacters(
                name: 'error',
                status: null,
                species: null,
                type: null,
                gender: null,
              )).thenAnswer((_) async => const Result.err('Network error'));
          return searchBloc;
        },
        act: (bloc) => bloc.add(const SearchCharactersEvent(query: 'error')),
        expect: () => [
          isA<SearchLoadingState>(),
          isA<SearchErrorState>(),
        ],
      );

      blocTest<SearchBloc, SearchState>(
        'emits [LoadingState, EmptyState] when no results found',
        build: () {
          when(() => searchRepository.searchCharacters(
                name: 'nonexistent',
                status: null,
                species: null,
                type: null,
                gender: null,
              )).thenAnswer((_) async => Result.ok(emptyResponse));
          return searchBloc;
        },
        act: (bloc) => bloc.add(const SearchCharactersEvent(query: 'nonexistent')),
        expect: () => [
          isA<SearchLoadingState>(),
          isA<SearchEmptyState>(),
        ],
      );

      blocTest<SearchBloc, SearchState>(
        'returns to SearchInitial when query is empty and no filters',
        build: () => searchBloc,
        act: (bloc) => bloc.add(const SearchCharactersEvent(query: '')),
        expect: () => [isA<SearchInitial>()],
      );
    });

    // ============= FILTER TESTS =============

    group('Filter combinations', () {
      blocTest<SearchBloc, SearchState>(
        'searches with status filter only (no query)',
        build: () {
          when(() => searchRepository.searchCharacters(
                name: null,
                status: 'alive',
                species: null,
                type: null,
                gender: null,
              )).thenAnswer((_) async => Result.ok(mockResponse));
          return searchBloc;
        },
        act: (bloc) => bloc.add(const SearchCharactersEvent(
          query: '',
          status: 'alive',
        )),
        expect: () => [
          isA<SearchLoadingState>(),
          isA<SearchLoadedState>(),
        ],
      );

      blocTest<SearchBloc, SearchState>(
        'searches with gender filter only (no query)',
        build: () {
          when(() => searchRepository.searchCharacters(
                name: null,
                status: null,
                species: null,
                type: null,
                gender: 'female',
              )).thenAnswer((_) async => Result.ok(mockResponse));
          return searchBloc;
        },
        act: (bloc) => bloc.add(const SearchCharactersEvent(
          query: '',
          gender: 'female',
        )),
        expect: () => [
          isA<SearchLoadingState>(),
          isA<SearchLoadedState>(),
        ],
      );

      blocTest<SearchBloc, SearchState>(
        'searches with query + status + gender combined',
        build: () {
          when(() => searchRepository.searchCharacters(
                name: 'Rick',
                status: 'alive',
                species: null,
                type: null,
                gender: 'male',
              )).thenAnswer((_) async => Result.ok(mockResponse));
          return searchBloc;
        },
        act: (bloc) => bloc.add(const SearchCharactersEvent(
          query: 'Rick',
          status: 'alive',
          gender: 'male',
        )),
        expect: () => [
          isA<SearchLoadingState>(),
          isA<SearchLoadedState>(),
        ],
      );
    });

    // ============= CLEAR SEARCH TEST =============

    group('ClearSearchEvent', () {
      blocTest<SearchBloc, SearchState>(
        'clears search and returns to SearchInitial',
        build: () => searchBloc,
        seed: () => const SearchLoadedState(
          characters: [],
          query: 'Rick',
          status: 'alive',
          gender: 'male',
        ),
        act: (bloc) => bloc.add(const ClearSearchEvent()),
        expect: () => [isA<SearchInitial>()],
      );
    });

    // ============= UPDATE FILTERS TEST =============

    group('UpdateFiltersEvent', () {
      blocTest<SearchBloc, SearchState>(
        'updates filters and triggers new search',
        build: () {
          when(() => searchRepository.searchCharacters(
                name: any(named: 'name'),
                status: 'dead',
                species: null,
                type: null,
                gender: 'female',
              )).thenAnswer((_) async => Result.ok(mockResponse));
          return searchBloc;
        },
        act: (bloc) => bloc.add(const UpdateFiltersEvent(
          status: 'dead',
          gender: 'female',
        )),
        expect: () => [
          isA<SearchLoadingState>(),
          isA<SearchLoadedState>(),
        ],
      );
    });

    // ============= STRESS TESTS =============

    group('Stress tests', () {
      blocTest<SearchBloc, SearchState>(
        'handles large result set (100+ characters)',
        build: () {
          final largeResponse = ResponseCharactersModel(
            info: const InfoModel(count: 150, pages: 3, next: 'next', prev: null),
            results: generateLargeDataset(100),
          );
          when(() => searchRepository.searchCharacters(
                name: 'large',
                status: null,
                species: null,
                type: null,
                gender: null,
              )).thenAnswer((_) async => Result.ok(largeResponse));
          return searchBloc;
        },
        act: (bloc) => bloc.add(const SearchCharactersEvent(query: 'large')),
        expect: () => [
          isA<SearchLoadingState>(),
          isA<SearchLoadedState>(),
        ],
        verify: (_) {
          final state = searchBloc.state as SearchLoadedState;
          expect(state.characters.length, 100);
        },
      );

      blocTest<SearchBloc, SearchState>(
        'handles special characters in query (unicode, spaces)',
        build: () {
          when(() => searchRepository.searchCharacters(
                name: 'Mr. Meeseeks 🔵',
                status: null,
                species: null,
                type: null,
                gender: null,
              )).thenAnswer((_) async => Result.ok(mockResponse));
          return searchBloc;
        },
        act: (bloc) => bloc.add(const SearchCharactersEvent(query: 'Mr. Meeseeks 🔵')),
        expect: () => [
          isA<SearchLoadingState>(),
          isA<SearchLoadedState>(),
        ],
      );

      blocTest<SearchBloc, SearchState>(
        'handles rapid consecutive searches (debounce simulation)',
        build: () {
          when(() => searchRepository.searchCharacters(
                name: any(named: 'name'),
                status: null,
                species: null,
                type: null,
                gender: null,
              )).thenAnswer((_) async => Result.ok(mockResponse));
          return searchBloc;
        },
        act: (bloc) async {
          bloc.add(const SearchCharactersEvent(query: 'R'));
          await Future.delayed(const Duration(milliseconds: 50));
          bloc.add(const SearchCharactersEvent(query: 'Ri'));
          await Future.delayed(const Duration(milliseconds: 50));
          bloc.add(const SearchCharactersEvent(query: 'Ric'));
          await Future.delayed(const Duration(milliseconds: 50));
          bloc.add(const SearchCharactersEvent(query: 'Rick'));
        },
        wait: const Duration(milliseconds: 300),
        expect: () => [
          // Multiple loading/loaded states from rapid searches
          isA<SearchLoadingState>(),
          isA<SearchLoadedState>(),
          isA<SearchLoadingState>(),
          isA<SearchLoadedState>(),
          isA<SearchLoadingState>(),
          isA<SearchLoadedState>(),
          isA<SearchLoadingState>(),
          isA<SearchLoadedState>(),
        ],
      );
    });

    // ============= STATE PROPERTY TESTS =============

    group('State properties', () {
      blocTest<SearchBloc, SearchState>(
        'preserves filters in SearchLoadedState',
        build: () {
          when(() => searchRepository.searchCharacters(
                name: 'Rick',
                status: 'alive',
                species: null,
                type: null,
                gender: 'male',
              )).thenAnswer((_) async => Result.ok(mockResponse));
          return searchBloc;
        },
        act: (bloc) => bloc.add(const SearchCharactersEvent(
          query: 'Rick',
          status: 'alive',
          gender: 'male',
        )),
        verify: (_) {
          final state = searchBloc.state as SearchLoadedState;
          expect(state.status, 'alive');
          expect(state.gender, 'male');
          expect(state.query, 'Rick');
          expect(state.characters, isNotEmpty);
        },
      );

      blocTest<SearchBloc, SearchState>(
        'preserves filters in SearchEmptyState',
        build: () {
          when(() => searchRepository.searchCharacters(
                name: 'xyz',
                status: 'dead',
                species: null,
                type: null,
                gender: 'unknown',
              )).thenAnswer((_) async => Result.ok(emptyResponse));
          return searchBloc;
        },
        act: (bloc) => bloc.add(const SearchCharactersEvent(
          query: 'xyz',
          status: 'dead',
          gender: 'unknown',
        )),
        verify: (_) {
          final state = searchBloc.state as SearchEmptyState;
          expect(state.status, 'dead');
          expect(state.gender, 'unknown');
          expect(state.query, 'xyz');
        },
      );

      blocTest<SearchBloc, SearchState>(
        'preserves filters in SearchErrorState',
        build: () {
          when(() => searchRepository.searchCharacters(
                name: 'error',
                status: 'alive',
                species: null,
                type: null,
                gender: 'female',
              )).thenAnswer((_) async => const Result.err('Error'));
          return searchBloc;
        },
        act: (bloc) => bloc.add(const SearchCharactersEvent(
          query: 'error',
          status: 'alive',
          gender: 'female',
        )),
        verify: (_) {
          final state = searchBloc.state as SearchErrorState;
          expect(state.status, 'alive');
          expect(state.gender, 'female');
          expect(state.error, 'Error');
        },
      );
    });
  });
}
