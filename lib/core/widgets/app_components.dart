import 'package:flutter/material.dart';
import 'package:movies/core/constants/app_colors.dart';

class AppComponents {
  static AppComponents instance = AppComponents._();
  AppComponents._();

  factory AppComponents() => instance;

  Widget spacedDivider = const Column(
    children: <Widget>[
      SizedBox(height: 15),
      Divider(color: AppColors.lightGreyColor, height: 2.0),
      SizedBox(height: 15)
    ],
  );

  Widget imageErrorWidget() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.greyColor.withValues(alpha: 0.1),
            AppColors.greyColor.withValues(alpha: 0.4),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Icon(
        Icons.broken_image,
        color: AppColors.white,
        size: 40,
      ),
    );
  }
}
