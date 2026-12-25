import 'package:base_mvvm_riverpod/ui/core/themes/colors.dart';
import 'package:base_mvvm_riverpod/ui/core/themes/dimens.dart';
import 'package:flutter/material.dart';

/// Light and dark Material 3 themes for the application.
abstract final class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: AppColors.lightColorScheme,
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(Dimens.borderRadius),
      ),
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Dimens.borderRadius),
        side: BorderSide(
          color: AppColors.lightColorScheme.outlineVariant,
        ),
      ),
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    colorScheme: AppColors.darkColorScheme,
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(Dimens.borderRadius),
      ),
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Dimens.borderRadius),
        side: BorderSide(
          color: AppColors.darkColorScheme.outlineVariant,
        ),
      ),
    ),
  );
}
