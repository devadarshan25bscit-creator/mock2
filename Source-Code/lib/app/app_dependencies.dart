import 'dart:async';

import '../features/home/home.dart';
import '../features/items/items.dart';
import '../features/settings/settings.dart';

/// Lightweight composition root wiring repositories and controllers together.
///
/// Pass fake repositories in tests or swap implementations here when adding
/// persistence layers (e.g., SharedPreferences, SQLite, or REST clients).
class AppDependencies {
  AppDependencies({
    ItemRepository? itemRepository,
    ThemeController? themeController,
    HomeController? homeController,
  })  : itemRepository = itemRepository ?? InMemoryItemRepository(),
        themeController = themeController ?? ThemeController(),
        homeController = homeController ?? HomeController() {
    itemsController = ItemsController(this.itemRepository);
    unawaited(itemsController.loadItems());
  }

  final ItemRepository itemRepository;
  final ThemeController themeController;
  final HomeController homeController;
  late final ItemsController itemsController;

  void dispose() {
    homeController.dispose();
    itemsController.dispose();
    themeController.dispose();
  }
}
