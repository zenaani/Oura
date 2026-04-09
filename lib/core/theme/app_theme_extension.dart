import 'package:flutter/material.dart';

class AppThemeExtension extends ThemeExtension<AppThemeExtension> {
  final Color primary;
  final Color secondary;
  final Color surface;
  final Color scaffoldBackground;

  AppThemeExtension({
    required this.primary,
    required this.secondary,
    required this.surface,
    required this.scaffoldBackground,
  });

  @override
  ThemeExtension<AppThemeExtension> copyWith({
    Color? primary,
    Color? secondary,
    Color? surface,
    Color? scaffoldBackground,
  }) {
    return AppThemeExtension(
      primary: primary ?? this.primary,
      secondary: secondary ?? this.secondary,
      surface: surface ?? this.surface,
      scaffoldBackground: scaffoldBackground ?? this.scaffoldBackground,
    );
  }

  @override
  ThemeExtension<AppThemeExtension> lerp(
    covariant ThemeExtension<AppThemeExtension>? other,
    double t,
  ) {
    if (other is! AppThemeExtension) return this;

    return AppThemeExtension(
      primary: Color.lerp(primary, other.primary, t) ?? primary,
      secondary: Color.lerp(secondary, other.secondary, t) ?? secondary,
      surface: Color.lerp(surface, other.surface, t) ?? surface,
      scaffoldBackground: Color.lerp(scaffoldBackground, other.scaffoldBackground, t) ?? scaffoldBackground,
    );
  }
}
