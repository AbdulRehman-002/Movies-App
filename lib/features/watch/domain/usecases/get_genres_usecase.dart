import 'package:movies/core/utils/result.dart';
import 'package:movies/features/watch/data/models/genre_response_model.dart';
import 'package:movies/features/watch/domain/repositories/genre_repository.dart';

class GetGenresUseCase {
  final GenreRepository repository;

  GetGenresUseCase(this.repository);

  Future<Result<GenreResponseModel>> call() {
    return repository.getGenres();
  }
}