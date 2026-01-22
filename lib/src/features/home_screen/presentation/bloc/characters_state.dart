part of 'characters_bloc.dart';

sealed class CharactersState extends Equatable {
  const CharactersState();
}

final class CharactersInitial extends CharactersState {
  @override
  List<Object> get props => [];
}

class CharactersLoadingState extends CharactersState {
  const CharactersLoadingState();
  
  @override
  List<Object> get props => [];  
}

class CharactersDataLoadedState extends CharactersState {
  final List<CharacterModel> characters;
  final bool isLoadingMore;

  const CharactersDataLoadedState({
    required this.characters,
    required this.isLoadingMore,
  });

  CharactersDataLoadedState copyWith({
    List<CharacterModel>? characters,
    bool? isLoadingMore,
  }) {
    return CharactersDataLoadedState(
      characters: characters ?? this.characters,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object> get props => [characters, isLoadingMore];
}

class CharactersEmptyDataState extends CharactersState {
  const CharactersEmptyDataState();

  @override
  List<Object> get props => [];
}

class CharactersErrorState extends CharactersState {
  const CharactersErrorState({required this.error});

  final String error;

  @override
  List<Object> get props => [error];
}
