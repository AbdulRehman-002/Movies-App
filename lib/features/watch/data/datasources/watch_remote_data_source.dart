import 'package:movies/core/errors/exceptions.dart';
import 'package:movies/core/network/repository.dart';
import 'package:movies/features/watch/data/models/movie_response_model.dart';

abstract class WatchRemoteDataSource {
  Future<MovieResponseModel> getUpcomingMovies(int page);
}

class WatchRemoteDataSourceImpl implements WatchRemoteDataSource {
  final Repository repository;

  WatchRemoteDataSourceImpl({required this.repository});

  @override
  Future<MovieResponseModel> getUpcomingMovies(int page) async {
    try {
      final response = await repository.getUpcomingMovies(page: page);
      if (response == null) {
        throw ServerException('Failed to get home data: No response');
      }
      return response;
    } catch (e) {
      if (e is AppException) {
        rethrow;
      }
      throw ServerException('Failed to get home data: ${e.toString()}');
    }
  }
}
