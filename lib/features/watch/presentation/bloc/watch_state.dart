part of 'watch_bloc.dart';

abstract class WatchState extends Equatable {
  const WatchState();

  @override
  List<Object> get props => [];
}

class WatchInitial extends WatchState {}

class WatchLoading extends WatchState {
  final List<MovieEntity> oldMovies;
  final bool isFirstFetch;

  const WatchLoading(this.oldMovies, {this.isFirstFetch = false});

  @override
  List<Object> get props => [oldMovies, isFirstFetch];
}

class WatchLoaded extends WatchState {
  final List<MovieEntity> movies;
  final bool hasReachedMax;

  const WatchLoaded({required this.movies, this.hasReachedMax = false});

  WatchLoaded copyWith({
    List<MovieEntity>? movies,
    bool? hasReachedMax,
  }) {
    return WatchLoaded(
      movies: movies ?? this.movies,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    );
  }

  @override
  List<Object> get props => [movies, hasReachedMax];
}

class WatchError extends WatchState {
  final String errorMsg;
  final List<MovieEntity>? previousMovies;

  const WatchError(this.errorMsg, {this.previousMovies});

  @override
  List<Object> get props => [errorMsg, previousMovies ?? []];
}
