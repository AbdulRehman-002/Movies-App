import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:movies/core/network/repository.dart';
import 'package:movies/core/utils/result.dart';
import 'package:movies/features/watch/data/models/genre_model.dart';
import 'package:movies/features/watch/data/models/genre_response_model.dart';
import 'package:movies/features/watch/data/models/movie_images_model.dart';
import 'package:movies/features/watch/domain/usecases/get_genres_usecase.dart';

// Events
abstract class MovieDetailEvent extends Equatable {
  const MovieDetailEvent();

  @override
  List<Object?> get props => [];
}

class LoadMovieDetails extends MovieDetailEvent {
  final int movieId;

  const LoadMovieDetails({required this.movieId});

  @override
  List<Object?> get props => [movieId];
}

// States
abstract class MovieDetailState extends Equatable {
  const MovieDetailState();

  @override
  List<Object?> get props => [];
}

class MovieDetailInitial extends MovieDetailState {}

class MovieDetailLoading extends MovieDetailState {}

class MovieDetailLoaded extends MovieDetailState {
  final List<GenreModel> genres;
  final String? videoKey;
  final List<MovieImage> images;

  const MovieDetailLoaded({
    required this.genres,
    this.videoKey,
    required this.images,
  });

  @override
  List<Object?> get props => [genres, videoKey, images];
}

class MovieDetailError extends MovieDetailState {
  final String message;

  const MovieDetailError({required this.message});

  @override
  List<Object?> get props => [message];
}

// Bloc
class MovieDetailBloc extends Bloc<MovieDetailEvent, MovieDetailState> {
  final GetGenresUseCase getGenresUseCase;
  final Repository repository;

  MovieDetailBloc({required this.getGenresUseCase, required this.repository})
      : super(MovieDetailInitial()) {
    on<LoadMovieDetails>((event, emit) async {
      emit(MovieDetailLoading());

      try {
        // Load genres, trailer, and images concurrently
        final results = await Future.wait([
          getGenresUseCase(),
          _loadTrailer(event.movieId),
          _loadImages(event.movieId),
        ]);

        final genresResult = results[0] as Result<GenreResponseModel>;
        final trailerResult = results[1] as Result<String?>;
        final imagesResult = results[2] as Result<List<MovieImage>>;

        switch (genresResult) {
          case Success<GenreResponseModel> success:
            final videoKey = (trailerResult as Success<String?>).data;
            final images = (imagesResult as Success<List<MovieImage>>).data;
            emit(MovieDetailLoaded(
              genres: success.data.genres,
              videoKey: videoKey,
              images: images,
            ));
          case ResultFailure<GenreResponseModel> failure:
            emit(MovieDetailError(message: failure.message));
        }
      } catch (e) {
        emit(MovieDetailError(message: 'Failed to load movie details'));
      }
    });
  }

  Future<Result<String?>> _loadTrailer(int movieId) async {
    try {
      final response = await repository.getMovieTrailers(movieId);
      if (response != null && response.results.isNotEmpty) {
        // Get the first trailer (index 0) as requested
        return Success<String?>(response.results[0].key);
      } else {
        return const Success<String?>(null);
      }
    } catch (e) {
      return const Success<String?>(null);
    }
  }

  Future<Result<List<MovieImage>>> _loadImages(int movieId) async {
    try {
      final response = await repository.getMovieImages(movieId);
      if (response != null) {
        // Get combined images (backdrops + posters)
        return Success<List<MovieImage>>(response.allImages);
      } else {
        return const Success<List<MovieImage>>([]);
      }
    } catch (e) {
      return const Success<List<MovieImage>>([]);
    }
  }
}
