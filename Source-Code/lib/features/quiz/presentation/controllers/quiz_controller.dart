import 'package:flutter/foundation.dart';

import '../../data/sample_quiz_questions.dart';
import '../../domain/models/quiz_question.dart';

/// Per-topic accuracy summary for the quiz results screen.
class QuizTopicSummary {
  const QuizTopicSummary({
    required this.topic,
    required this.correct,
    required this.total,
  });

  final QuizTopic topic;
  final int correct;
  final int total;

  double get accuracy => total == 0 ? 0 : correct / total;
}

/// Manages topic-filtered multiple-choice quizzes, instant answer checking,
/// performance summaries, retry modes, and preserved progress across tabs.
class QuizController extends ChangeNotifier {
  QuizController({List<QuizQuestion>? questions})
      : _allQuestions =
            List<QuizQuestion>.unmodifiable(questions ?? SampleQuizQuestions.all);

  final List<QuizQuestion> _allQuestions;
  final Map<String, int> _selectedAnswers = {};
  final Set<String> _checkedQuestionIds = {};

  QuizTopic? _selectedTopic;
  List<QuizQuestion>? _customSubset;
  int _currentIndex = 0;
  bool _isCompleted = false;
  int _quizzesCompleted = 0;
  int? _lastScore;
  int? _lastTotal;
  int _bestPercent = 0;

  QuizTopic? get selectedTopic => _selectedTopic;
  bool get isRetryingMissed => _customSubset != null;
  int get quizzesCompleted => _quizzesCompleted;
  int? get lastScore => _lastScore;
  int? get lastTotal => _lastTotal;
  int get bestPercent => _bestPercent;

  List<QuizQuestion> get questions {
    if (_customSubset != null) return _customSubset!;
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

  double get accuracy => questions.isEmpty ? 0 : score / questions.length;

  List<QuizQuestion> get missedQuestions {
    return questions
        .where((q) => _selectedAnswers[q.id] != q.correctIndex)
        .toList(growable: false);
  }

  List<QuizTopicSummary> get topicSummaries {
    final summaries = <QuizTopicSummary>[];
    for (final topic in QuizTopic.values) {
      final topicQuestions = questions.where((q) => q.topic == topic).toList();
      if (topicQuestions.isEmpty) continue;
      final correctCount = topicQuestions
          .where((q) => _selectedAnswers[q.id] == q.correctIndex)
          .length;
      summaries.add(
        QuizTopicSummary(
          topic: topic,
          correct: correctCount,
          total: topicQuestions.length,
        ),
      );
    }
    return summaries;
  }

  void selectTopic(QuizTopic? topic) {
    if (_selectedTopic == topic && _customSubset == null) return;
    _selectedTopic = topic;
    _customSubset = null;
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
      _quizzesCompleted++;
      _lastScore = score;
      _lastTotal = questions.length;
      final pct = (accuracy * 100).round();
      if (pct > _bestPercent) {
        _bestPercent = pct;
      }
    }
    notifyListeners();
  }

  void previous() {
    if (_currentIndex == 0 || _isCompleted) return;
    _currentIndex--;
    notifyListeners();
  }

  void retryMissed() {
    final missed = missedQuestions;
    if (missed.isEmpty) return;
    _customSubset = List<QuizQuestion>.unmodifiable(missed);
    _selectedAnswers.clear();
    _checkedQuestionIds.clear();
    _currentIndex = 0;
    _isCompleted = false;
    notifyListeners();
  }

  void reset() {
    _customSubset = null;
    _selectedAnswers.clear();
    _checkedQuestionIds.clear();
    _currentIndex = 0;
    _isCompleted = false;
    notifyListeners();
  }
}
