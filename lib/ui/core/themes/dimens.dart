import 'package:flutter/material.dart';

/// Shared spacing and layout constants.
abstract final class Dimens {
  static const double paddingSmall = 8;
  static const double paddingMedium = 16;
  static const double paddingLarge = 24;

  static const double borderRadius = 12;

  static EdgeInsetsDirectional screenPadding(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final horizontal = width >= 840 ? 32.0 : 16.0;
    return EdgeInsetsDirectional.symmetric(
      horizontal: horizontal,
      vertical: paddingMedium,
    );
  }
}
