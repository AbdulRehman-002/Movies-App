import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies/core/constants/app_colors.dart';
import 'package:movies/core/widgets/app_components.dart';
import 'package:movies/core/widgets/genre_container.dart';
import 'package:movies/features/movie_details/presentation/bloc/movie_detail_bloc.dart';
import 'package:movies/features/movie_details/presentation/components/sliver_appbar.dart';
import 'package:movies/features/watch/data/models/genre_model.dart';
import 'package:movies/features/watch/data/models/movie_model.dart';
import 'package:nb_utils/nb_utils.dart';

class MovieDetailsView extends StatefulWidget {
  const MovieDetailsView({
    super.key,
    required this.movie,
  });

  final MovieModel movie;

  @override
  State<MovieDetailsView> createState() => _MovieDetailsViewState();
}

class _MovieDetailsViewState extends State<MovieDetailsView> {
  late final MovieDetailBloc bloc;

  @override
  void initState() {
    bloc = context.read<MovieDetailBloc>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      bloc.add(LoadMovieDetails(movieId: widget.movie.id));
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MovieDetailBloc, MovieDetailState>(
      bloc: bloc,
      builder: (context, state) {
        final title = Text(
          widget.movie.originalTitle,
          style: Theme.of(context)
              .textTheme
              .headlineLarge
              ?.copyWith(color: Colors.white),
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        );

        return Scaffold(
          body: CustomScrollView(
            slivers: [
              MySliverAppBar(
                title: title,
                movie: widget.movie,
                isTrailerLoading: state is MovieDetailLoading,
                videoId: state is MovieDetailLoaded ? state.videoKey : null,
              ),
              SliverPadding(
                padding: EdgeInsets.all(20),
                sliver: SliverList.list(
                  children: [
                    Text(
                      "Genres",
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                    20.height,
                    if (state is MovieDetailLoading)
                      const Center(child: CircularProgressIndicator.adaptive())
                    else if (state is MovieDetailLoaded)
                      Wrap(
                        runSpacing: 7,
                        spacing: 7,
                        children: widget.movie.genreIds.map((genreId) {
                          final genre = state.genres.firstWhere(
                            (genre) => genre.id == genreId,
                            orElse: () => GenreModel(
                                id: 0, name: 'Unknown', color: AppColors.red),
                          );
                          return GenreContainer(genre: genre);
                        }).toList(),
                      )
                    else if (state is MovieDetailError)
                      Center(
                        child: Text(
                          'Failed to load genres: ${state.message}',
                          style: const TextStyle(color: Colors.red),
                        ),
                      ),
                    AppComponents().spacedDivider,
                    Text(
                      "Overview",
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                    20.height,
                    Text(
                      widget.movie.overview,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.greyColor,
                          ),
                    ),
                    20.height,
                    Text(
                      "Image Gallery",
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                    10.height,
                    if (state is MovieDetailLoaded && state.images.isNotEmpty)
                      SizedBox(
                        height: 400, // Fixed height for the grid
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: GridView.builder(
                            physics:
                                const NeverScrollableScrollPhysics(), // Disable scrolling
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    mainAxisSpacing: 10,
                                    crossAxisSpacing: 10,
                                    childAspectRatio: 1.2),
                            itemCount: state.images.length,
                            itemBuilder: (context, index) {
                              return Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5),
                                    image: DecorationImage(
                                      image: CachedNetworkImageProvider(
                                          state.images[index].fullImageUrl),
                                      fit: BoxFit.cover,
                                    )),
                              );
                            },
                          ),
                        ),
                      )
                    else if (state is MovieDetailLoaded && state.images.isEmpty)
                      const Center(
                        child: Text("No Images Found"),
                      ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
