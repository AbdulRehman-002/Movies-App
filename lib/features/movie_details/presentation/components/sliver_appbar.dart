import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:movies/core/constants/api_constants.dart';
import 'package:movies/core/constants/app_colors.dart';
import 'package:movies/core/routing/app_routes.dart';
import 'package:movies/core/widgets/button.dart';
import 'package:movies/features/movie_details/presentation/components/invisible_header.dart';
import 'package:movies/features/movie_details/presentation/views/trailer_screen.dart';
import 'package:movies/features/watch/data/models/movie_model.dart';
import 'package:nb_utils/nb_utils.dart';

class MySliverAppBar extends StatelessWidget {
  const MySliverAppBar(
      {super.key,
      required this.title,
      required this.movie,
      this.videoId,
      required this.isTrailerLoading});

  final Widget title;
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
          minHeight: 170,
          replacement: Padding(
            padding: EdgeInsets.all(40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Center(child: title),
                Text(
                  "In Theaters ${formatDateToLong(movie.releaseDate)}",
                  // "In Theaters ${movie.releaseDate}",
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(color: AppColors.white),
                  textAlign: TextAlign.center,
                ),
                10.height,
                MyButton(
                  onTap: () {
                    context.push(AppRoutes.booking);
                    // locator<NavigationService>()
                    //     .navigateToSeatBookingView(movie: movie);
                  },
                  height: 50,
                  text: "Get Tickets",
                ),
                10.height,
                MyButton(
                  onTap: () {},
                  backgroundColor: Colors.transparent,
                  borderColor: AppColors.blueColor,
                  height: 50,
                  text: "",
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.play_arrow_rounded,
                        color: AppColors.white,
                      ),
                      10.width,
                      Text(
                        isTrailerLoading
                            ? "Loading..."
                            : videoId != null
                                ? "Watch Trailer"
                                : "Trailer not found",
                        style: TextStyle(color: AppColors.white),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          child: title,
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
                  Colors.black.withOpacity(0),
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
            ),
          ),
        ),
      ),
    );
  }
}
