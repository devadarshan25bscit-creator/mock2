import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:formly_app/app/app.dart';
import 'package:formly_app/app/app_dependencies.dart';
import 'package:formly_app/app/router/app_routes.dart';
import 'package:formly_app/core/constants/app_strings.dart';
import 'package:formly_app/features/auth/auth.dart';
import 'package:formly_app/features/guides/guides.dart';
import 'package:formly_app/features/onboarding/onboarding.dart';
import 'package:formly_app/features/reminders/reminders.dart';
import 'package:formly_app/features/rewards/rewards.dart';
import 'package:formly_app/features/settings/settings.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets(
      'End-to-end route smoke test covers all screens and unknown route fallback',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    final dependencies = AppDependencies(
      guidesStorage: SharedPreferencesGuidesStorage(prefs),
      remindersStorage: SharedPreferencesRemindersStorage(prefs),
      rewardsStorage: SharedPreferencesRewardsStorage(prefs),
      profileStorage: SharedPreferencesProfileStorage(prefs),
      authController: AuthController(initiallyAuthenticated: true),
      onboardingController: OnboardingController(initiallyCompleted: true),
    );
    addTearDown(dependencies.dispose);

    await tester.pumpWidget(
      FormlyApp(
        dependencies: dependencies,
        initialRoute: AppRoutes.home,
      ),
    );
    await tester.pumpAndSettle();

    final navigator = tester.state<NavigatorState>(find.byType(Navigator));

    // Guide Detail route
    navigator.pushNamed(
      AppRoutes.guideDetail,
      arguments: dependencies.guidesController.allGuides.first,
    );
    await tester.pumpAndSettle();
    expect(
      find.text(dependencies.guidesController.allGuides.first.title),
      findsWidgets,
    );
    navigator.pop();
    await tester.pumpAndSettle();

    // Items list & Item form routes
    navigator.pushNamed(AppRoutes.items);
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.itemsTitle), findsOneWidget);
    navigator.pushNamed(AppRoutes.itemForm);
    await tester.pumpAndSettle();
    expect(find.byType(TextFormField), findsWidgets);
    navigator.pop();
    await tester.pumpAndSettle();
    navigator.pop();
    await tester.pumpAndSettle();

    // Reminders & Assistant routes
    navigator.pushNamed(AppRoutes.reminders);
    await tester.pumpAndSettle();
    expect(find.text('Incomplete Checklists'), findsOneWidget);
    navigator.pop();
    await tester.pumpAndSettle();

    navigator.pushNamed(AppRoutes.assistant);
    await tester.pumpAndSettle();
    expect(find.text('Formly Assistant'), findsWidgets);
    navigator.pop();
    await tester.pumpAndSettle();

    // Unknown route fallback
    navigator.pushNamed('/unknown-route');
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.routeNotFound), findsWidgets);
  });

  test('Local storage adapters recover gracefully from malformed JSON',
      () async {
    SharedPreferences.setMockInitialValues({
      'formly_guides_state_v1': '{invalid-json',
      'formly_reminders_state_v1': '{invalid-json',
      'formly_rewards_state_v1': '{invalid-json',
      'formly_profile_details_v1': '{invalid-json',
      'formly_theme_mode_v1': 'nonexistent_mode',
    });
    final prefs = await SharedPreferences.getInstance();

    final guidesSnapshot = SharedPreferencesGuidesStorage(prefs).load();
    expect(guidesSnapshot.savedIds, isNotEmpty);

    final remindersSnapshot = SharedPreferencesRemindersStorage(prefs).load();
    expect(remindersSnapshot.preferences.notificationsEnabled, isTrue);

    final rewardsSnapshot = SharedPreferencesRewardsStorage(prefs).load();
    expect(rewardsSnapshot.streakDays, 1);

    final profileStorage = SharedPreferencesProfileStorage(prefs);
    expect(profileStorage.loadProfile().language, AppLanguage.english);
    expect(profileStorage.loadThemeMode(), ThemeMode.system);
  });
}
