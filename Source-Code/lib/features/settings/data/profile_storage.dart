import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../domain/models/profile_models.dart';

/// Persistence contract for user profile details and appearance preferences.
abstract class ProfileStorage {
  UserProfileDetails loadProfile();
  Future<void> saveProfile(UserProfileDetails profile);

  ThemeMode loadThemeMode();
  Future<void> saveThemeMode(ThemeMode mode);
}

/// In-memory [ProfileStorage] used in tests and ephemeral runs.
class InMemoryProfileStorage implements ProfileStorage {
  InMemoryProfileStorage({
    UserProfileDetails initialProfile = const UserProfileDetails(),
    ThemeMode initialThemeMode = ThemeMode.system,
  })  : _profile = initialProfile,
        _themeMode = initialThemeMode;

  UserProfileDetails _profile;
  ThemeMode _themeMode;

  @override
  UserProfileDetails loadProfile() => _profile;

  @override
  Future<void> saveProfile(UserProfileDetails profile) async {
    _profile = profile;
  }

  @override
  ThemeMode loadThemeMode() => _themeMode;

  @override
  Future<void> saveThemeMode(ThemeMode mode) async {
    _themeMode = mode;
  }
}

/// [SharedPreferences]-backed [ProfileStorage] persisting profile & theme locally.
class SharedPreferencesProfileStorage implements ProfileStorage {
  SharedPreferencesProfileStorage(this._preferences);

  static const String _profileKey = 'formly_profile_details_v1';
  static const String _themeModeKey = 'formly_theme_mode_v1';

  final SharedPreferences _preferences;

  @override
  UserProfileDetails loadProfile() {
    final raw = _preferences.getString(_profileKey);
    if (raw == null || raw.isEmpty) {
      return const UserProfileDetails();
    }

    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        return UserProfileDetails.fromJson(decoded);
      }
    } catch (_) {
      // Fall back cleanly if stored payload is malformed.
    }
    return const UserProfileDetails();
  }

  @override
  Future<void> saveProfile(UserProfileDetails profile) async {
    await _preferences.setString(_profileKey, jsonEncode(profile.toJson()));
  }

  @override
  ThemeMode loadThemeMode() {
    final raw = _preferences.getString(_themeModeKey);
    return ThemeMode.values.firstWhere(
      (mode) => mode.name == raw,
      orElse: () => ThemeMode.system,
    );
  }

  @override
  Future<void> saveThemeMode(ThemeMode mode) async {
    await _preferences.setString(_themeModeKey, mode.name);
  }
}
