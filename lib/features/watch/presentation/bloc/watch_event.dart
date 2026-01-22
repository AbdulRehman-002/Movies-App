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

class LoadGenres extends WatchEvent {
  const LoadGenres();
}

class LoadGenreImages extends WatchEvent {
  final List<GenreModel> genres;

  const LoadGenreImages(this.genres);

  @override
  List<Object> get props => [genres];
}

class ToggleSearch extends WatchEvent {
  final bool isActive;

  const ToggleSearch(this.isActive);

  @override
  List<Object> get props => [isActive];
}

class SearchMovies extends WatchEvent {
  final String query;

  const SearchMovies(this.query);

  @override
  List<Object> get props => [query];
}
