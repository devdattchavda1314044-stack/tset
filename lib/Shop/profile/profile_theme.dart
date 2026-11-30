import 'package:flutter/material.dart';

/// Shared colours, type and metrics for the profile screen.
///
/// All measurements are taken from the 410 x 2000 reference capture and are
/// multiplied by [scale] at build time so the screen keeps its proportions on
/// any device width.
class ProfileTheme {
  const ProfileTheme._();

  static const String fontFamily = 'Nunito Sans';
  static const double referenceWidth = 410.0;

  // Surfaces.
  static const Color pageBackground = Color(0xFFF5F6FA);
  static const Color card = Colors.white;
  static const Color divider = Color(0xFFF6F7F9);

  // Text.
  static const Color textPrimary = Color(0xFF2B2B2B);
  static const Color textSecondary = Color(0xFF9CA1A6);
  static const Color chevron = Color(0xFFC2C6CB);
  static const Color appearanceValue = Color(0xFF4A4A63);

  // Accents.
  static const Color green = Color(0xFF168A24);
  static const Color badgeGreen = Color(0xFF1F8A0F);
  static const Color borderGreen = Color(0xFF3F8E2A);
  static const Color mintBackground = Color(0xFFE2F2EF);
  static const Color mintText = Color(0xFF2F9A90);
  static const Color sunYellow = Color(0xFFF5D660);
  static const Color tileBlue = Color(0xFFF1F6FA);
  static const Color branding = Color(0xFFC7C9CC);

  static double scaleForWidth(double width) => width / referenceWidth;

  static TextStyle sectionTitle(double scale) => TextStyle(
    fontFamily: fontFamily,
    fontSize: 13.5 * scale,
    fontWeight: FontWeight.w800,
    height: 1.1,
    letterSpacing: -0.15 * scale,
    color: textPrimary,
  );

  static TextStyle rowLabel(double scale) => TextStyle(
    fontFamily: fontFamily,
    fontSize: 12.0 * scale,
    fontWeight: FontWeight.w700,
    height: 1.1,
    letterSpacing: -0.05 * scale,
    color: textPrimary,
  );

  static TextStyle actionLabel(double scale) => TextStyle(
    fontFamily: fontFamily,
    fontSize: 11.5 * scale,
    fontWeight: FontWeight.w800,
    height: 1.1,
    letterSpacing: -0.1 * scale,
    color: textPrimary,
  );

  static const LinearGradient headerGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: <Color>[
      Color(0xFFF5D660),
      Color(0xFFF4DB7E),
      Color(0xFFF4E19D),
      Color(0xFFF3E8BB),
      Color(0xFFF3EDCF),
      Color(0xFFF4F2E4),
      Color(0xFFF5F6FA),
    ],
    stops: <double>[0.0, 0.20, 0.40, 0.60, 0.75, 0.87, 1.0],
  );

  static const LinearGradient birthdayGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: <Color>[
      Color(0xFFFDF8EA),
      Color(0xFFFCF2D8),
      Color(0xFFFAEDC2),
    ],
    stops: <double>[0.0, 0.5, 1.0],
  );
}
