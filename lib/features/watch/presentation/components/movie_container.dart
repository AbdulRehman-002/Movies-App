import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:movies/core/constants/api_constants.dart';
import 'package:movies/core/constants/app_colors.dart';
import 'package:movies/core/routing/app_routes.dart';
import 'package:movies/core/widgets/app_components.dart';
import 'package:movies/features/watch/domain/entities/movie_entity.dart';

class MovieContainer extends StatelessWidget {
  const MovieContainer(
      {super.key,
      this.height = 180,
      this.width = double.infinity,
      required this.movie});

  final double height;
  final double width;

  final MovieEntity movie;

  @override
  Widget build(BuildContext context) {
    String imagePath = movie.backdropPath ?? movie.posterPath ?? "";
    String imageUrl = ApiConstants.imagesBaseUrl + imagePath;
    return SizedBox(
      height: height,
      width: width,
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () {
          context.push(AppRoutes.movieDetails, extra: {'movie': movie});
        },
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: GridTile(
            footer: Container(
              height: (height / 2) - 20,
              padding: EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.blackColor,
                    AppColors.blackColor.withValues(alpha: 0.1)
                  ],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  movie.originalTitle,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: AppColors.white,
                      ),
                ),
              ),
            ),
            child: Hero(
              tag: imagePath,
              child: CachedNetworkImage(
                  imageUrl: imageUrl,
                  fit: BoxFit.fill,
                  progressIndicatorBuilder: (context, url, progress) {
                    return Center(
                      child: CircularProgressIndicator(
                        value: progress.progress,
                      ),
                    );
                  },
                  errorWidget: (context, url, error) =>
                      AppComponents().imageErrorWidget()),
            ),
          ),
        ),
      ),
    );
  }
}
