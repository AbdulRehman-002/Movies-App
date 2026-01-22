import 'package:movies/core/utils/result.dart';
import 'package:movies/features/watch/data/models/genre_response_model.dart';

abstract class GenreRepository {
  Future<Result<GenreResponseModel>> getGenres();
}