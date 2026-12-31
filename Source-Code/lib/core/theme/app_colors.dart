import 'package:flutter/material.dart';

/// Brand and semantic color tokens used across light and dark themes.
abstract final class AppColors {
  // Primary brand seed (Indigo-Slate)
  static const Color primarySeed = Color(0xFF3F51B5);

  // Light palette
  static const Color lightBackground = Color(0xFFF7F8FC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightBorder = Color(0xFFE3E6F0);

  // Dark palette
  static const Color darkBackground = Color(0xFF0F121A);
  static const Color darkSurface = Color(0xFF171B26);
  static const Color darkBorder = Color(0xFF282E3E);

  // Semantic accents
  static const Color success = Color(0xFF2E7D32);
  static const Color warning = Color(0xFFED6C02);
  static const Color info = Color(0xFF0288D1);
}
