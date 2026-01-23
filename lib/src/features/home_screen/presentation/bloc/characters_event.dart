part of 'characters_bloc.dart';

sealed class CharactersEvent extends Equatable {
  const CharactersEvent();
}

class CharactersInitialEvent extends CharactersEvent {
  const CharactersInitialEvent();
  
  @override
  List<Object> get props => [];
}

class CharactersLoadDataEvent extends CharactersEvent {
  const CharactersLoadDataEvent();
  
  @override
  List<Object> get props => [];
}

class LoadMoreCharactersEvent extends CharactersEvent {
  const LoadMoreCharactersEvent();
  
  @override
  List<Object?> get props => [];
}

class CharactersFilterByGenderEvent extends CharactersEvent {
  final String? gender;
  
  const CharactersFilterByGenderEvent({this.gender});
  
  @override
  List<Object?> get props => [gender];
}
