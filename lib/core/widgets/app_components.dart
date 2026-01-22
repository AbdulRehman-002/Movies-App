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
}
