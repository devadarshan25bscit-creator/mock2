import 'package:flutter_test/flutter_test.dart';
import 'package:formly_app/features/guides/guides.dart';
import 'package:formly_app/features/quiz/quiz.dart';
import 'package:formly_app/features/rewards/rewards.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('RewardsController', () {
    test('unlocks badges, tracks streak, and persists claimed milestones',
        () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final rewardsStorage = SharedPreferencesRewardsStorage(prefs);

      final guidesController = GuidesController();
      final quizController = QuizController();
      final rewards1 = RewardsController(
        guidesController: guidesController,
        quizController: quizController,
        storage: rewardsStorage,
      );

      expect(rewards1.streakDays, 1);
      expect(rewards1.unlockedBadgeCount, 0);

      // Complete all 3 steps in guide 1 -> unlocks First Step + Guide Finisher
      final guide = SampleGuides.all.first;
      guidesController.completeNextStep(guide);
      guidesController.completeNextStep(guide);
      guidesController.completeNextStep(guide);

      expect(rewards1.unlockedBadgeCount, 2);
      expect(rewards1.totalXp, greaterThanOrEqualTo(60));
      expect(
        rewards1.isMilestoneReached(RewardsController.milestones.first),
        isTrue,
      );

      rewards1.claimMilestone(RewardsController.milestones.first.id);
      expect(
        rewards1.isMilestoneClaimed(RewardsController.milestones.first.id),
        isTrue,
      );
      rewards1.dispose();

      // Reload from SharedPreferences to verify persistence
      final rewards2 = RewardsController(
        guidesController: guidesController,
        quizController: quizController,
        storage: rewardsStorage,
      );
      addTearDown(() {
        rewards2.dispose();
        guidesController.dispose();
        quizController.dispose();
      });

      expect(
        rewards2.isMilestoneClaimed(RewardsController.milestones.first.id),
        isTrue,
      );
    });
  });
}
