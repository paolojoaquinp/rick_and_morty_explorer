part of 'search_bloc.dart';

sealed class SearchState extends Equatable {
  /// Current status filter (nullable for "All")
  final String? status;
  
  /// Current gender filter (nullable for "All")
  final String? gender;
  
  const SearchState({this.status, this.gender});
  
  @override
  List<Object?> get props => [status, gender];
}

final class SearchInitial extends SearchState {
  const SearchInitial({super.status, super.gender});
}

class SearchLoadingState extends SearchState {
  const SearchLoadingState({super.status, super.gender});
}

class SearchLoadedState extends SearchState {
  final List<CharacterModel> characters;
  final String query;
  
  const SearchLoadedState({
    required this.characters,
    required this.query,
    super.status,
    super.gender,
  });
  
  @override
  List<Object?> get props => [characters, query, status, gender];
}

class SearchEmptyState extends SearchState {
  final String query;
  
  const SearchEmptyState({
    required this.query,
    super.status,
    super.gender,
  });
  
  @override
  List<Object?> get props => [query, status, gender];
}

class SearchErrorState extends SearchState {
  final String error;
  
  const SearchErrorState({
    required this.error,
    super.status,
    super.gender,
  });
  
  @override
  List<Object?> get props => [error, status, gender];
}
