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
import '../../domain/models/profile_models.dart';
import '../controllers/profile_controller.dart';
import '../controllers/theme_controller.dart';
import '../widgets/edit_profile_sheet.dart';
import '../widgets/personal_dashboard_section.dart';

/// Profile management screen with editable details, language, theme,
/// notification settings, layout preferences, and personal dashboard.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    required this.profileController,
    required this.themeController,
    required this.authController,
    required this.remindersController,
    required this.guidesController,
    required this.quizController,
    required this.rewardsController,
    super.key,
  });

  final ProfileController profileController;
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

  Future<void> _openEditProfile(BuildContext context) async {
    final saved = await EditProfileSheet.show(
      context,
      profileController: profileController,
    );
    if (saved == true && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile details updated.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([
        profileController,
        themeController,
        authController,
        remindersController,
      ]),
      builder: (context, _) {
        final isCompact = profileController.isCompactLayout;
        final sectionGap = isCompact ? AppSpacing.sm : AppSpacing.lg;
        final profile = profileController.profile;
        final displayName = profileController.effectiveDisplayName;
        final email = profileController.effectiveEmail;
        final prefs = remindersController.preferences;
        final colors = Theme.of(context).colorScheme;
        final textTheme = Theme.of(context).textTheme;

        return ListView(
          key: const PageStorageKey('profile_scroll'),
          children: [
            AppCard(
              padding: EdgeInsets.all(isCompact ? AppSpacing.sm : AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: isCompact ? 24 : 28,
                        backgroundColor: colors.primaryContainer,
                        child: Text(
                          profileController.initials,
                          style: textTheme.titleMedium?.copyWith(
                            color: colors.onPrimaryContainer,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              displayName,
                              style: textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              email.isNotEmpty
                                  ? email
                                  : (authController.isGuest
                                      ? 'Local guest session'
                                      : 'Signed in'),
                              style: textTheme.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                            if (profile.location.isNotEmpty ||
                                profile.phone.isNotEmpty) ...[
                              const SizedBox(height: 4),
                              Text(
                                [
                                  if (profile.location.isNotEmpty)
                                    profile.location,
                                  if (profile.phone.isNotEmpty) profile.phone,
                                ].join(' • '),
                                style: textTheme.labelSmall?.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      FilledButton.tonalIcon(
                        key: const ValueKey('edit_profile_button'),
                        onPressed: () => _openEditProfile(context),
                        icon: const Icon(Icons.edit_outlined, size: 16),
                        label: const Text('Edit'),
                      ),
                    ],
                  ),
                  if (profile.bio.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      profile.bio,
                      style: textTheme.bodySmall,
                    ),
                  ],
                ],
              ),
            ),
            SizedBox(height: sectionGap),
            PersonalDashboardSection(
              guidesController: guidesController,
              quizController: quizController,
              rewardsController: rewardsController,
            ),
            SizedBox(height: sectionGap),
            const SectionHeader(title: 'Language & Layout'),
            const SizedBox(height: AppSpacing.xs),
            AppCard(
              padding: EdgeInsets.all(isCompact ? AppSpacing.sm : AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const AppIconBadge(
                        icon: Icons.translate_rounded,
                        tone: AppIconBadgeTone.info,
                        size: 36,
                        iconSize: 20,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(
                          'Preferred Language',
                          style: textTheme.titleMedium,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  DropdownButtonFormField<AppLanguage>(
                    key: const ValueKey('language_dropdown'),
                    initialValue: profile.language,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.language_rounded),
                      isDense: true,
                    ),
                    items: AppLanguage.values
                        .map(
                          (lang) => DropdownMenuItem<AppLanguage>(
                            value: lang,
                            child: Text('${lang.label} (${lang.nativeLabel})'),
                          ),
                        )
                        .toList(growable: false),
                    onChanged: (selected) {
                      if (selected != null) {
                        profileController.setLanguage(selected);
                      }
                    },
                  ),
                  const Divider(height: AppSpacing.lg),
                  Row(
                    children: [
                      const AppIconBadge(
                        icon: Icons.view_agenda_outlined,
                        tone: AppIconBadgeTone.secondary,
                        size: 36,
                        iconSize: 20,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Profile & Card Layout',
                              style: textTheme.titleMedium,
                            ),
                            Text(
                              profile.layoutMode.description,
                              style: textTheme.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  SizedBox(
                    width: double.infinity,
                    child: SegmentedButton<AppLayoutMode>(
                      segments: AppLayoutMode.values
                          .map(
                            (mode) => ButtonSegment<AppLayoutMode>(
                              value: mode,
                              label: Text(mode.label),
                              icon: Icon(
                                mode == AppLayoutMode.comfortable
                                    ? Icons.view_stream_rounded
                                    : Icons.view_compact_rounded,
                              ),
                            ),
                          )
                          .toList(growable: false),
                      selected: {profile.layoutMode},
                      onSelectionChanged: (selection) {
                        profileController.setLayoutMode(selection.first);
                      },
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: sectionGap),
            const SectionHeader(title: AppStrings.appearanceSection),
            const SizedBox(height: AppSpacing.xs),
            AppCard(
              padding: EdgeInsets.all(isCompact ? AppSpacing.sm : AppSpacing.md),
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
                        style: textTheme.titleMedium,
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
            SizedBox(height: sectionGap),
            const SectionHeader(title: 'Notification Settings'),
            const SizedBox(height: AppSpacing.xs),
            AppCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  SwitchListTile(
                    key: const ValueKey('profile_notifications_switch'),
                    secondary: const AppIconBadge(
                      icon: Icons.notifications_active_rounded,
                      tone: AppIconBadgeTone.warning,
                      size: 36,
                      iconSize: 20,
                    ),
                    title: const Text('Enable Notifications'),
                    subtitle: Text(
                      prefs.notificationsEnabled
                          ? '${remindersController.activeCount} active reminders'
                          : 'Notifications paused',
                    ),
                    value: prefs.notificationsEnabled,
                    onChanged: remindersController.setNotificationsEnabled,
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    title: const Text('Deadline Alerts'),
                    subtitle: const Text('Notify before official due dates'),
                    value: prefs.deadlineReminders,
                    onChanged: prefs.notificationsEnabled
                        ? remindersController.setDeadlineReminders
                        : null,
                  ),
                  const Divider(height: 1),
                  SwitchListTile(
                    title: const Text('Checklist Reminders'),
                    subtitle: const Text('Nudge for missing documents'),
                    value: prefs.checklistReminders,
                    onChanged: prefs.notificationsEnabled
                        ? remindersController.setChecklistReminders
                        : null,
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.tune_rounded),
                    title: const Text('Reminders & Preferences'),
                    subtitle: Text('Lead time: ${prefs.leadTimeHours}h before'),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () =>
                        Navigator.of(context).pushNamed(AppRoutes.reminders),
                  ),
                ],
              ),
            ),
            SizedBox(height: sectionGap),
            const SectionHeader(title: AppStrings.accountSection),
            const SizedBox(height: AppSpacing.xs),
            AppCard(
              padding: EdgeInsets.zero,
              child: ListTile(
                leading: const AppIconBadge(
                  icon: Icons.logout_rounded,
                  tone: AppIconBadgeTone.primary,
                  size: 36,
                  iconSize: 20,
                ),
                title: Text(displayName),
                subtitle: Text(
                  authController.isGuest
                      ? 'Local guest session'
                      : (email.isNotEmpty ? email : 'Signed in'),
                ),
                trailing: TextButton.icon(
                  onPressed: () => _signOut(context),
                  icon: const Icon(Icons.logout_rounded, size: 18),
                  label: const Text(AppStrings.signOut),
                ),
              ),
            ),
            SizedBox(height: sectionGap),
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
