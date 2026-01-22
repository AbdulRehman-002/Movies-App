import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:movies/core/constants/api_constants.dart';
import 'package:movies/core/network/repository.dart';
import 'package:movies/core/utils/result.dart';
import 'package:movies/features/watch/data/models/genre_model.dart';
import 'package:movies/features/watch/domain/entities/movie_entity.dart';
import 'package:movies/features/watch/domain/entities/movie_response_entity.dart';
import 'package:movies/features/watch/domain/usecases/get_genres_usecase.dart';
import 'package:movies/features/watch/domain/usecases/get_upcoming_movies_usecase.dart';

part 'watch_event.dart';
part 'watch_state.dart';

class WatchBloc extends Bloc<WatchEvent, WatchState> {
  final GetUpcomingMoviesUseCase getUpcomingMoviesUseCase;
  final GetGenresUseCase getGenresUseCase;
  final Repository repository;
  int page = 1;
  List<GenreModel> _genres = [];
  late final TextEditingController searchController;
  final Map<int, String?> _genreImages = {}; // genreId -> imageUrl

  bool get isSearchActive => state.isSearchActive;

  WatchBloc({
    required this.getUpcomingMoviesUseCase,
    required this.getGenresUseCase,
    required this.repository,
  }) : super(WatchInitial()) {
    searchController = TextEditingController();

    on<ToggleSearch>((event, emit) {
      if (!event.isActive) {
        searchController.clear();
      } else {
        // When activating search, also clear the controller to ensure clean state
        searchController.clear();
      }
      // Load genres if search is being activated and genres aren't loaded yet
      if (event.isActive && _genres.isEmpty) {
        add(const LoadGenres());
      }
      if (state is WatchLoaded) {
        emit((state as WatchLoaded).copyWith(
          isSearchActive: event.isActive,
          searchQuery:
              null, // Always clear searchQuery when toggling search mode
          searchResults: [], // Always clear searchResults when toggling search mode
          isSearchLoading: false,
        ));
      } else if (state is WatchLoading) {
        emit(WatchLoading((state as WatchLoading).oldMovies,
            isFirstFetch: (state as WatchLoading).isFirstFetch,
            isSearchActive: event.isActive));
      } else if (state is WatchError) {
        emit(WatchError((state as WatchError).errorMsg,
            previousMovies: (state as WatchError).previousMovies,
            isSearchActive: event.isActive));
      } else if (state is WatchInitial) {
        emit(WatchInitial(isSearchActive: event.isActive));
      }
    });

    on<LoadGenres>((event, emit) async {
      // Load genres only once
      if (_genres.isNotEmpty) return;

      final result = await getGenresUseCase();

      switch (result) {
        case Success success:
          _genres = success.data.genres;
          if (state is WatchLoaded) {
            emit((state as WatchLoaded).copyWith(genres: _genres));
          }

          /// [Load genre images]
          add(LoadGenreImages(_genres));
        case ResultFailure failure:
          log('Failed to load genres: ${failure.message}');
      }
    });

    on<LoadGenreImages>((event, emit) async {
      if (event.genres.isEmpty) return;

      // Only load images for genres that don't have cached images
      final genresToLoad = event.genres
          .where((genre) => _genreImages[genre.id] == null)
          .toList();

      if (genresToLoad.isNotEmpty) {
        // Load images for genres that don't have cached images
        final imageFutures = genresToLoad.map((genre) async {
          try {
            final response = await repository.getGenreImage(genre.id);
            if (response != null && response.results.isNotEmpty) {
              // Pick a random movie from results
              final randomMovie = response
                  .results[math.Random().nextInt(response.results.length)];
              final imageUrl = randomMovie.backdropPath != null
                  ? ApiConstants.imagesBaseUrl + randomMovie.backdropPath!
                  : null;
              return MapEntry(genre.id, imageUrl);
            }
          } catch (e) {
            log('Failed to load image for genre ${genre.name}: $e');
          }
          return MapEntry(genre.id, null);
        });

        final results = await Future.wait(imageFutures);
        for (final result in results) {
          _genreImages[result.key] = result.value;
        }
      }

      // Update genres with cached image URLs
      final updatedGenres = _genres.map((genre) {
        return genre.copyWith(imageUrl: _genreImages[genre.id]);
      }).toList();

      // Emit updated state with genre images
      if (state is WatchLoaded) {
        emit((state as WatchLoaded).copyWith(
          genres: updatedGenres,
          genreImages: Map.from(_genreImages),
        ));
      }
    });

    on<LoadUpcomingMovies>((event, emit) async {
      if (state is WatchLoading) return;

      final currentState = state;
      var oldMovies = <MovieEntity>[];
      final currentIsSearchActive = state.isSearchActive;

      if (currentState is WatchLoaded) {
        oldMovies = currentState.movies;
      }

      emit(WatchLoading(oldMovies,
          isFirstFetch: page == 1, isSearchActive: currentIsSearchActive));

      final result = await getUpcomingMoviesUseCase(page);

      switch (result) {
        case Success<MovieResponseEntity> success:
          final movies = success.data.results;
          page++;
          emit(
            WatchLoaded(
              movies: oldMovies + movies,
              hasReachedMax: movies.isEmpty,
              genres: _genres,
              isSearchActive: currentIsSearchActive,
            ),
          );
        case ResultFailure<MovieResponseEntity> failure:
          emit(WatchError(failure.message,
              previousMovies: oldMovies,
              isSearchActive: currentIsSearchActive));
      }
    });

    on<SearchMovies>((event, emit) async {
      final trimmedQuery = event.query.trim();

      if (trimmedQuery.isEmpty) {
        // Clear search results if query is empty
        if (state is WatchLoaded) {
          emit((state as WatchLoaded).copyWith(
            searchResults: [],
            isSearchLoading: false,
            searchQuery: null,
          ));
        }
        return;
      }

      // Set loading state
      if (state is WatchLoaded) {
        emit((state as WatchLoaded).copyWith(
          isSearchLoading: true,
          searchQuery: trimmedQuery,
        ));
      }

      try {
        final response = await repository.searchMovies(trimmedQuery, page: 1);
        if (response != null && response.results.isNotEmpty) {
          if (state is WatchLoaded) {
            emit((state as WatchLoaded).copyWith(
              searchResults: response.results,
              isSearchLoading: false,
            ));
          }
        } else {
          // No results found
          if (state is WatchLoaded) {
            emit((state as WatchLoaded).copyWith(
              searchResults: [],
              isSearchLoading: false,
            ));
          }
        }
      } catch (e) {
        // Handle error - could emit an error state or just clear loading
        if (state is WatchLoaded) {
          emit((state as WatchLoaded).copyWith(
            searchResults: [],
            isSearchLoading: false,
          ));
        }
      }
    });
  }
}
