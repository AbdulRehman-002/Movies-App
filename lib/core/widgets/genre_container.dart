import 'package:flutter/material.dart';
import 'package:movies/core/constants/app_colors.dart';
import 'package:movies/features/watch/data/models/genre_model.dart';

class GenreContainer extends StatelessWidget {
  const GenreContainer({
    super.key,
    required this.genre,
  });

  final GenreModel genre;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      decoration: BoxDecoration(
        color: genre.color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        genre.name,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.white,
            ),
      ),
    );
  }
}
