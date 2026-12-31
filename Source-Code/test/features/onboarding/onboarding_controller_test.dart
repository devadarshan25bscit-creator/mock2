import 'package:flutter_test/flutter_test.dart';
import 'package:formly_app/features/onboarding/onboarding.dart';

void main() {
  group('OnboardingController', () {
    test('tracks active page and completion state', () {
      final controller = OnboardingController();
      addTearDown(controller.dispose);

      expect(controller.currentPage, 0);
      expect(controller.hasCompleted, isFalse);

      controller.setPage(2);
      expect(controller.currentPage, 2);

      controller.complete();
      expect(controller.hasCompleted, isTrue);

      controller.reset();
      expect(controller.currentPage, 0);
      expect(controller.hasCompleted, isFalse);
    });
  });
}
