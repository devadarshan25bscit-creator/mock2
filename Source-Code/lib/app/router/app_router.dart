import 'package:flutter/material.dart';

import '../../core/constants/app_strings.dart';
import '../../features/assistant/assistant.dart';
import '../../features/auth/auth.dart';
import '../../features/guides/guides.dart';
import '../../features/home/home.dart';
import '../../features/items/items.dart';
import '../../features/onboarding/onboarding.dart';
import '../../features/reminders/reminders.dart';
import '../../shared/widgets/widgets.dart';
import '../app_dependencies.dart';
import 'app_routes.dart';

/// Centralized route generator with smooth fade/slide transitions.
class AppRouter {
  const AppRouter(this._dependencies);

  final AppDependencies _dependencies;

  Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return _buildSmoothRoute(
          settings: settings,
          builder: (_) => SplashScreen(
            authController: _dependencies.authController,
            onboardingController: _dependencies.onboardingController,
          ),
        );

      case AppRoutes.onboarding:
        return _buildSmoothRoute(
          settings: settings,
          builder: (_) => OnboardingScreen(
            onboardingController: _dependencies.onboardingController,
            authController: _dependencies.authController,
          ),
        );

      case AppRoutes.login:
        return _buildSmoothRoute(
          settings: settings,
          builder: (_) => LoginScreen(
            authController: _dependencies.authController,
          ),
        );

      case AppRoutes.register:
        return _buildSmoothRoute(
          settings: settings,
          builder: (_) => RegisterScreen(
            authController: _dependencies.authController,
          ),
        );

      case AppRoutes.guestAccess:
        return _buildSmoothRoute(
          settings: settings,
          builder: (_) => GuestAccessScreen(
            authController: _dependencies.authController,
          ),
        );

      case AppRoutes.home:
        return _buildSmoothRoute(
          settings: settings,
          builder: (_) => HomeScreen(
            homeController: _dependencies.homeController,
            itemsController: _dependencies.itemsController,
            guidesController: _dependencies.guidesController,
            remindersController: _dependencies.remindersController,
            quizController: _dependencies.quizController,
            rewardsController: _dependencies.rewardsController,
            profileController: _dependencies.profileController,
            themeController: _dependencies.themeController,
            authController: _dependencies.authController,
          ),
        );

      case AppRoutes.reminders:
        return _buildSmoothRoute(
          settings: settings,
          builder: (_) => RemindersScreen(
            remindersController: _dependencies.remindersController,
            guidesController: _dependencies.guidesController,
            itemsController: _dependencies.itemsController,
          ),
        );

      case AppRoutes.assistant:
        return _buildSmoothRoute(
          settings: settings,
          builder: (_) => AssistantScreen(
            assistantController: _dependencies.assistantController,
            guidesController: _dependencies.guidesController,
          ),
        );

      case AppRoutes.guideDetail:
        final guide = settings.arguments is GuideItem
            ? settings.arguments as GuideItem
            : SampleGuides.all.first;
        return _buildSmoothRoute(
          settings: settings,
          builder: (_) => GuideDetailScreen(
            guide: guide,
            guidesController: _dependencies.guidesController,
          ),
        );

      case AppRoutes.items:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (context) => AppScaffold(
            title: AppStrings.itemsTitle,
            floatingActionButton: FloatingActionButton(
              tooltip: AppStrings.createItem,
              onPressed: () =>
                  Navigator.of(context).pushNamed(AppRoutes.itemForm),
              child: const Icon(Icons.add_rounded),
            ),
            body: ItemsListScreen(controller: _dependencies.itemsController),
          ),
        );

      case AppRoutes.itemForm:
        final existing = settings.arguments is SampleItem
            ? settings.arguments as SampleItem
            : null;
        return MaterialPageRoute<bool>(
          settings: settings,
          builder: (_) => ItemFormScreen(
            controller: _dependencies.itemsController,
            existingItem: existing,
          ),
        );

      default:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const AppScaffold(
            title: AppStrings.routeNotFound,
            body: EmptyStateView(
              icon: Icons.explore_off_outlined,
              title: AppStrings.routeNotFound,
              subtitle: 'The requested page does not exist.',
            ),
          ),
        );
    }
  }

  PageRoute<void> _buildSmoothRoute({
    required RouteSettings settings,
    required WidgetBuilder builder,
  }) {
    return PageRouteBuilder<void>(
      settings: settings,
      transitionDuration: const Duration(milliseconds: 280),
      reverseTransitionDuration: const Duration(milliseconds: 240),
      pageBuilder: (context, animation, secondaryAnimation) => builder(context),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
          reverseCurve: Curves.easeInCubic,
        );
        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0.03, 0),
              end: Offset.zero,
            ).animate(curved),
            child: child,
          ),
        );
      },
    );
  }
}
