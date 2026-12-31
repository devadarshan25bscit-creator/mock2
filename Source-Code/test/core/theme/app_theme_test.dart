import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:formly_app/app/app.dart';
import 'package:formly_app/app/app_dependencies.dart';
import 'package:formly_app/app/router/app_routes.dart';
import 'package:formly_app/core/constants/app_constants.dart';
import 'package:formly_app/core/theme/theme.dart';
import 'package:formly_app/features/auth/auth.dart';
import 'package:formly_app/features/settings/settings.dart';

double _contrastRatio(Color foreground, Color background) {
  final l1 = foreground.computeLuminance();
  final l2 = background.computeLuminance();
  final lighter = math.max(l1, l2);
  final darker = math.min(l1, l2);
  return (lighter + 0.05) / (darker + 0.05);
}

void main() {
  test('Light and dark themes meet WCAG AA contrast and define component themes',
      () {
    for (final theme in [AppTheme.light, AppTheme.dark]) {
      final scheme = theme.colorScheme;

      expect(_contrastRatio(scheme.onSurface, scheme.surface), greaterThanOrEqualTo(4.5));
      expect(
        _contrastRatio(scheme.onSurfaceVariant, scheme.surface),
        greaterThanOrEqualTo(4.5),
      );
      expect(_contrastRatio(scheme.onPrimary, scheme.primary), greaterThanOrEqualTo(4.5));
      expect(
        _contrastRatio(scheme.onPrimaryContainer, scheme.primaryContainer),
        greaterThanOrEqualTo(4.5),
      );
      expect(
        _contrastRatio(scheme.onSecondaryContainer, scheme.secondaryContainer),
        greaterThanOrEqualTo(4.5),
      );
      expect(
        _contrastRatio(scheme.onErrorContainer, scheme.errorContainer),
        greaterThanOrEqualTo(4.5),
      );

      expect(theme.dialogTheme.shape, isNotNull);
      expect(theme.bottomSheetTheme.shape, isNotNull);
      expect(theme.chipTheme.shape, isNotNull);
      expect(theme.switchTheme.thumbColor, isNotNull);
      expect(theme.iconButtonTheme.style?.minimumSize?.resolve({}),
          const Size(AppConstants.minTouchTarget, AppConstants.minTouchTarget));
      expect(theme.materialTapTargetSize, MaterialTapTargetSize.padded);
    }
  });

  test('AppBreakpoints adapts padding, grid columns, and content width', () {
    expect(AppBreakpoints.horizontalPadding(320), AppSpacing.sm);
    expect(AppBreakpoints.horizontalPadding(400), AppSpacing.md);
    expect(AppBreakpoints.horizontalPadding(700), AppSpacing.lg);
    expect(AppBreakpoints.horizontalPadding(1024), AppSpacing.xl);

    expect(AppBreakpoints.gridColumns(360), 1);
    expect(AppBreakpoints.gridColumns(640), 2);
    expect(AppBreakpoints.gridColumns(1000), 3);

    expect(AppBreakpoints.maxContentWidthFor(400), AppConstants.maxContentWidth);
    expect(AppBreakpoints.maxContentWidthFor(1000), 880.0);
  });

  testWidgets(
      'App renders cleanly in dark mode with 1.8x scalable text and responsive viewports',
      (tester) async {
    final dependencies = AppDependencies(
      authController: AuthController(
        initiallyAuthenticated: true,
        initialDisplayName: 'Alex Rivera',
      ),
      themeController: ThemeController(ThemeMode.dark),
    );
    addTearDown(dependencies.dispose);

    // Narrow phone viewport + 1.8x accessibility text scaling.
    tester.view.physicalSize = const Size(360, 740);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(textScaler: TextScaler.linear(1.8)),
        child: FormlyApp(
          dependencies: dependencies,
          initialRoute: AppRoutes.home,
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Expanded tablet/desktop viewport.
    tester.view.physicalSize = const Size(1024, 768);
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });
}
