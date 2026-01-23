part of 'search_bloc.dart';

sealed class SearchState extends Equatable {
  const SearchState();
  
  @override
  List<Object?> get props => [];
}

final class SearchInitial extends SearchState {}

class SearchLoadingState extends SearchState {
  const SearchLoadingState();
}

class SearchLoadedState extends SearchState {
  final List<CharacterModel> characters;
  final String query;
  
  const SearchLoadedState({
    required this.characters,
    required this.query,
  });
  
  @override
  List<Object?> get props => [characters, query];
}

class SearchEmptyState extends SearchState {
  final String query;
  
  const SearchEmptyState({required this.query});
  
  @override
  List<Object?> get props => [query];
}

class SearchErrorState extends SearchState {
  final String error;
  
  const SearchErrorState({required this.error});
  
  @override
  List<Object?> get props => [error];
}
