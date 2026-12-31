import 'dart:async';

import '../features/auth/auth.dart';
import '../features/guides/guides.dart';
import '../features/home/home.dart';
import '../features/items/items.dart';
import '../features/onboarding/onboarding.dart';
import '../features/quiz/quiz.dart';
import '../features/settings/settings.dart';

/// Lightweight composition root wiring repositories and controllers together.
///
/// Pass fake repositories or controllers in tests, or swap implementations here
/// when adding persistence layers (e.g., SharedPreferences, SQLite, or REST).
class AppDependencies {
  AppDependencies({
    ItemRepository? itemRepository,
    GuidesStorage? guidesStorage,
    AuthController? authController,
    OnboardingController? onboardingController,
    GuidesController? guidesController,
    QuizController? quizController,
    ThemeController? themeController,
    HomeController? homeController,
  })  : itemRepository = itemRepository ?? InMemoryItemRepository(),
        authController = authController ?? AuthController(),
        onboardingController = onboardingController ?? OnboardingController(),
        guidesController =
            guidesController ?? GuidesController(storage: guidesStorage),
        quizController = quizController ?? QuizController(),
        themeController = themeController ?? ThemeController(),
        homeController = homeController ?? HomeController() {
    itemsController = ItemsController(this.itemRepository);
    unawaited(itemsController.loadItems());
  }

  final ItemRepository itemRepository;
  final AuthController authController;
  final OnboardingController onboardingController;
  final GuidesController guidesController;
  final QuizController quizController;
  final ThemeController themeController;
  final HomeController homeController;
  late final ItemsController itemsController;

  void dispose() {
    authController.dispose();
    onboardingController.dispose();
    guidesController.dispose();
    quizController.dispose();
    homeController.dispose();
    itemsController.dispose();
    themeController.dispose();
  }
}
