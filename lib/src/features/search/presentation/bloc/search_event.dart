part of 'search_bloc.dart';

sealed class SearchEvent extends Equatable {
  const SearchEvent();

  @override
  List<Object?> get props => [];
}

class SearchCharactersEvent extends SearchEvent {
  final String query;
  final String? status;
  final String? gender;
  
  const SearchCharactersEvent({
    required this.query,
    this.status,
    this.gender,
  });
  
  @override
  List<Object?> get props => [query, status, gender];
}

class UpdateFiltersEvent extends SearchEvent {
  final String? status;
  final String? gender;
  
  const UpdateFiltersEvent({
    this.status,
    this.gender,
  });
  
  @override
  List<Object?> get props => [status, gender];
}

class ClearSearchEvent extends SearchEvent {
  const ClearSearchEvent();
}
