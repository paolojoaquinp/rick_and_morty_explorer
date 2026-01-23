import 'package:oxidized/oxidized.dart';
import 'package:rick_and_morty_explorer/src/features/shared/data/models/response_characters_model.dart';

abstract class SearchRepository {
  Future<Result<ResponseCharactersModel, String>> searchCharacters({
    String? name,
    String? status,
    String? species,
    String? type,
    String? gender,
  });
}
