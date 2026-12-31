import 'dart:async';

import '../features/auth/auth.dart';
import '../features/home/home.dart';
import '../features/items/items.dart';
import '../features/onboarding/onboarding.dart';
import '../features/settings/settings.dart';

/// Lightweight composition root wiring repositories and controllers together.
///
/// Pass fake repositories or controllers in tests, or swap implementations here
/// when adding persistence layers (e.g., SharedPreferences, SQLite, or REST).
class AppDependencies {
  AppDependencies({
    ItemRepository? itemRepository,
    AuthController? authController,
    OnboardingController? onboardingController,
    ThemeController? themeController,
    HomeController? homeController,
  })  : itemRepository = itemRepository ?? InMemoryItemRepository(),
        authController = authController ?? AuthController(),
        onboardingController = onboardingController ?? OnboardingController(),
        themeController = themeController ?? ThemeController(),
        homeController = homeController ?? HomeController() {
    itemsController = ItemsController(this.itemRepository);
    unawaited(itemsController.loadItems());
  }

  final ItemRepository itemRepository;
  final AuthController authController;
  final OnboardingController onboardingController;
  final ThemeController themeController;
  final HomeController homeController;
  late final ItemsController itemsController;

  void dispose() {
    authController.dispose();
    onboardingController.dispose();
    homeController.dispose();
    itemsController.dispose();
    themeController.dispose();
  }
}
