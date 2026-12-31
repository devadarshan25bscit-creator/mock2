import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:formly_app/app/app.dart';
import 'package:formly_app/app/app_dependencies.dart';
import 'package:formly_app/core/constants/app_strings.dart';

void main() {
  testWidgets('navigates across Home, Items, and Settings tabs', (tester) async {
    final dependencies = AppDependencies();
    addTearDown(dependencies.dispose);

    await tester.pumpWidget(FormlyApp(dependencies: dependencies));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.welcomeTitle), findsOneWidget);

    await tester.tap(find.text(AppStrings.navItems));
    await tester.pumpAndSettle();
    expect(find.text('Explore modular folders'), findsOneWidget);

    await tester.tap(find.text(AppStrings.navSettings));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.themeModeLabel), findsOneWidget);
  });

  testWidgets('validates and creates a new item via form screen', (tester) async {
    final dependencies = AppDependencies();
    addTearDown(dependencies.dispose);

    await tester.pumpWidget(FormlyApp(dependencies: dependencies));
    await tester.pumpAndSettle();

    final createButton = find.text(AppStrings.createItem);
    await tester.ensureVisible(createButton);
    await tester.pumpAndSettle();
    await tester.tap(createButton);
    await tester.pumpAndSettle();

    // Submitting empty form shows validation message and stays on form.
    final saveButton = find.text(AppStrings.save);
    await tester.ensureVisible(saveButton);
    await tester.tap(saveButton);
    await tester.pumpAndSettle();
    expect(find.text('Title is required.'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).first, 'Build MVP');
    await tester.enterText(
      find.byType(TextFormField).last,
      'Create the first user workflow',
    );
    await tester.tap(find.text(AppStrings.save));
    await tester.pumpAndSettle();

    await tester.tap(find.text(AppStrings.navItems));
    await tester.pumpAndSettle();
    expect(find.text('Build MVP'), findsOneWidget);
  });

  testWidgets('switches theme mode from Settings', (tester) async {
    final dependencies = AppDependencies();
    addTearDown(dependencies.dispose);

    await tester.pumpWidget(FormlyApp(dependencies: dependencies));
    await tester.pumpAndSettle();

    await tester.tap(find.text(AppStrings.navSettings));
    await tester.pumpAndSettle();

    await tester.tap(find.text(AppStrings.themeDark));
    await tester.pumpAndSettle();

    expect(dependencies.themeController.themeMode, ThemeMode.dark);
  });
}
