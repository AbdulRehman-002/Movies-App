import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:movies/core/constants/app_colors.dart';
import 'package:movies/core/constants/app_icons.dart';
import 'package:movies/core/injection/injection_container.dart';
import 'package:movies/features/dashboard/presentation/bloc/dashboard_bloc.dart';
import 'package:movies/features/dashboard/presentation/views/dashboard_screen.dart';
import 'package:movies/features/seat_booking/seat_booking_screen.dart';
import 'package:movies/features/watch/presentation/views/watch_screen.dart';

class MainTabScreen extends StatelessWidget {
  MainTabScreen({super.key});
  final List<Widget> screens = [
    DashboardScreen(),
    const WatchScreen(),
    Scaffold(
        body: const Center(child: Text('Media Library Screen In Progress...'))),
    Scaffold(
        body: const Center(child: Text('More Library Screen In Progress...'))),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<DashboardBloc>(),
      child: BlocBuilder<DashboardBloc, DashboardState>(
        builder: (context, state) {
          int currentIndex = 0;
          if (state is DashboardTabChanged) {
            currentIndex = state.tabIndex;
          }

          return Scaffold(
            body: PageTransitionSwitcher(
              transitionBuilder: (child, primaryAnimation, secondaryAnimation) {
                return FadeThroughTransition(
                  animation: primaryAnimation,
                  secondaryAnimation: secondaryAnimation,
                  child: child,
                );
              },
              child: screens[currentIndex],
            ),
            extendBody: false,
            bottomNavigationBar: Container(
              padding: const EdgeInsets.only(top: 10),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20)),
                  color: AppColors.primaryColor),
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20)),
                child: Theme(
                  data: Theme.of(context).copyWith(
                    splashColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    splashFactory: NoSplash.splashFactory,
                  ),
                  child: BottomNavigationBar(
                    currentIndex: currentIndex,
                    iconSize: 4,
                    onTap: (index) {
                      context.read<DashboardBloc>().add(TabChange(index));
                    },
                    items: [
                      buildBottomNavigationBarItem(
                          iconPath: AppIcons.dashboardIcon,
                          label: 'Dashboard',
                          isActive: currentIndex == 0),
                      buildBottomNavigationBarItem(
                          iconPath: AppIcons.watchIcon,
                          label: 'Watch',
                          isActive: currentIndex == 1),
                      buildBottomNavigationBarItem(
                          iconPath: AppIcons.libraryIcon,
                          label: 'Media Library',
                          isActive: currentIndex == 2),
                      buildBottomNavigationBarItem(
                          iconPath: AppIcons.moreIcon,
                          label: 'More',
                          isActive: currentIndex == 3),
                    ],
                    selectedItemColor: AppColors.white,
                    unselectedItemColor: AppColors.greyColor,
                    selectedIconTheme:
                        const IconThemeData(color: AppColors.white, size: 24),
                    selectedLabelStyle: const TextStyle(
                        fontSize: 10, height: 1.5, fontWeight: FontWeight.bold),
                    unselectedLabelStyle: const TextStyle(
                        fontSize: 10, height: 1.5, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  BottomNavigationBarItem buildBottomNavigationBarItem(
      {required String iconPath,
      required String label,
      required bool isActive}) {
    return BottomNavigationBarItem(
      icon: SvgPicture.asset(
        iconPath,
        colorFilter: ColorFilter.mode(
          isActive ? AppColors.white : AppColors.greyColor,
          BlendMode.srcIn,
        ),
      ),
      label: label,
    );
  }
}
