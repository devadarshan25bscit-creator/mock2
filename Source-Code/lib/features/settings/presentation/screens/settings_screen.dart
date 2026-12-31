import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/theme.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../../auth/auth.dart';
import '../../../guides/guides.dart';
import '../../../quiz/quiz.dart';
import '../../../reminders/reminders.dart';
import '../../../rewards/rewards.dart';
import '../controllers/theme_controller.dart';
import '../widgets/personal_dashboard_section.dart';

/// Application settings screen featuring account session, theme switching, and info.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    required this.themeController,
    required this.authController,
    required this.remindersController,
    required this.guidesController,
    required this.quizController,
    required this.rewardsController,
    super.key,
  });

  final ThemeController themeController;
  final AuthController authController;
  final RemindersController remindersController;
  final GuidesController guidesController;
  final QuizController quizController;
  final RewardsController rewardsController;

  String get _platformLabel {
    if (kIsWeb) return 'Web';
    return defaultTargetPlatform.name.toUpperCase();
  }

  void _signOut(BuildContext context) {
    authController.signOut();
    Navigator.of(context).pushNamedAndRemoveUntil(
      AppRoutes.login,
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([
        themeController,
        authController,
        remindersController,
      ]),
      builder: (context, _) {
        final accountTitle = authController.displayName ??
            authController.userEmail ??
            AppStrings.guestAccount;
        final accountSubtitle = authController.isGuest
            ? 'Local guest session'
            : (authController.userEmail ?? 'Signed in');

        return ListView(
          key: const PageStorageKey('profile_scroll'),
          children: [
            PersonalDashboardSection(
              guidesController: guidesController,
              quizController: quizController,
              rewardsController: rewardsController,
            ),
            const SizedBox(height: AppSpacing.lg),
            const SectionHeader(title: AppStrings.accountSection),
            const SizedBox(height: AppSpacing.xs),
            AppCard(
              padding: EdgeInsets.zero,
              child: ListTile(
                leading: const AppIconBadge(
                  icon: Icons.person_rounded,
                  tone: AppIconBadgeTone.primary,
                  size: 38,
                  iconSize: 20,
                ),
                title: Text(accountTitle),
                subtitle: Text(accountSubtitle),
                trailing: TextButton.icon(
                  onPressed: () => _signOut(context),
                  icon: const Icon(Icons.logout_rounded, size: 18),
                  label: const Text(AppStrings.signOut),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            const SectionHeader(title: 'Notifications'),
            const SizedBox(height: AppSpacing.xs),
            AppCard(
              padding: EdgeInsets.zero,
              child: ListTile(
                leading: const AppIconBadge(
                  icon: Icons.notifications_active_rounded,
                  tone: AppIconBadgeTone.warning,
                  size: 36,
                  iconSize: 20,
                ),
                title: const Text('Reminders & Preferences'),
                subtitle: Text(
                  remindersController.preferences.notificationsEnabled
                      ? '${remindersController.activeCount} active reminders'
                      : 'Notifications paused',
                ),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () =>
                    Navigator.of(context).pushNamed(AppRoutes.reminders),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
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
