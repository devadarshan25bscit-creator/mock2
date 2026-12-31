import 'package:flutter/foundation.dart';

import '../../data/sample_quiz_questions.dart';
import '../../domain/models/quiz_question.dart';

/// Manages topic-filtered multiple-choice quizzes, instant answer checking,
/// and preserved progress across bottom-navigation tab switches.
class QuizController extends ChangeNotifier {
  QuizController({List<QuizQuestion>? questions})
      : _allQuestions =
            List<QuizQuestion>.unmodifiable(questions ?? SampleQuizQuestions.all);

  final List<QuizQuestion> _allQuestions;
  final Map<String, int> _selectedAnswers = {};
  final Set<String> _checkedQuestionIds = {};

  QuizTopic? _selectedTopic;
  int _currentIndex = 0;
  bool _isCompleted = false;

  QuizTopic? get selectedTopic => _selectedTopic;

  List<QuizQuestion> get questions {
    if (_selectedTopic == null) return _allQuestions;
    return _allQuestions
        .where((q) => q.topic == _selectedTopic)
        .toList(growable: false);
  }

  int get currentIndex => _currentIndex;
  bool get isCompleted => _isCompleted;
  QuizQuestion get currentQuestion => questions[_currentIndex];

  int? selectedOptionFor(String questionId) => _selectedAnswers[questionId];

  bool isQuestionChecked(String questionId) =>
      _checkedQuestionIds.contains(questionId);

  bool get isCurrentChecked => isQuestionChecked(currentQuestion.id);

  bool get canAdvance => _selectedAnswers.containsKey(currentQuestion.id);

  int get score {
    var total = 0;
    for (final q in questions) {
      if (_selectedAnswers[q.id] == q.correctIndex) {
        total++;
      }
    }
    return total;
  }

  void selectTopic(QuizTopic? topic) {
    if (_selectedTopic == topic) return;
    _selectedTopic = topic;
    _selectedAnswers.clear();
    _checkedQuestionIds.clear();
    _currentIndex = 0;
    _isCompleted = false;
    notifyListeners();
  }

  void selectOption(int optionIndex) {
    if (_isCompleted || isCurrentChecked) return;
    _selectedAnswers[currentQuestion.id] = optionIndex;
    notifyListeners();
  }

  void checkCurrentAnswer() {
    if (!canAdvance || isCurrentChecked) return;
    _checkedQuestionIds.add(currentQuestion.id);
    notifyListeners();
  }

  void nextOrFinish() {
    if (!canAdvance) return;
    if (_currentIndex < questions.length - 1) {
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
    _checkedQuestionIds.clear();
    _currentIndex = 0;
    _isCompleted = false;
    notifyListeners();
  }
}
