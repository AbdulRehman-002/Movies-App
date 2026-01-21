import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:movies/core/utils/result.dart';
import 'package:movies/features/watch/domain/entities/movie_entity.dart';
import 'package:movies/features/watch/domain/entities/movie_response_entity.dart';
import 'package:movies/features/watch/domain/usecases/get_upcoming_movies_usecase.dart';

part 'watch_event.dart';
part 'watch_state.dart';

class WatchBloc extends Bloc<WatchEvent, WatchState> {
  final GetUpcomingMoviesUseCase getUpcomingMoviesUseCase;
  int page = 1;

  WatchBloc({required this.getUpcomingMoviesUseCase}) : super(WatchInitial()) {
    on<LoadUpcomingMovies>((event, emit) async {
      if (state is WatchLoading) return;

      final currentState = state;
      var oldMovies = <MovieEntity>[];

      if (currentState is WatchLoaded) {
        oldMovies = currentState.movies;
      }

      emit(WatchLoading(oldMovies, isFirstFetch: page == 1));

      final result = await getUpcomingMoviesUseCase(page);

      switch (result) {
        case Success<MovieResponseEntity> success:
          final movies = success.data.results;
          page++;
          emit(
            WatchLoaded(
              movies: oldMovies + movies,
              hasReachedMax: movies.isEmpty,
            ),
          );
        case ResultFailure<MovieResponseEntity> failure:
          emit(WatchError(failure.message, previousMovies: oldMovies));
      }
    });
  }
}
