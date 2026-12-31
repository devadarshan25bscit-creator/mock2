import 'dart:async';

import 'package:flutter/material.dart';

import '../../data/profile_storage.dart';

/// Holds and persists the active [ThemeMode] for the application.
class ThemeController extends ChangeNotifier {
  ThemeController([
    ThemeMode? initialMode,
    ProfileStorage? storage,
  ]) : _storage = storage {
    _themeMode = initialMode ?? _storage?.loadThemeMode() ?? ThemeMode.system;
  }

  final ProfileStorage? _storage;
  late ThemeMode _themeMode;

  ThemeMode get themeMode => _themeMode;

  void setThemeMode(ThemeMode mode) {
    if (_themeMode == mode) return;
    _themeMode = mode;
    final storage = _storage;
    if (storage != null) {
      unawaited(storage.saveThemeMode(mode));
    }
    notifyListeners();
  }
}
