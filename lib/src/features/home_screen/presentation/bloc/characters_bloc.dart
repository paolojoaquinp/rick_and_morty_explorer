import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_and_morty_explorer/src/features/shared/data/models/character_model.dart';
import 'package:rick_and_morty_explorer/src/features/home_screen/domain/repositories/character_repository.dart';

part 'characters_event.dart';
part 'characters_state.dart';

class CharactersBloc extends Bloc<CharactersEvent, CharactersState> {
  CharactersBloc({required this.characterRepository}) : super(CharactersInitial()) {
    on<CharactersInitialEvent>(_onCharactersInitialEvent);
    on<LoadMoreCharactersEvent>(_onLoadMoreCharactersEvent);
    on<CharactersLoadDataEvent>(_onCharactersLoadDataEvent);
    on<CharactersFilterByGenderEvent>(_onCharactersFilterByGenderEvent);
  }

  final CharacterRepository characterRepository;
  int _currentPage = 1;
  bool _isLoadingMore = false;
  String? _currentGender;

  Future<void> _onCharactersInitialEvent(
    CharactersInitialEvent event,
    Emitter<CharactersState> emit,
  ) async {
    emit(const CharactersLoadingState());
    _currentPage = 1;
    _currentGender = null;
    final results = await characterRepository.getPaginatedCharacters(
      page: _currentPage,
    );

    results.when(
      ok: (data) {
        if (data.results.isNotEmpty) {
          emit(CharactersDataLoadedState(
            characters: data.results,
            isLoadingMore: false,
            currentGender: _currentGender,
          ));
        } else {
          emit(const CharactersEmptyDataState());
        }
      },
      err: (err) => emit(CharactersErrorState(error: err)),
    );
  }

  Future<void> _onLoadMoreCharactersEvent(
    LoadMoreCharactersEvent event,
    Emitter<CharactersState> emit,
  ) async {
    if (state is! CharactersDataLoadedState || _isLoadingMore) return;

    final currentState = state as CharactersDataLoadedState;
    
    try {
      _isLoadingMore = true;
      emit(currentState.copyWith(isLoadingMore: true));
      
      _currentPage++;
      final results = await characterRepository.getFilteredCharacters(
        page: _currentPage,
        gender: _currentGender,
      );

      results.when(
        ok: (data) async {
          if (data.results.isEmpty) {
            // No more characters available
            emit(currentState.copyWith(isLoadingMore: false));
            return;
          }
          emit(CharactersDataLoadedState(
            characters: [...currentState.characters, ...data.results],
            isLoadingMore: false,
            currentGender: _currentGender,
          ));
        },
        err: (err) {
          _currentPage--; // Revert page increment on error
          emit(currentState.copyWith(isLoadingMore: false));
          // Optionally emit temporary error state
          emit(CharactersErrorState(error: err));
          emit(currentState); // Return to previous state
        },
      );
    } finally {
      _isLoadingMore = false;
    }
  }

  Future<void> _onCharactersLoadDataEvent(
      CharactersLoadDataEvent event, Emitter<CharactersState> emit) async {
    try {
      emit(const CharactersLoadingState());
      final results = await characterRepository.getAllCharacters();
      results.when(
        ok: (data) {
          if (data.results.isNotEmpty) {
            emit(CharactersDataLoadedState(
              characters: data.results,
              isLoadingMore: false,
            ));
          } else {
            emit(const CharactersEmptyDataState());
          }
        },
        err: (err) {
          emit(CharactersErrorState(error: err.toString()));
        },
      );
    } catch (e) {
      emit(CharactersErrorState(error: e.toString()));
    }
  }

  Future<void> _onCharactersFilterByGenderEvent(
    CharactersFilterByGenderEvent event,
    Emitter<CharactersState> emit,
  ) async {
    emit(const CharactersLoadingState());
    _currentPage = 1;
    _currentGender = event.gender;

    final results = await characterRepository.getFilteredCharacters(
      page: _currentPage,
      gender: _currentGender,
    );

    results.when(
      ok: (data) {
        if (data.results.isNotEmpty) {
          emit(CharactersDataLoadedState(
            characters: data.results,
            isLoadingMore: false,
            currentGender: _currentGender,
          ));
        } else {
          emit(const CharactersEmptyDataState());
        }
      },
      err: (err) => emit(CharactersErrorState(error: err)),
    );
  }
}
