import 'package:flutter/material.dart';
import 'package:oura/core/theme/app_colors.dart';
import 'package:oura/core/theme/app_theme_extension.dart';

class AppTheme {
  static final light = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      surface: AppColors.surfaceLight,
    ),
    scaffoldBackgroundColor: AppColors.scaffoldLight,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.scaffoldLight,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
    ),
    extensions: [_lightAppColors],
  );

  static final _lightAppColors = AppThemeExtension(
    primary: AppColors.primary,
    secondary: AppColors.secondary,
    surface: AppColors.surfaceLight,
    scaffoldBackground: AppColors.scaffoldLight,
  );

  static final dark = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.dark,
      primary: AppColors.primary,
      secondary: AppColors.primary, 
      surface: AppColors.surfaceDark,
    ),
    scaffoldBackgroundColor: AppColors.scaffoldDark,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.scaffoldDark,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
    ),
    extensions: [_darkAppColors],
  );

  static final _darkAppColors = AppThemeExtension(
    primary: AppColors.primary,
    secondary: AppColors.primary, 
    surface: AppColors.surfaceDark,
    scaffoldBackground: AppColors.scaffoldDark,
  );
}
