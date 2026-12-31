import 'package:flutter/foundation.dart';

/// Tracks onboarding page index and completion state.
class OnboardingController extends ChangeNotifier {
  OnboardingController({bool initiallyCompleted = false})
      : _hasCompleted = initiallyCompleted;

  int _currentPage = 0;
  bool _hasCompleted;

  int get currentPage => _currentPage;
  bool get hasCompleted => _hasCompleted;

  void setPage(int index) {
    if (_currentPage == index) return;
    _currentPage = index;
    notifyListeners();
  }

  void complete() {
    if (_hasCompleted) return;
    _hasCompleted = true;
    notifyListeners();
  }

  void reset() {
    _currentPage = 0;
    _hasCompleted = false;
    notifyListeners();
  }
}
