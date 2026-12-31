import 'package:flutter/foundation.dart';

/// Holds session authentication state for the Formly workspace.
///
/// Replace the local sign-in logic with your backend/OAuth provider when ready.
class AuthController extends ChangeNotifier {
  AuthController({
    bool initiallyAuthenticated = false,
    String? initialEmail,
  })  : _isAuthenticated = initiallyAuthenticated,
        _userEmail = initialEmail;

  bool _isAuthenticated;
  String? _userEmail;
  bool _isGuest = false;
  bool _isLoading = false;

  bool get isAuthenticated => _isAuthenticated;
  String? get userEmail => _userEmail;
  bool get isGuest => _isGuest;
  bool get isLoading => _isLoading;

  Future<bool> signIn({
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      _userEmail = email.trim();
      _isGuest = false;
      _isAuthenticated = true;
      return true;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void signInAsGuest() {
    _userEmail = null;
    _isGuest = true;
    _isAuthenticated = true;
    notifyListeners();
  }

  void signOut() {
    if (!_isAuthenticated && !_isGuest) return;
    _isAuthenticated = false;
    _isGuest = false;
    _userEmail = null;
    notifyListeners();
  }
}
