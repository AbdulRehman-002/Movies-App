import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:movies/core/constants/api_constants.dart';
import 'package:movies/core/constants/app_colors.dart';
import 'package:movies/core/routing/app_routes.dart';
import 'package:movies/core/widgets/app_components.dart';
import 'package:movies/core/widgets/button.dart';
import 'package:movies/features/movie_details/presentation/components/invisible_header.dart';
import 'package:movies/features/watch/data/models/movie_model.dart';
import 'package:nb_utils/nb_utils.dart';

class CustomSliverAppBar extends StatelessWidget {
  const CustomSliverAppBar(
      {super.key,
      required this.movie,
      this.videoId,
      required this.isTrailerLoading});

  final MovieModel movie;
  final String? videoId;
  final bool isTrailerLoading;

  String formatDateToLong(String date) {
    try {
      final DateTime parsedDate = DateTime.parse(date);
      return DateFormat('MMMM d, yyyy').format(parsedDate);
    } catch (e) {
      return date; // fallback if parsing fails
    }
  }

  Widget titleWidget(BuildContext context) {
    return Text(
      movie.originalTitle,
      style: Theme.of(context)
          .textTheme
          .headlineLarge
          ?.copyWith(color: Colors.white),
      textAlign: TextAlign.center,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }

  @override
  Widget build(BuildContext context) {
    String imagePath = movie.backdropPath ?? movie.posterPath ?? "";
    String imageUrl = ApiConstants.imagesBaseUrl + imagePath;
    return SliverAppBar(
      automaticallyImplyLeading: false,
      elevation: 0,
      centerTitle: false,
      backgroundColor: AppColors.primaryColor,
      title: IconButton(
        style: IconButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: AppColors.white,
        ),
        onPressed: () {
          GoRouter.of(context).pop();
        },
        icon: const Icon(
          Icons.arrow_back_ios_new_rounded,
        ),
      ),
      expandedHeight: 440,
      pinned: true,
      titleSpacing: 0,
      floating: false,
      flexibleSpace: FlexibleSpaceBar(
        expandedTitleScale: 1,
        title: InvisibleExpandedHeader(
          minHeight: 220,
          replacement: Padding(
            padding: EdgeInsets.all(30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Center(child: titleWidget(context)),
                Text(
                  "In Theaters ${formatDateToLong(movie.releaseDate)}",
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(color: AppColors.white),
                  textAlign: TextAlign.center,
                ),
                10.height,
                MyButton(
                  onTap: () {
                    context.push(AppRoutes.booking, extra: {'movie': movie});
                  },
                  height: 50,
                  text: "Get Tickets",
                ),
                10.height,
                MyButton(
                  onTap: () {
                    context.push(AppRoutes.trailerScreen,
                        extra: {'videoId': videoId});
                  },
                  backgroundColor: Colors.transparent,
                  borderColor: AppColors.blueColor,
                  height: 50,
                  width: double.infinity,
                  text: isTrailerLoading
                      ? "Loading..."
                      : videoId != null
                          ? "Watch Trailer"
                          : "Trailer not found",
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.play_arrow_rounded,
                        color: AppColors.white,
                      ),
                      8.width,
                      Expanded(
                        child: Text(
                          isTrailerLoading
                              ? "Loading..."
                              : videoId != null
                                  ? "Watch Trailer"
                                  : "Trailer not found",
                          style: const TextStyle(color: AppColors.white),
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          child: titleWidget(context),
        ),
        centerTitle: true,
        background: GridTile(
          footer: Container(
            width: double.infinity,
            height: 350,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.blackColor,
                  Colors.black.withValues(alpha: 0),
                ],
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
              ),
            ),
          ),
          child: Hero(
            tag: imagePath,
            transitionOnUserGestures: true,
            child: CachedNetworkImage(
              width: double.infinity,
              imageUrl: imageUrl,
              fit: BoxFit.cover,
              progressIndicatorBuilder: (context, url, progress) {
                return CircularProgressIndicator.adaptive(
                  value: progress.progress,
                );
              },
              errorWidget: (context, url, error) =>
                  AppComponents().imageErrorWidget(),
            ),
          ),
        ),
      ),
    );
  }
}
