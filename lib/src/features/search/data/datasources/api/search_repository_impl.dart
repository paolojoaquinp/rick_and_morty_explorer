import 'package:dio/dio.dart';
import 'package:oxidized/oxidized.dart';
import 'package:rick_and_morty_explorer/src/core/utils/constants.dart';
import 'package:rick_and_morty_explorer/src/features/shared/data/models/info_model.dart';
import 'package:rick_and_morty_explorer/src/features/shared/data/models/response_characters_model.dart';
import 'package:rick_and_morty_explorer/src/features/search/domain/repositories/search_repository.dart';

class SearchRepositoryImpl implements SearchRepository {
  final Dio _dio = Dio(BaseOptions(
    baseUrl: kBaseUrl,
  ));

  @override
  Future<Result<ResponseCharactersModel, String>> searchCharacters({
    String? name,
    String? status,
    String? species,
    String? type,
    String? gender,
  }) async {
    try {
      final queryParams = <String, dynamic>{};

      if (name != null && name.isNotEmpty) {
        queryParams['name'] = name;
      }
      if (status != null && status.isNotEmpty) {
        queryParams['status'] = status;
      }
      if (species != null && species.isNotEmpty) {
        queryParams['species'] = species;
      }
      if (type != null && type.isNotEmpty) {
        queryParams['type'] = type;
      }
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

      return Err('Failed to search characters: ${response.statusCode}');
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        // API returns 404 when no characters found
        return Ok(ResponseCharactersModel(
          info: InfoModel(count: 0, pages: 0),
          results: const [],
        ));
      }
      return Err(e.message ?? 'An error occurred while searching characters');
    } catch (e) {
      return Err('Unexpected error: $e');
    }
  }
}
