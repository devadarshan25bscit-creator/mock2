import 'dart:async';

import '../features/assistant/assistant.dart';
import '../features/auth/auth.dart';
import '../features/guides/guides.dart';
import '../features/home/home.dart';
import '../features/items/items.dart';
import '../features/onboarding/onboarding.dart';
import '../features/quiz/quiz.dart';
import '../features/reminders/reminders.dart';
import '../features/rewards/rewards.dart';
import '../features/settings/settings.dart';

/// Lightweight composition root wiring repositories and controllers together.
///
/// Pass fake repositories or controllers in tests, or swap implementations here
/// when adding persistence layers (e.g., SharedPreferences, SQLite, or REST).
class AppDependencies {
  AppDependencies({
    ItemRepository? itemRepository,
    GuidesStorage? guidesStorage,
    RemindersStorage? remindersStorage,
    RewardsStorage? rewardsStorage,
    ProfileStorage? profileStorage,
    AuthController? authController,
    OnboardingController? onboardingController,
    GuidesController? guidesController,
    AssistantController? assistantController,
    RemindersController? remindersController,
    QuizController? quizController,
    RewardsController? rewardsController,
    ProfileController? profileController,
    ThemeController? themeController,
    HomeController? homeController,
  })  : itemRepository = itemRepository ?? InMemoryItemRepository(),
        authController = authController ?? AuthController(),
        onboardingController = onboardingController ?? OnboardingController(),
        guidesController =
            guidesController ?? GuidesController(storage: guidesStorage),
        remindersController = remindersController ??
            RemindersController(storage: remindersStorage),
        quizController = quizController ?? QuizController(),
        themeController =
            themeController ?? ThemeController(null, profileStorage),
        homeController = homeController ?? HomeController() {
    this.assistantController =
        assistantController ?? AssistantController(this.guidesController.allGuides);
    this.rewardsController = rewardsController ??
        RewardsController(
          guidesController: this.guidesController,
          quizController: this.quizController,
          storage: rewardsStorage,
        );
    this.profileController = profileController ??
        ProfileController(
          authController: this.authController,
          storage: profileStorage,
        );
    itemsController = ItemsController(this.itemRepository);
    unawaited(itemsController.loadItems());
  }

  final ItemRepository itemRepository;
  final AuthController authController;
  final OnboardingController onboardingController;
  final GuidesController guidesController;
  late final AssistantController assistantController;
  final RemindersController remindersController;
  final QuizController quizController;
  late final RewardsController rewardsController;
  late final ProfileController profileController;
  final ThemeController themeController;
  final HomeController homeController;
  late final ItemsController itemsController;

  void dispose() {
    authController.dispose();
    onboardingController.dispose();
    guidesController.dispose();
    assistantController.dispose();
    remindersController.dispose();
    rewardsController.dispose();
    profileController.dispose();
    quizController.dispose();
    homeController.dispose();
    itemsController.dispose();
    themeController.dispose();
  }
}
