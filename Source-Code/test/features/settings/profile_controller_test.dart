import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:formly_app/features/auth/auth.dart';
import 'package:formly_app/features/settings/settings.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('ProfileController updates details, syncs auth, and persists locally',
      () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final storage = SharedPreferencesProfileStorage(prefs);

    final auth = AuthController(
      initiallyAuthenticated: true,
      initialEmail: 'alex@example.com',
      initialDisplayName: 'Alex',
    );
    final controller = ProfileController(
      authController: auth,
      storage: storage,
    );

    expect(controller.effectiveDisplayName, 'Alex');
    expect(controller.initials, 'AL');
    expect(controller.language, AppLanguage.english);
    expect(controller.layoutMode, AppLayoutMode.comfortable);

    controller.updateDetails(
      displayName: 'Alex Rivera',
      email: 'alex.rivera@example.com',
      phone: '+91 9876543210',
      location: 'Bengaluru',
      bio: 'Preparing passport and tax forms.',
    );
    controller.setLanguage(AppLanguage.hindi);
    controller.setLayoutMode(AppLayoutMode.compact);

    expect(controller.effectiveDisplayName, 'Alex Rivera');
    expect(controller.initials, 'AR');
    expect(auth.displayName, 'Alex Rivera');
    expect(auth.userEmail, 'alex.rivera@example.com');
    expect(controller.isCompactLayout, isTrue);

    await Future<void>.delayed(Duration.zero);

    final reloaded = ProfileController(
      authController: AuthController(initiallyAuthenticated: true),
      storage: storage,
    );
    expect(reloaded.profile.displayName, 'Alex Rivera');
    expect(reloaded.profile.phone, '+91 9876543210');
    expect(reloaded.profile.location, 'Bengaluru');
    expect(reloaded.language, AppLanguage.hindi);
    expect(reloaded.layoutMode, AppLayoutMode.compact);
  });

  test('ThemeController persists selected theme mode via ProfileStorage',
      () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final storage = SharedPreferencesProfileStorage(prefs);

    final theme = ThemeController(null, storage);
    expect(theme.themeMode, ThemeMode.system);

    theme.setThemeMode(ThemeMode.dark);
    await Future<void>.delayed(Duration.zero);

    final reloadedTheme = ThemeController(null, storage);
    expect(reloadedTheme.themeMode, ThemeMode.dark);
  });
}
