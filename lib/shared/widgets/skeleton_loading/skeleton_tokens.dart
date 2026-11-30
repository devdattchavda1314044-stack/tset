import 'package:flutter/material.dart';

/// Shared visual constants for every skeleton placeholder in the app.
///
/// Keeping the palette and radii in one place guarantees that skeleton
/// content looks identical across every feature screen.
abstract final class SkeletonTokens {
  static const Color baseLight = Color(0xFFE9ECF1);
  static const Color highlightLight = Color(0xFFF6F8FA);

  static const Color baseDark = Color(0xFF26262B);
  static const Color highlightDark = Color(0xFF34343A);

  static const double radiusSmall = 4.0;
  static const double radiusMedium = 8.0;
  static const double radiusLarge = 14.0;
  static const double radiusCircle = 999.0;

  static const Duration shimmerDuration = Duration(milliseconds: 1500);

  /// Single global minimum time a screen skeleton stays visible after entry,
  /// tab activation, or refresh — even when data is already cached.
  static const Duration minVisibleDuration = Duration(milliseconds: 800);

  /// The skeleton-to-content swap is instantaneous so the full 800ms budget
  /// is used by the skeleton and no extra fade delay is added afterwards.
  static const Duration fadeTransitionDuration = Duration.zero;

  static Color baseOf(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? baseDark
        : baseLight;
  }

  static Color highlightOf(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? highlightDark
        : highlightLight;
  }
}
