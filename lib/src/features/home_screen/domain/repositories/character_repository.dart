import 'package:dio/dio.dart';
import 'package:oxidized/oxidized.dart';
import 'package:rick_and_morty_explorer/src/features/shared/data/models/response_characters_model.dart';

abstract class CharacterRepository {
  Future<Result<ResponseCharactersModel, DioException>> getAllCharacters();
  Future<Result<ResponseCharactersModel, String>> getPaginatedCharacters({
    required int page,
  });
  Future<Result<ResponseCharactersModel, String>> getFilteredCharacters({
    required int page,
    String? gender,
  });
}
