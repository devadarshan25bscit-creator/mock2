import 'package:flutter/material.dart';

/// Accessible Blue, White, and Indigo color system for light and dark modes.
///
/// Foreground/background pairs are chosen to meet WCAG AA contrast (>= 4.5:1
/// for body text and >= 3:1 for large text and UI icons).
abstract final class AppColors {
  // Brand Blue & Indigo tokens
  static const Color brandBlue = Color(0xFF2563EB);
  static const Color brandBlueDark = Color(0xFF1D4ED8);
  static const Color brandBlueLight = Color(0xFF60A5FA);
  static const Color brandIndigo = Color(0xFF4338CA);
  static const Color brandIndigoLight = Color(0xFF818CF8);

  // Soft tinted containers
  static const Color blueTintLight = Color(0xFFEFF6FF);
  static const Color indigoTintLight = Color(0xFFEEF2FF);
  static const Color blueTintDark = Color(0xFF172554);
  static const Color indigoTintDark = Color(0xFF1E1B4B);

  // Light surfaces & ink
  static const Color lightBackground = Color(0xFFF8FAFC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceMuted = Color(0xFFF1F5F9);
  static const Color lightBorder = Color(0xFFCBD5E1);
  static const Color lightBorderSubtle = Color(0xFFE2E8F0);
  static const Color lightTextPrimary = Color(0xFF0F172A);
  static const Color lightTextSecondary = Color(0xFF475569);

  // Dark surfaces & ink
  static const Color darkBackground = Color(0xFF0B1120);
  static const Color darkSurface = Color(0xFF111A2E);
  static const Color darkSurfaceMuted = Color(0xFF1A2540);
  static const Color darkBorder = Color(0xFF334155);
  static const Color darkBorderSubtle = Color(0xFF24324F);
  static const Color darkTextPrimary = Color(0xFFF8FAFC);
  static const Color darkTextSecondary = Color(0xFFCBD5E1);

  // Accessible semantic colors
  static const Color success = Color(0xFF15803D);
  static const Color successDark = Color(0xFF4ADE80);
  static const Color successTintLight = Color(0xFFDCFCE7);
  static const Color successTintDark = Color(0xFF14532D);

  static const Color warning = Color(0xFFB45309);
  static const Color warningDark = Color(0xFFFBBF24);
  static const Color warningTintLight = Color(0xFFFEF3C7);
  static const Color warningTintDark = Color(0xFF451A03);

  static const Color info = Color(0xFF0369A1);
  static const Color infoDark = Color(0xFF38BDF8);
  static const Color infoTintLight = Color(0xFFE0F2FE);
  static const Color infoTintDark = Color(0xFF0C4A6E);

  static const Color error = Color(0xFFB91C1C);
  static const Color errorDark = Color(0xFFF87171);
  static const Color errorTintLight = Color(0xFFFEE2E2);
  static const Color errorTintDark = Color(0xFF450A0A);

  // Signature Blue -> Indigo gradient
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [brandBlue, brandIndigo],
  );

  static const ColorScheme lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: brandBlue,
    onPrimary: Colors.white,
    primaryContainer: blueTintLight,
    onPrimaryContainer: brandBlueDark,
    secondary: brandIndigo,
    onSecondary: Colors.white,
    secondaryContainer: indigoTintLight,
    onSecondaryContainer: brandIndigo,
    tertiary: info,
    onTertiary: Colors.white,
    tertiaryContainer: infoTintLight,
    onTertiaryContainer: info,
    error: error,
    onError: Colors.white,
    errorContainer: errorTintLight,
    onErrorContainer: error,
    surface: lightSurface,
    onSurface: lightTextPrimary,
    surfaceContainerLowest: lightSurface,
    surfaceContainerLow: lightBackground,
    surfaceContainer: lightSurfaceMuted,
    surfaceContainerHigh: Color(0xFFE2E8F0),
    surfaceContainerHighest: lightSurfaceMuted,
    onSurfaceVariant: lightTextSecondary,
    outline: lightBorder,
    outlineVariant: lightBorderSubtle,
    shadow: Color(0xFF0F172A),
    scrim: Color(0xFF0F172A),
    inverseSurface: lightTextPrimary,
    onInverseSurface: Colors.white,
    inversePrimary: brandBlueLight,
  );

  static const ColorScheme darkScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: brandBlueLight,
    onPrimary: Color(0xFF08142E),
    primaryContainer: blueTintDark,
    onPrimaryContainer: Color(0xFFDBEAFE),
    secondary: brandIndigoLight,
    onSecondary: Color(0xFF0E0B2B),
    secondaryContainer: indigoTintDark,
    onSecondaryContainer: Color(0xFFE0E7FF),
    tertiary: infoDark,
    onTertiary: Color(0xFF082F49),
    tertiaryContainer: infoTintDark,
    onTertiaryContainer: Color(0xFFE0F2FE),
    error: errorDark,
    onError: Color(0xFF450A0A),
    errorContainer: errorTintDark,
    onErrorContainer: Color(0xFFFEE2E2),
    surface: darkSurface,
    onSurface: darkTextPrimary,
    surfaceContainerLowest: darkBackground,
    surfaceContainerLow: darkSurface,
    surfaceContainer: darkSurfaceMuted,
    surfaceContainerHigh: Color(0xFF1E293B),
    surfaceContainerHighest: darkSurfaceMuted,
    onSurfaceVariant: darkTextSecondary,
    outline: darkBorder,
    outlineVariant: darkBorderSubtle,
    shadow: Colors.black,
    scrim: Colors.black,
    inverseSurface: darkTextPrimary,
    onInverseSurface: darkBackground,
    inversePrimary: brandBlue,
  );
}
