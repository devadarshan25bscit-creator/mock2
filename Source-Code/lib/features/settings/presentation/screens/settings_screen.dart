import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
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
            const SizedBox(height: AppConstants.spacingXs),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.themeModeLabel,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: AppConstants.spacingSm),
                  SizedBox(
                    width: double.infinity,
                    child: SegmentedButton<ThemeMode>(
                      segments: const [
                        ButtonSegment(
                          value: ThemeMode.system,
                          label: Text(AppStrings.themeSystem),
                          icon: Icon(Icons.brightness_auto_outlined),
                        ),
                        ButtonSegment(
                          value: ThemeMode.light,
                          label: Text(AppStrings.themeLight),
                          icon: Icon(Icons.light_mode_outlined),
                        ),
                        ButtonSegment(
                          value: ThemeMode.dark,
                          label: Text(AppStrings.themeDark),
                          icon: Icon(Icons.dark_mode_outlined),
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
            const SizedBox(height: AppConstants.spacingLg),
            const SectionHeader(title: AppStrings.aboutSection),
            const SizedBox(height: AppConstants.spacingXs),
            AppCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  const ListTile(
                    leading: Icon(Icons.info_outline),
                    title: Text(AppStrings.versionLabel),
                    trailing: Text(AppConstants.appVersion),
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.devices_outlined),
                    title: const Text(AppStrings.platformLabel),
                    trailing: Text(_platformLabel),
                  ),
                  const Divider(),
                  const ListTile(
                    leading: Icon(Icons.layers_outlined),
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
