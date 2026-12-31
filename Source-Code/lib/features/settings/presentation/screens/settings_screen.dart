import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/theme.dart';
import '../../../../shared/widgets/widgets.dart';
import '../controllers/theme_controller.dart';

/// Application settings screen featuring light/dark/system theme switching.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    required this.themeController,
    super.key,
  });

  final ThemeController themeController;

  String get _platformLabel {
    if (kIsWeb) return 'Web';
    return defaultTargetPlatform.name.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: themeController,
      builder: (context, _) {
        return ListView(
          children: [
            const SectionHeader(title: AppStrings.appearanceSection),
            const SizedBox(height: AppSpacing.xs),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const AppIconBadge(
                        icon: Icons.contrast_rounded,
                        tone: AppIconBadgeTone.secondary,
                        size: 36,
                        iconSize: 20,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Text(
                        AppStrings.themeModeLabel,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  SizedBox(
                    width: double.infinity,
                    child: SegmentedButton<ThemeMode>(
                      segments: const [
                        ButtonSegment(
                          value: ThemeMode.system,
                          label: Text(AppStrings.themeSystem),
                          icon: Icon(Icons.brightness_auto_rounded),
                        ),
                        ButtonSegment(
                          value: ThemeMode.light,
                          label: Text(AppStrings.themeLight),
                          icon: Icon(Icons.light_mode_rounded),
                        ),
                        ButtonSegment(
                          value: ThemeMode.dark,
                          label: Text(AppStrings.themeDark),
                          icon: Icon(Icons.dark_mode_rounded),
                        ),
                      ],
                      selected: {themeController.themeMode},
                      onSelectionChanged: (selection) {
                        themeController.setThemeMode(selection.first);
                      },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            const SectionHeader(title: AppStrings.aboutSection),
            const SizedBox(height: AppSpacing.xs),
            AppCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  const ListTile(
                    leading: AppIconBadge(
                      icon: Icons.info_outline_rounded,
                      tone: AppIconBadgeTone.primary,
                      size: 36,
                      iconSize: 20,
                    ),
                    title: Text(AppStrings.versionLabel),
                    trailing: Text(AppConstants.appVersion),
                  ),
                  const Divider(),
                  ListTile(
                    leading: const AppIconBadge(
                      icon: Icons.devices_rounded,
                      tone: AppIconBadgeTone.info,
                      size: 36,
                      iconSize: 20,
                    ),
                    title: const Text(AppStrings.platformLabel),
                    trailing: Text(_platformLabel),
                  ),
                  const Divider(),
                  const ListTile(
                    leading: AppIconBadge(
                      icon: Icons.layers_rounded,
                      tone: AppIconBadgeTone.secondary,
                      size: 36,
                      iconSize: 20,
                    ),
                    title: Text(AppStrings.architectureLabel),
                    trailing: Text(AppStrings.architectureValue),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
