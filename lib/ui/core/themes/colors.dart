import 'package:flutter/material.dart';

/// Application color tokens and light/dark [ColorScheme]s.
abstract final class AppColors {
  static const primary = Color(0xFF1A56DB);
  static const onPrimary = Color(0xFFFFFFFF);
  static const secondary = Color(0xFF0E7490);
  static const onSecondary = Color(0xFFFFFFFF);

  static const lightSurface = Color(0xFFF8FAFC);
  static const lightOnSurface = Color(0xFF0F172A);
  static const darkSurface = Color(0xFF0F172A);
  static const darkOnSurface = Color(0xFFF1F5F9);

  static const error = Color(0xFFDC2626);
  static const onError = Color(0xFFFFFFFF);

  static const lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: primary,
    onPrimary: onPrimary,
    secondary: secondary,
    onSecondary: onSecondary,
    error: error,
    onError: onError,
    surface: lightSurface,
    onSurface: lightOnSurface,
  );

  static const darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFF60A5FA),
    onPrimary: Color(0xFF0B1120),
    secondary: Color(0xFF22D3EE),
    onSecondary: Color(0xFF0B1120),
    error: Color(0xFFF87171),
    onError: Color(0xFF0B1120),
    surface: darkSurface,
    onSurface: darkOnSurface,
  );
}
