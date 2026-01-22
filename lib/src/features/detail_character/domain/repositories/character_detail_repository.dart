import 'package:dio/dio.dart';
import 'package:oxidized/oxidized.dart';
import 'package:rick_and_morty_explorer/src/features/shared/data/models/character_model.dart';

abstract class CharacterDetailRepository {
  Future<Result<CharacterModel, DioException>> getCharacterById(int id);
}
