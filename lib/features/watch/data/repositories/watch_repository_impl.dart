import 'package:movies/core/errors/exceptions.dart';
import 'package:movies/core/utils/result.dart';
import 'package:movies/features/watch/data/datasources/watch_remote_data_source.dart';
import 'package:movies/features/watch/data/models/movie_response_model.dart';
import 'package:movies/features/watch/domain/entities/movie_response_entity.dart';
import 'package:movies/features/watch/domain/repositories/watch_repository.dart';

class WatchRepositoryImpl implements WatchRepository {
  final WatchRemoteDataSource remoteDataSource;

  WatchRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Result<MovieResponseEntity>> getUpcomingMovies(int page) async {
    try {
      final MovieResponseModel movieResponseModel =
          await remoteDataSource.getUpcomingMovies(page);
      return Success<MovieResponseEntity>(movieResponseModel);
    } on NetworkException catch (e) {
      return ResultFailure<MovieResponseEntity>(e.message);
    } on ServerException catch (e) {
      return ResultFailure<MovieResponseEntity>(e.message);
    } catch (e) {
      return const ResultFailure<MovieResponseEntity>(
        'Unexpected error while fetching upcoming movies',
      );
    }
  }
}
