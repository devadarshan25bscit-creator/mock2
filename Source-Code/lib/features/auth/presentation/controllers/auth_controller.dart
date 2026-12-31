import 'package:flutter/foundation.dart';

/// Holds session authentication state for the Formly workspace.
///
/// Replace the local sign-in/register logic with your backend/OAuth provider
/// when ready.
class AuthController extends ChangeNotifier {
  AuthController({
    bool initiallyAuthenticated = false,
    String? initialEmail,
    String? initialDisplayName,
  })  : _isAuthenticated = initiallyAuthenticated,
        _userEmail = initialEmail,
        _displayName = initialDisplayName;

  bool _isAuthenticated;
  String? _userEmail;
  String? _displayName;
  bool _isGuest = false;
  bool _isLoading = false;
  String? _errorMessage;

  bool get isAuthenticated => _isAuthenticated;
  String? get userEmail => _userEmail;
  String? get displayName => _displayName;
  bool get isGuest => _isGuest;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  void clearError() {
    if (_errorMessage == null) return;
    _errorMessage = null;
    notifyListeners();
  }

  Future<bool> signIn({
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final trimmedEmail = email.trim();
      if (trimmedEmail.isEmpty || password.length < 6) {
        _errorMessage = 'Please enter a valid email and 6+ character password.';
        return false;
      }

      _userEmail = trimmedEmail;
      _displayName = trimmedEmail.split('@').first;
      _isGuest = false;
      _isAuthenticated = true;
      return true;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final trimmedName = fullName.trim();
      final trimmedEmail = email.trim();
      if (trimmedName.length < 2 ||
          trimmedEmail.isEmpty ||
          password.length < 6) {
        _errorMessage = 'Please complete all required registration fields.';
        return false;
      }

      _displayName = trimmedName;
      _userEmail = trimmedEmail;
      _isGuest = false;
      _isAuthenticated = true;
      return true;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void signInAsGuest({String? displayName}) {
    final trimmed = displayName?.trim();
    _errorMessage = null;
    _userEmail = null;
    _displayName = (trimmed == null || trimmed.isEmpty) ? null : trimmed;
    _isGuest = true;
    _isAuthenticated = true;
    notifyListeners();
  }

  void updateProfile({
    String? displayName,
    String? email,
  }) {
    final trimmedName = displayName?.trim();
    final trimmedEmail = email?.trim();
    var changed = false;

    if (trimmedName != null &&
        trimmedName.isNotEmpty &&
        trimmedName != _displayName) {
      _displayName = trimmedName;
      changed = true;
    }
    if (trimmedEmail != null &&
        trimmedEmail.isNotEmpty &&
        trimmedEmail != _userEmail) {
      _userEmail = trimmedEmail;
      changed = true;
    }

    if (changed) {
      notifyListeners();
    }
  }

  void signOut() {
    if (!_isAuthenticated && !_isGuest) return;
    _isAuthenticated = false;
    _isGuest = false;
    _userEmail = null;
    _displayName = null;
    _errorMessage = null;
    notifyListeners();
  }
}
