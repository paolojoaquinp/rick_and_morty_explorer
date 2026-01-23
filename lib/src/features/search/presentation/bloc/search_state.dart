part of 'search_bloc.dart';

sealed class SearchState extends Equatable {
  const SearchState();
  
  @override
  List<Object?> get props => [];
}

final class SearchInitial extends SearchState {
  final String? status;
  final String? gender;
  
  const SearchInitial({this.status, this.gender});
  
  @override
  List<Object?> get props => [status, gender];
}

class SearchLoadingState extends SearchState {
  final String? status;
  final String? gender;
  
  const SearchLoadingState({this.status, this.gender});
  
  @override
  List<Object?> get props => [status, gender];
}

class SearchLoadedState extends SearchState {
  final List<CharacterModel> characters;
  final String query;
  final String? status;
  final String? gender;
  
  const SearchLoadedState({
    required this.characters,
    required this.query,
    this.status,
    this.gender,
  });
  
  @override
  List<Object?> get props => [characters, query, status, gender];
}

class SearchEmptyState extends SearchState {
  final String query;
  final String? status;
  final String? gender;
  
  const SearchEmptyState({
    required this.query,
    this.status,
    this.gender,
  });
  
  @override
  List<Object?> get props => [query, status, gender];
}

class SearchErrorState extends SearchState {
  final String error;
  final String? status;
  final String? gender;
  
  const SearchErrorState({
    required this.error,
    this.status,
    this.gender,
  });
  
  @override
  List<Object?> get props => [error, status, gender];
}
