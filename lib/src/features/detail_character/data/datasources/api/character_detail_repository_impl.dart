import 'package:dio/dio.dart';
import 'package:oxidized/oxidized.dart';
import 'package:rick_and_morty_explorer/src/core/utils/constants.dart';
import 'package:rick_and_morty_explorer/src/features/shared/data/models/character_model.dart';
import 'package:rick_and_morty_explorer/src/features/detail_character/domain/repositories/character_detail_repository.dart';

class CharacterDetailRepositoryImpl implements CharacterDetailRepository {
  final Dio _dio = Dio(BaseOptions(
    baseUrl: kBaseUrl,
  ));

  @override
  Future<Result<CharacterModel, DioException>> getCharacterById(int id) async {
    try {
      final response = await _dio.get('/character/$id');

      if (response.statusCode == 200) {
        final data = CharacterModel.fromJson(response.data as Map<String, dynamic>);
        return Ok(data);
      }

      return Err(DioException(
        requestOptions: response.requestOptions,
        response: response,
        type: DioExceptionType.badResponse,
        error: 'Failed to fetch character detail: ${response.statusCode}',
      ));
    } on DioException catch (e) {
      return Err(e);
    }
  }
}
