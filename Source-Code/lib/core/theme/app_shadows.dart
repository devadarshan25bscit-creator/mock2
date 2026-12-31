import 'package:flutter/material.dart';

/// Subtle, layered shadows tuned for crisp white surfaces in light mode.
abstract final class AppShadows {
  static const List<BoxShadow> cardLight = [
    BoxShadow(
      color: Color(0x0A0F172A),
      blurRadius: 16,
      offset: Offset(0, 4),
    ),
    BoxShadow(
      color: Color(0x050F172A),
      blurRadius: 4,
      offset: Offset(0, 1),
    ),
  ];

  static const List<BoxShadow> elevatedLight = [
    BoxShadow(
      color: Color(0x142563EB),
      blurRadius: 24,
      offset: Offset(0, 8),
    ),
    BoxShadow(
      color: Color(0x080F172A),
      blurRadius: 6,
      offset: Offset(0, 2),
    ),
  ];

  /// Returns appropriate card shadows for the current brightness.
  static List<BoxShadow> forCard(Brightness brightness) {
    return brightness == Brightness.light ? cardLight : const [];
  }

  /// Returns elevated accent shadows for hero cards or highlighted surfaces.
  static List<BoxShadow> forElevated(Brightness brightness) {
    return brightness == Brightness.light ? elevatedLight : const [];
  }
}
