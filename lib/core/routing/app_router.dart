import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:movies/core/injection/injection_container.dart';
import 'package:movies/features/dashboard/presentation/views/dashboard_screen.dart';
import 'package:movies/features/dashboard/presentation/views/main_tab_screen.dart';
import 'package:movies/features/movie_details/presentation/bloc/movie_detail_bloc.dart';
import 'package:movies/features/movie_details/presentation/views/movie_details_screen.dart';
import 'package:movies/features/movie_details/presentation/views/trailer_screen.dart';
import 'package:movies/features/seat_booking/seat_booking_screen.dart';
import 'package:movies/features/watch/data/models/movie_model.dart';
import 'package:movies/features/watch/presentation/views/watch_screen.dart';

import 'app_routes.dart';
import 'page_transitions.dart';

class AppRouter {
  static GoRouter createRouter() {
    final router = GoRouter(
      initialLocation: AppRoutes.initialRoute,
      redirect: (context, state) {
        return null;
      },
      routes: [
        GoRoute(
          path: AppRoutes.mainTab,
          pageBuilder: (context, state) => PageTransitions.fade(
            context,
            state,
            MainTabScreen(),
          ),
          routes: [
            GoRoute(
              path: AppRoutes.dashboard.replaceFirst('/', ''),
              pageBuilder: (context, state) => PageTransitions.fade(
                context,
                state,
                DashboardScreen(),
              ),
            ),
            GoRoute(
              path: AppRoutes.watch.replaceFirst('/', ''),
              pageBuilder: (context, state) => PageTransitions.fade(
                context,
                state,
                const WatchScreen(),
              ),
            ),
            GoRoute(
              path: AppRoutes.mediaLibrary.replaceFirst('/', ''),
              pageBuilder: (context, state) => PageTransitions.fade(
                context,
                state,
                const Center(child: Text('Media Library Screen')),
              ),
            ),
            GoRoute(
              path: AppRoutes.more.replaceFirst('/', ''),
              pageBuilder: (context, state) => PageTransitions.fade(
                context,
                state,
                const Center(child: Text('More Screen')),
              ),
            ),
          ],
        ),
        GoRoute(
          path: AppRoutes.booking,
          pageBuilder: (context, state) {
            Map<String, dynamic>? extra =
                state.extra as Map<String, dynamic>? ?? {};
            MovieModel movie;
            if (extra['movie'] != null && extra['movie'] is MovieModel) {
              movie = extra['movie'] as MovieModel;
            } else {
              movie = MovieModel(
                  id: 0,
                  originalTitle: 'Unknown',
                  overview: 'No overview available',
                  posterPath: null,
                  backdropPath: null,
                  releaseDate: '',
                  voteAverage: 0.0,
                  adult: false,
                  genreIds: [],
                  originalLanguage: '',
                  popularity: 0,
                  title: '',
                  video: false,
                  voteCount: 0);
            }
            return PageTransitions.fade(
              context,
              state,
              SeatBookingScreen(movie: movie),
            );
          },
        ),
        GoRoute(
          path: AppRoutes.movieDetails,
          pageBuilder: (context, state) {
            MovieModel movie;
            Map<String, dynamic>? extra =
                state.extra as Map<String, dynamic>? ?? {};
            if (extra['movie'] != null && extra['movie'] is MovieModel) {
              movie = extra['movie'] as MovieModel;
            } else {
              movie = MovieModel(
                  id: 0,
                  originalTitle: 'Unknown',
                  overview: 'No overview available',
                  posterPath: null,
                  backdropPath: null,
                  releaseDate: '',
                  voteAverage: 0.0,
                  adult: false,
                  genreIds: [],
                  originalLanguage: '',
                  popularity: 0,
                  title: '',
                  video: false,
                  voteCount: 0);
            }
            return PageTransitions.fade(
                context,
                state,
                BlocProvider(
                  create: (context) => sl<MovieDetailBloc>(),
                  child: MovieDetailsView(movie: movie),
                ));
          },
        ),
        GoRoute(
          path: AppRoutes.trailerScreen,
          pageBuilder: (context, state) {
            final extra = state.extra as Map<String, dynamic>?;
            final videoId = extra?['videoId'] as String?;
            if (videoId != null && videoId.isNotEmpty) {
              return PageTransitions.fade(
                context,
                state,
                TrailerScreen(videoId),
              );
            }
            return PageTransitions.fade(
              context,
              state,
              const Scaffold(body: Center(child: Text('Video ID not found'))),
            );
          },
        ),
      ],
    );

    return router;
  }
}
