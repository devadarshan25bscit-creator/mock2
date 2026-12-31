import 'package:flutter_test/flutter_test.dart';
import 'package:formly_app/features/quiz/quiz.dart';

void main() {
  group('QuizController', () {
    test('provides 12 questions across 4 topics and filters by topic', () {
      final controller = QuizController();
      addTearDown(controller.dispose);

      expect(controller.questions.length, 12);

      controller.selectTopic(QuizTopic.eligibility);
      expect(controller.questions.length, 3);
      expect(
        controller.questions.every((q) => q.topic == QuizTopic.eligibility),
        isTrue,
      );

      controller.selectTopic(QuizTopic.documents);
      expect(controller.questions.length, 3);

      controller.selectTopic(QuizTopic.procedures);
      expect(controller.questions.length, 3);
    });

    test('tracks options, instant check, score, and reset', () {
      final controller = QuizController();
      addTearDown(controller.dispose);

      controller.selectTopic(QuizTopic.forms);
      expect(controller.currentIndex, 0);
      expect(controller.canAdvance, isFalse);

      // Q1 correctIndex = 0
      controller.selectOption(0);
      expect(controller.canAdvance, isTrue);
      controller.checkCurrentAnswer();
      expect(controller.isCurrentChecked, isTrue);
      controller.nextOrFinish();

      // Q2 correctIndex = 1
      expect(controller.currentIndex, 1);
      controller.selectOption(1);
      controller.nextOrFinish();

      // Q3 correctIndex = 0 -> pick wrong (1)
      expect(controller.currentIndex, 2);
      controller.selectOption(1);
      controller.nextOrFinish();

      expect(controller.isCompleted, isTrue);
      expect(controller.score, 2);
      expect(controller.quizzesCompleted, 1);
      expect(controller.lastScore, 2);
      expect(controller.lastTotal, 3);
      expect(controller.bestPercent, 67);
      expect(controller.missedQuestions.length, 1);
      expect(controller.topicSummaries.length, 1);
      expect(controller.topicSummaries.first.correct, 2);
      expect(controller.topicSummaries.first.total, 3);

      controller.retryMissed();
      expect(controller.isRetryingMissed, isTrue);
      expect(controller.questions.length, 1);
      expect(controller.isCompleted, isFalse);

      controller.reset();
      expect(controller.isRetryingMissed, isFalse);
      expect(controller.isCompleted, isFalse);
      expect(controller.currentIndex, 0);
      expect(controller.score, 0);
    });
  });
}
