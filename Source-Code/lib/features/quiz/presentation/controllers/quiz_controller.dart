import 'package:flutter/foundation.dart';

import '../../data/sample_quiz_questions.dart';
import '../../domain/models/quiz_question.dart';

/// Preserves quiz progress and score across bottom-navigation tab switches.
class QuizController extends ChangeNotifier {
  QuizController({List<QuizQuestion>? questions})
      : _questions =
            List<QuizQuestion>.unmodifiable(questions ?? SampleQuizQuestions.all);

  final List<QuizQuestion> _questions;
  final Map<String, int> _selectedAnswers = {};

  int _currentIndex = 0;
  bool _isCompleted = false;

  List<QuizQuestion> get questions => _questions;
  int get currentIndex => _currentIndex;
  bool get isCompleted => _isCompleted;
  QuizQuestion get currentQuestion => _questions[_currentIndex];

  int? selectedOptionFor(String questionId) => _selectedAnswers[questionId];

  bool get canAdvance =>
      _selectedAnswers.containsKey(currentQuestion.id);

  int get score {
    var total = 0;
    for (final q in _questions) {
      if (_selectedAnswers[q.id] == q.correctIndex) {
        total++;
      }
    }
    return total;
  }

  void selectOption(int optionIndex) {
    if (_isCompleted) return;
    _selectedAnswers[currentQuestion.id] = optionIndex;
    notifyListeners();
  }

  void nextOrFinish() {
    if (!canAdvance) return;
    if (_currentIndex < _questions.length - 1) {
      _currentIndex++;
    } else {
      _isCompleted = true;
    }
    notifyListeners();
  }

  void previous() {
    if (_currentIndex == 0 || _isCompleted) return;
    _currentIndex--;
    notifyListeners();
  }

  void reset() {
    _selectedAnswers.clear();
    _currentIndex = 0;
    _isCompleted = false;
    notifyListeners();
  }
}
