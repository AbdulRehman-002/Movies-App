import 'package:movies/core/utils/result.dart';
import 'package:movies/features/watch/domain/entities/movie_response_entity.dart';

abstract class WatchRepository {
  Future<Result<MovieResponseEntity>> getUpcomingMovies(int page);
}
