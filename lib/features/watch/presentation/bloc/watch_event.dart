part of 'watch_bloc.dart';

abstract class WatchEvent extends Equatable {
  const WatchEvent();

  @override
  List<Object> get props => [];
}

class LoadUpcomingMovies extends WatchEvent {
  final int page;

  const LoadUpcomingMovies({this.page = 1});

  @override
  List<Object> get props => [page];
}
