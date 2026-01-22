import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:movies/core/constants/app_colors.dart';
import 'package:movies/core/widgets/app_components.dart';
import 'package:movies/features/watch/data/models/genre_model.dart';

class GenreImageContainer extends StatelessWidget {
  const GenreImageContainer({
    super.key,
    this.height = 100,
    this.width = double.infinity,
    required this.genre,
  });

  final double height;
  final double width;
  final GenreModel genre;

  // Get a color based on genre name for visual distinction
  Color _getGenreColor(String genreName) {
    final colors = [
      AppColors.blueColor,
      AppColors.pinkColor,
      AppColors.purpleColor,
      AppColors.yellowColor,
      AppColors.blue2Color,
      Colors.orange,
      Colors.teal,
      Colors.indigo,
      Colors.cyan,
      Colors.lime,
    ];

    // Use genre name hash to get consistent color
    final hash = genreName.hashCode % colors.length;
    return colors[hash.abs()];
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Stack(
          children: [
            // Background image or gradient
            Positioned.fill(
              child: genre.imageUrl != null
                  ? CachedNetworkImage(
                      imageUrl: genre.imageUrl!,
                      height: height,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                            color: _getGenreColor(genre.name)
                                .withValues(alpha: 0.3),
                            child: const Center(
                              child: CircularProgressIndicator.adaptive(),
                            ),
                          ),
                      errorWidget: (context, url, error) =>
                          AppComponents().imageErrorWidget())
                  : Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            _getGenreColor(genre.name).withValues(alpha: 0.8),
                            _getGenreColor(genre.name).withValues(alpha: 0.4),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                    ),
            ),

            // Genre name overlay
            Align(
              alignment: Alignment.bottomLeft,
              child: Container(
                height: (height / 2) - 20,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.blackColor.withValues(alpha: 0.8),
                      AppColors.blackColor.withValues(alpha: 0.0),
                    ],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    genre.name,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.w600,
                        ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
