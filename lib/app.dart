import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movies/core/constants/app_colors.dart';
import 'package:movies/core/constants/app_constants.dart';
import 'package:movies/core/injection/injection_container.dart' as di;

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  late final GoRouter router;

  @override
  void initState() {
    super.initState();
    router = di.sl<GoRouter>();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      routerConfig: router,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primaryColor,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.surface,
        textTheme: TextTheme(
          headlineSmall:
              GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold),
          headlineMedium:
              GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold),
          headlineLarge:
              GoogleFonts.poppins(fontSize: 26, fontWeight: FontWeight.bold),
          displaySmall:
              GoogleFonts.poppins(fontSize: 30, fontWeight: FontWeight.bold),
          displayMedium:
              GoogleFonts.poppins(fontSize: 32, fontWeight: FontWeight.bold),
          displayLarge:
              GoogleFonts.poppins(fontSize: 34, fontWeight: FontWeight.bold),
          bodyLarge: GoogleFonts.poppins(fontSize: 18, height: 1.5),
          bodyMedium: GoogleFonts.poppins(fontSize: 16, height: 1.4),
          bodySmall: GoogleFonts.poppins(fontSize: 14, height: 1.3),
          labelLarge: GoogleFonts.poppins(fontSize: 16, height: 1.5),
          labelMedium: GoogleFonts.poppins(fontSize: 14, height: 1.4),
          labelSmall: GoogleFonts.poppins(fontSize: 12, height: 1.3),
          titleSmall: GoogleFonts.poppins(fontSize: 12, height: 1.3),
          titleMedium: GoogleFonts.poppins(fontSize: 14, height: 1.4),
          titleLarge: GoogleFonts.poppins(fontSize: 16, height: 1.5),
        ),
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: AppColors.primaryColor,
          elevation: 0,
          selectedItemColor: AppColors.white,
          unselectedItemColor: AppColors.greyColor,
          showUnselectedLabels: true,
          type: BottomNavigationBarType.fixed,
        ),
      ),
    );
  }
}
