import 'package:movies/core/errors/exceptions.dart';
import 'package:movies/core/network/repository.dart';
import 'package:movies/features/watch/data/models/genre_response_model.dart';

abstract class GenreRemoteDataSource {
  Future<GenreResponseModel> getGenres();
}

class GenreRemoteDataSourceImpl implements GenreRemoteDataSource {
  final Repository repository;

  GenreRemoteDataSourceImpl({required this.repository});

  @override
  Future<GenreResponseModel> getGenres() async {
    try {
      final response = await repository.getGenres();
      if (response == null) {
        throw ServerException('Failed to get genres: No response');
      }
      return response;
    } catch (e) {
      if (e is AppException) {
        rethrow;
      }
      throw ServerException('Failed to get genres: ${e.toString()}');
    }
  }
}