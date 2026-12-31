import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../auth/auth.dart';
import '../../data/profile_storage.dart';
import '../../domain/models/profile_models.dart';

/// Manages editable user profile details, language, and layout preferences.
class ProfileController extends ChangeNotifier {
  ProfileController({
    required this._authController,
    ProfileStorage? storage,
  }) : _storage = storage ?? InMemoryProfileStorage() {
    _profile = _storage.loadProfile();
  }

  final AuthController _authController;
  final ProfileStorage _storage;
  late UserProfileDetails _profile;

  UserProfileDetails get profile => _profile;
  AppLanguage get language => _profile.language;
  AppLayoutMode get layoutMode => _profile.layoutMode;
  bool get isCompactLayout => _profile.layoutMode == AppLayoutMode.compact;

  /// Effective display name falling back to authenticated session details.
  String get effectiveDisplayName {
    final stored = _profile.displayName.trim();
    if (stored.isNotEmpty) return stored;
    final authName = _authController.displayName?.trim();
    if (authName != null && authName.isNotEmpty) return authName;
    final email = _authController.userEmail?.trim();
    if (email != null && email.isNotEmpty) return email.split('@').first;
    return 'Guest User';
  }

  /// Effective email falling back to authenticated session email.
  String get effectiveEmail {
    final stored = _profile.email.trim();
    if (stored.isNotEmpty) return stored;
    return _authController.userEmail?.trim() ?? '';
  }

  /// Two-letter avatar initials derived from [effectiveDisplayName].
  String get initials {
    final parts = effectiveDisplayName
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return 'FU';
    if (parts.length == 1) {
      final word = parts.first;
      return word.substring(0, word.length >= 2 ? 2 : 1).toUpperCase();
    }
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  void updateDetails({
    required String displayName,
    required String email,
    String phone = '',
    String location = '',
    String bio = '',
  }) {
    final nextName = displayName.trim();
    final nextEmail = email.trim();
    _profile = _profile.copyWith(
      displayName: nextName,
      email: nextEmail,
      phone: phone.trim(),
      location: location.trim(),
      bio: bio.trim(),
    );
    _authController.updateProfile(
      displayName: nextName,
      email: nextEmail.isEmpty ? null : nextEmail,
    );
    _persist();
    notifyListeners();
  }

  void setLanguage(AppLanguage language) {
    if (_profile.language == language) return;
    _profile = _profile.copyWith(language: language);
    _persist();
    notifyListeners();
  }

  void setLayoutMode(AppLayoutMode mode) {
    if (_profile.layoutMode == mode) return;
    _profile = _profile.copyWith(layoutMode: mode);
    _persist();
    notifyListeners();
  }

  void _persist() {
    unawaited(_storage.saveProfile(_profile));
  }
}
