part of 'watch_bloc.dart';

abstract class WatchState extends Equatable {
  final bool isSearchActive;

  const WatchState({this.isSearchActive = false});

  @override
  List<Object> get props => [isSearchActive];
}

class WatchInitial extends WatchState {
  const WatchInitial({super.isSearchActive = false});
}

class WatchLoading extends WatchState {
  final List<MovieEntity> oldMovies;
  final bool isFirstFetch;

  const WatchLoading(this.oldMovies,
      {this.isFirstFetch = false, super.isSearchActive = false});

  @override
  List<Object> get props => [oldMovies, isFirstFetch, isSearchActive];
}

class WatchLoaded extends WatchState {
  final List<MovieEntity> movies;
  final bool hasReachedMax;
  final List<GenreModel> genres;
  final Map<int, String?> genreImages; // genreId -> imageUrl
  final List<MovieEntity> searchResults;
  final bool isSearchLoading;
  final String? searchQuery;

  const WatchLoaded({
    required this.movies,
    this.hasReachedMax = false,
    this.genres = const [],
    this.genreImages = const {},
    this.searchResults = const [],
    this.isSearchLoading = false,
    this.searchQuery,
    super.isSearchActive = false,
  });

  WatchLoaded copyWith({
    List<MovieEntity>? movies,
    bool? hasReachedMax,
    List<GenreModel>? genres,
    Map<int, String?>? genreImages,
    List<MovieEntity>? searchResults,
    bool? isSearchLoading,
    String? searchQuery,
    bool? isSearchActive,
  }) {
    return WatchLoaded(
      movies: movies ?? this.movies,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      genres: genres ?? this.genres,
      genreImages: genreImages ?? this.genreImages,
      searchResults: searchResults ?? this.searchResults,
      isSearchLoading: isSearchLoading ?? this.isSearchLoading,
      searchQuery: searchQuery ?? this.searchQuery,
      isSearchActive: isSearchActive ?? this.isSearchActive,
    );
  }

  @override
  List<Object> get props => [
        movies,
        hasReachedMax,
        genres,
        genreImages,
        searchResults,
        isSearchLoading,
        searchQuery ?? '',
        isSearchActive
      ];
}

class WatchError extends WatchState {
  final String errorMsg;
  final List<MovieEntity>? previousMovies;

  const WatchError(this.errorMsg,
      {this.previousMovies, super.isSearchActive = false});

  @override
  List<Object> get props => [errorMsg, previousMovies ?? [], isSearchActive];
}
