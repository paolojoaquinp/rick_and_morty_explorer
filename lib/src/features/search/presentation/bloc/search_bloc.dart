import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:rick_and_morty_explorer/src/features/shared/data/models/character_model.dart';
import 'package:rick_and_morty_explorer/src/features/search/domain/repositories/search_repository.dart';

part 'search_event.dart';
part 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final SearchRepository searchRepository;

  SearchBloc({required this.searchRepository}) : super(SearchInitial()) {
    on<SearchCharactersEvent>(_onSearchCharacters);
    on<ClearSearchEvent>(_onClearSearch);
  }

  Future<void> _onSearchCharacters(
    SearchCharactersEvent event,
    Emitter<SearchState> emit,
  ) async {
    if (event.query.isEmpty) {
      emit(SearchInitial());
      return;
    }

    emit(const SearchLoadingState());

    final results = await searchRepository.searchCharacters(
      name: event.query,
    );

    results.when(
      ok: (data) {
        if (data.results.isEmpty) {
          emit(SearchEmptyState(query: event.query));
        } else {
          emit(SearchLoadedState(
            characters: data.results,
            query: event.query,
          ));
        }
      },
      err: (error) => emit(SearchErrorState(error: error)),
    );
  }

  void _onClearSearch(
    ClearSearchEvent event,
    Emitter<SearchState> emit,
  ) {
    emit(SearchInitial());
  }
}
