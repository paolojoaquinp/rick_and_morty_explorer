import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:rick_and_morty_explorer/src/features/shared/data/models/character_model.dart';
import 'package:rick_and_morty_explorer/src/features/search/domain/repositories/search_repository.dart';

part 'search_event.dart';
part 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final SearchRepository searchRepository;
  
  String? _currentStatus;
  String? _currentGender;
  String _currentQuery = '';

  SearchBloc({required this.searchRepository}) : super(const SearchInitial()) {
    on<SearchCharactersEvent>(
      _onSearchCharacters,
      transformer: restartable(),
    );
    on<UpdateFiltersEvent>(_onUpdateFilters);
    on<ClearSearchEvent>(_onClearSearch);
  }

  Future<void> _onSearchCharacters(
    SearchCharactersEvent event,
    Emitter<SearchState> emit,
  ) async {
    _currentQuery = event.query;
    _currentStatus = event.status ?? _currentStatus;
    _currentGender = event.gender ?? _currentGender;
    
    if (_currentQuery.isEmpty && _currentStatus == null && _currentGender == null) {
      emit(SearchInitial(status: _currentStatus, gender: _currentGender));
      return;
    }

    emit(SearchLoadingState(status: _currentStatus, gender: _currentGender));

    final results = await searchRepository.searchCharacters(
      name: _currentQuery.isNotEmpty ? _currentQuery : null,
      status: _currentStatus,
      gender: _currentGender,
    );

    results.when(
      ok: (data) {
        if (data.results.isEmpty) {
          emit(SearchEmptyState(
            query: _currentQuery,
            status: _currentStatus,
            gender: _currentGender,
          ));
        } else {
          emit(SearchLoadedState(
            characters: data.results,
            query: _currentQuery,
            status: _currentStatus,
            gender: _currentGender,
          ));
        }
      },
      err: (error) => emit(SearchErrorState(
        error: error,
        status: _currentStatus,
        gender: _currentGender,
      )),
    );
  }

  Future<void> _onUpdateFilters(
    UpdateFiltersEvent event,
    Emitter<SearchState> emit,
  ) async {
    _currentStatus = event.status;
    _currentGender = event.gender;
    
    // Trigger search with current query and new filters
    add(SearchCharactersEvent(
      query: _currentQuery,
      status: _currentStatus,
      gender: _currentGender,
    ));
  }

  void _onClearSearch(
    ClearSearchEvent event,
    Emitter<SearchState> emit,
  ) {
    _currentQuery = '';
    emit(SearchInitial(status: _currentStatus, gender: _currentGender));
  }
}
