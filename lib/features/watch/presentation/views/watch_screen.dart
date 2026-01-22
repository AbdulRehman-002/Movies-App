import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies/core/injection/injection_container.dart';
import 'package:movies/features/watch/presentation/bloc/watch_bloc.dart';
import 'package:movies/features/watch/presentation/components/all_genres_view.dart';
import 'package:movies/features/watch/presentation/components/movie_container.dart';
import 'package:movies/features/watch/presentation/components/my_app_bar.dart';
import 'package:movies/features/watch/presentation/components/search_component.dart';
import 'package:nb_utils/nb_utils.dart';

class WatchScreen extends StatefulWidget {
  const WatchScreen({super.key});

  @override
  State<WatchScreen> createState() => _WatchScreenState();
}

class _WatchScreenState extends State<WatchScreen> {
  final ScrollController _scrollController = ScrollController();
  late final WatchBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = sl<WatchBloc>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _bloc.add(const LoadGenres());
        _bloc.add(const LoadUpcomingMovies());
      }
    });
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _bloc.close();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      final state = _bloc.state;
      if (state is WatchLoaded && !state.hasReachedMax) {
        _bloc.add(const LoadUpcomingMovies());
      } else if (state is WatchLoading && !state.isFirstFetch) {
        //
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<WatchBloc>.value(
      value: _bloc,
      child: Scaffold(
        appBar: MyAppBar(
          searchController: _bloc.searchController,
        ),
        body: BlocConsumer<WatchBloc, WatchState>(
          bloc: _bloc,
          listener: (context, state) {
            if (state is WatchError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.errorMsg),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          builder: (context, state) {
            // Show search results when there's a search query
            if (state.isSearchActive &&
                state is WatchLoaded &&
                state.searchQuery != null &&
                state.searchQuery!.isNotEmpty) {
              if (state.isSearchLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state.searchResults.isNotEmpty) {
                return SearchComponent();
              } else {
                return const Center(
                  child: Text(
                    "No movies found",
                    style: TextStyle(color: Colors.grey),
                  ),
                );
              }
            }

            // Show genres view when search is active but no query
            if (state.isSearchActive) {
              if (state is WatchLoaded && state.genres.isNotEmpty) {
                return AllGenresView(genres: state.genres);
              } else {
                return const Center(child: CircularProgressIndicator());
              }
            }

            if (state is WatchInitial ||
                (state is WatchLoading && state.isFirstFetch)) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is WatchError && state.previousMovies == null) {
              return Center(child: Text(state.errorMsg));
            }

            if (state is WatchError && state.previousMovies != null) {
              return RefreshIndicator(
                onRefresh: () async {
                  _bloc.add(const LoadUpcomingMovies());
                  await Future.delayed(const Duration(milliseconds: 500));
                },
                child: ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(
                    parent: BouncingScrollPhysics(),
                  ),
                  controller: _scrollController,
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  cacheExtent: 500,
                  itemCount: state.previousMovies!.length,
                  itemBuilder: (context, index) {
                    final movie = state.previousMovies![index];
                    return MovieContainer(movie: movie).paddingBottom(20);
                  },
                ).paddingSymmetric(vertical: 16),
              );
            }

            if (state is WatchLoaded) {
              if (state.movies.isEmpty) {
                return RefreshIndicator(
                  onRefresh: () async {
                    _bloc.add(const LoadUpcomingMovies());
                    await Future.delayed(const Duration(milliseconds: 500));
                  },
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: SizedBox(
                      height: MediaQuery.of(context).size.height * 0.7,
                      child: const Center(
                        child: Text('No movies found'),
                      ),
                    ),
                  ),
                );
              }

              return RefreshIndicator(
                onRefresh: () async {
                  _bloc.add(const LoadUpcomingMovies());
                  await Future.delayed(const Duration(milliseconds: 500));
                },
                child: ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(
                    parent: BouncingScrollPhysics(),
                  ),
                  controller: _scrollController,
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  cacheExtent: 500,
                  itemCount:
                      state.movies.length + (!state.hasReachedMax ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index == state.movies.length) {
                      return const Padding(
                        padding: EdgeInsets.all(16.0),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }

                    final movie = state.movies[index];
                    return MovieContainer(movie: movie).paddingBottom(20);
                  },
                ).paddingSymmetric(vertical: 16),
              );
            }

            if (state is WatchLoading && !state.isFirstFetch) {
              return RefreshIndicator(
                onRefresh: () async {
                  _bloc.add(const LoadUpcomingMovies());
                  await Future.delayed(const Duration(milliseconds: 500));
                },
                child: ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(
                      parent: BouncingScrollPhysics()),
                  controller: _scrollController,
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  cacheExtent: 500,
                  itemCount: state.oldMovies.length + 1,
                  itemBuilder: (context, index) {
                    if (index == state.oldMovies.length) {
                      return const Padding(
                        padding: EdgeInsets.all(16.0),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }

                    final movie = state.oldMovies[index];
                    return MovieContainer(movie: movie).paddingBottom(20);
                  },
                ).paddingSymmetric(vertical: 16),
              );
            }

            return const Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}
