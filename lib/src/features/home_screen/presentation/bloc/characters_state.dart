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
  final String? currentGender;

  const CharactersDataLoadedState({
    required this.characters,
    required this.isLoadingMore,
    this.currentGender,
  });

  CharactersDataLoadedState copyWith({
    List<CharacterModel>? characters,
    bool? isLoadingMore,
    String? currentGender,
  }) {
    return CharactersDataLoadedState(
      characters: characters ?? this.characters,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      currentGender: currentGender ?? this.currentGender,
    );
  }

  @override
  List<Object?> get props => [characters, isLoadingMore, currentGender];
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
