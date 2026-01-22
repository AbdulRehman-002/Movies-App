import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:movies/core/constants/app_colors.dart';
import 'package:movies/core/constants/app_icons.dart';
import 'package:movies/core/widgets/my_textfield.dart';
import 'package:movies/features/watch/presentation/bloc/watch_bloc.dart';

class MyAppBar extends StatefulWidget implements PreferredSizeWidget {
  final TextEditingController searchController;
  const MyAppBar({super.key, required this.searchController});

  @override
  State<MyAppBar> createState() => _MyAppBarState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _MyAppBarState extends State<MyAppBar> {
  @override
  void dispose() {
    // Don't dispose the controller here as it's managed by the bloc
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WatchBloc, WatchState>(
      builder: (context, state) {
        final isSearchActive = state.isSearchActive;

        return AppBar(
          title: isSearchActive
              ? null
              : const Text(
                  "Watch",
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
          backgroundColor: AppColors.primaryColor,
          foregroundColor: AppColors.white,
          centerTitle: false,
          actions: [
            AnimatedCrossFade(
              firstChild: IconButton(
                style: IconButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  foregroundColor: AppColors.white,
                ),
                onPressed: () {
                  context.read<WatchBloc>().add(const ToggleSearch(true));
                },
                icon: SvgPicture.asset(
                  AppIcons.searchIcon,
                  colorFilter: const ColorFilter.mode(
                    Colors.white,
                    BlendMode.srcIn,
                  ),
                  height: 30,
                ),
              ),
              secondChild: SizedBox(
                width: MediaQuery.of(context).size.width * 0.9,
                child: MyTextField(
                  controller: widget.searchController,
                  hintText: "TV Shows, Movies and more",
                  prefix: SvgPicture.asset(
                    AppIcons.searchIcon,
                    colorFilter: ColorFilter.mode(
                      AppColors.greyColor.withValues(alpha: 0.7),
                      BlendMode.srcIn,
                    ),
                  ),
                  suffix: GestureDetector(
                    onTap: () {
                      widget.searchController.clear();
                      context.read<WatchBloc>().add(const ToggleSearch(false));
                    },
                    child: const Icon(
                      Icons.close,
                      color: AppColors.blackColor,
                    ),
                  ),
                  onChanged: (query) {
                    final trimmedQuery = query?.trim() ?? '';
                    if (trimmedQuery.isNotEmpty) {
                      context.read<WatchBloc>().add(SearchMovies(trimmedQuery));
                    } else {
                      // Clear search when query becomes empty
                      context.read<WatchBloc>().add(const SearchMovies(''));
                    }
                  },
                ),
              ),
              crossFadeState: isSearchActive
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              duration: const Duration(milliseconds: 300),
            ),
            const SizedBox(width: 16),
          ],
        );
      },
    );
  }
}
