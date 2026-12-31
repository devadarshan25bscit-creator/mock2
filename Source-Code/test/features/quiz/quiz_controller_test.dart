import 'package:flutter_test/flutter_test.dart';
import 'package:formly_app/features/quiz/quiz.dart';

void main() {
  group('QuizController', () {
    test('tracks selected options, advances, scores, and resets', () {
      final controller = QuizController();
      addTearDown(controller.dispose);

      expect(controller.currentIndex, 0);
      expect(controller.canAdvance, isFalse);

      // Q1 correctIndex = 0
      controller.selectOption(0);
      expect(controller.canAdvance, isTrue);
      controller.nextOrFinish();

      // Q2 correctIndex = 1
      expect(controller.currentIndex, 1);
      controller.selectOption(1);
      controller.nextOrFinish();

      // Q3 correctIndex = 1
      expect(controller.currentIndex, 2);
      controller.selectOption(0); // intentionally wrong
      controller.nextOrFinish();

      expect(controller.isCompleted, isTrue);
      expect(controller.score, 2);

      controller.reset();
      expect(controller.isCompleted, isFalse);
      expect(controller.currentIndex, 0);
      expect(controller.score, 0);
    });
  });
}
