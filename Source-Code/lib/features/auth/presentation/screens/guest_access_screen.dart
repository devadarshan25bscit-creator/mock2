import 'package:flutter/material.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/utils/validators.dart';
import '../../../../shared/widgets/widgets.dart';
import '../controllers/auth_controller.dart';

/// Dedicated Guest Access screen explaining local workspace capabilities
/// and allowing optional display-name personalization.
class GuestAccessScreen extends StatefulWidget {
  const GuestAccessScreen({
    required this.authController,
    super.key,
  });

  final AuthController authController;

  @override
  State<GuestAccessScreen> createState() => _GuestAccessScreenState();
}

class _GuestAccessScreenState extends State<GuestAccessScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _enterGuestWorkspace() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    widget.authController.signInAsGuest(displayName: _nameController.text);
    Navigator.of(context).pushNamedAndRemoveUntil(
      AppRoutes.home,
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppScaffold(
      title: AppStrings.guestTitle,
      body: Center(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Center(
                  child: AppIconBadge(
                    icon: Icons.explore_rounded,
                    tone: AppIconBadgeTone.secondary,
                    size: 64,
                    iconSize: 32,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  AppStrings.guestTitle,
                  style: theme.textTheme.headlineMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  AppStrings.guestSubtitle,
                  style: theme.textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.lg),
                AppCard(
                  elevated: true,
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const _GuestBenefitRow(
                          icon: Icons.bolt_rounded,
                          tone: AppIconBadgeTone.primary,
                          title: 'Instant access',
                          subtitle:
                              'Explore the dashboard, items, and themes right away.',
                        ),
                        const SizedBox(height: AppSpacing.md),
                        const _GuestBenefitRow(
                          icon: Icons.shield_rounded,
                          tone: AppIconBadgeTone.info,
                          title: 'Local-only session',
                          subtitle:
                              'Everything stays private on your device with no sign-up.',
                        ),
                        const SizedBox(height: AppSpacing.md),
                        const _GuestBenefitRow(
                          icon: Icons.upgrade_rounded,
                          tone: AppIconBadgeTone.secondary,
                          title: 'Create an account anytime',
                          subtitle:
                              'Sign out from Settings whenever you want to register.',
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        AppTextField(
                          controller: _nameController,
                          label: AppStrings.guestNameLabel,
                          hint: AppStrings.guestNameHint,
                          prefixIcon: const Icon(Icons.badge_outlined),
                          textCapitalization: TextCapitalization.words,
                          textInputAction: TextInputAction.done,
                          onFieldSubmitted: (_) => _enterGuestWorkspace(),
                          validator: (value) => Validators.maxLength(
                            value,
                            30,
                            fieldName: 'Display name',
                          ),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        AppButton(
                          label: AppStrings.enterGuestWorkspace,
                          icon: Icons.arrow_forward_rounded,
                          isExpanded: true,
                          onPressed: _enterGuestWorkspace,
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        AppButton(
                          label: AppStrings.signIn,
                          variant: AppButtonVariant.text,
                          isExpanded: true,
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _GuestBenefitRow extends StatelessWidget {
  const _GuestBenefitRow({
    required this.icon,
    required this.tone,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final AppIconBadgeTone tone;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppIconBadge(
          icon: icon,
          tone: tone,
          size: 38,
          iconSize: 20,
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: theme.textTheme.titleSmall),
              const SizedBox(height: 2),
              Text(subtitle, style: theme.textTheme.bodySmall),
            ],
          ),
        ),
      ],
    );
  }
}
