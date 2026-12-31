import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:formly_app/features/settings/settings.dart';

void main() {
  test('ThemeController notifies listeners only when theme mode changes', () {
    final controller = ThemeController();
    var notifications = 0;
    controller.addListener(() => notifications++);

    expect(controller.themeMode, ThemeMode.system);

    controller.setThemeMode(ThemeMode.system);
    expect(notifications, 0);

    controller.setThemeMode(ThemeMode.dark);
    expect(controller.themeMode, ThemeMode.dark);
    expect(notifications, 1);

    controller.dispose();
  });
}
