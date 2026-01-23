import 'package:dio/dio.dart';
import 'package:oxidized/oxidized.dart';
import 'package:rick_and_morty_explorer/src/core/utils/constants.dart';
import 'package:rick_and_morty_explorer/src/features/shared/data/models/response_characters_model.dart';
import 'package:rick_and_morty_explorer/src/features/home_screen/domain/repositories/character_repository.dart';

class CharacterRepositoryImpl implements CharacterRepository {
  final Dio _dio = Dio(BaseOptions(
    baseUrl: kBaseUrl,
  ));

  @override
  Future<Result<ResponseCharactersModel, DioException>> getAllCharacters() async {
    try {
      final response = await _dio.get('/character');

      if (response.statusCode == 200) {
        final data = ResponseCharactersModel.fromJson(response.data as Map<String, dynamic>);
        return Ok(data);
      }

      return Err(DioException(
        requestOptions: response.requestOptions,
        response: response,
        type: DioExceptionType.badResponse,
        error: 'Failed to fetch characters: ${response.statusCode}',
      ));
    } on DioException catch (e) {
      return Err(e);
    }
  }

  @override
  Future<Result<ResponseCharactersModel, String>> getPaginatedCharacters({
    required int page,
  }) async {
    try {
      final response = await _dio.get(
        '/character',
        queryParameters: {
          'page': page,
        },
      );

      if (response.statusCode == 200) {
        final data = ResponseCharactersModel.fromJson(response.data as Map<String, dynamic>);
        return Ok(data);
      }

      return Err('Failed to fetch characters: ${response.statusCode}');
    } on DioException catch (e) {
      return Err(e.message ?? 'An error occurred while fetching characters');
    } catch (e) {
      return Err('Unexpected error: $e');
    }
  }

  @override
  Future<Result<ResponseCharactersModel, String>> getFilteredCharacters({
    required int page,
    String? gender,
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'page': page,
      };

      if (gender != null && gender.isNotEmpty) {
        queryParams['gender'] = gender;
      }

      final response = await _dio.get(
        '/character',
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final data = ResponseCharactersModel.fromJson(
            response.data as Map<String, dynamic>);
        return Ok(data);
      }

      return Err('Failed to fetch characters: ${response.statusCode}');
    } on DioException catch (e) {
      return Err(e.message ?? 'An error occurred while fetching characters');
    } catch (e) {
      return Err('Unexpected error: $e');
    }
  }
}
