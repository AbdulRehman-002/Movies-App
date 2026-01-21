import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:movies/features/dashboard/presentation/views/dashboard_screen.dart';
import 'package:movies/features/dashboard/presentation/views/main_tab_screen.dart';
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
      ],
    );

    return router;
  }
}
