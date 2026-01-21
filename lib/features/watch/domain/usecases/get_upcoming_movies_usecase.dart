import 'package:movies/core/utils/result.dart';
import 'package:movies/features/watch/domain/entities/movie_response_entity.dart';
import 'package:movies/features/watch/domain/repositories/watch_repository.dart';

class GetUpcomingMoviesUseCase {
  final WatchRepository repository;

  GetUpcomingMoviesUseCase(this.repository);

  Future<Result<MovieResponseEntity>> call(int page) async {
    return repository.getUpcomingMovies(page);
  }
}
