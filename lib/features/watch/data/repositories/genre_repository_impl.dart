import 'package:movies/core/utils/result.dart';
import 'package:movies/features/watch/data/datasources/genre_remote_data_source.dart';
import 'package:movies/features/watch/data/models/genre_response_model.dart';
import 'package:movies/features/watch/domain/repositories/genre_repository.dart';

class GenreRepositoryImpl implements GenreRepository {
  final GenreRemoteDataSource remoteDataSource;

  GenreRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Result<GenreResponseModel>> getGenres() async {
    try {
      final response = await remoteDataSource.getGenres();
      return Success<GenreResponseModel>(response);
    } catch (e) {
      return ResultFailure<GenreResponseModel>(e.toString());
    }
  }
}
