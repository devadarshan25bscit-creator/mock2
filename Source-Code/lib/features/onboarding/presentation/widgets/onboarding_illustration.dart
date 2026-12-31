import 'package:flutter/material.dart';

import '../../../../core/theme/theme.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../domain/models/onboarding_page_data.dart';

/// Bespoke Blue, White & Indigo vector-style illustrations for each onboarding slide.
class OnboardingIllustration extends StatelessWidget {
  const OnboardingIllustration({
    required this.kind,
    super.key,
  });

  final OnboardingIllustrationKind kind;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      height: 236,
      width: double.infinity,
      decoration: BoxDecoration(
        color: isDark ? AppColors.blueTintDark.withValues(alpha: 0.45) : AppColors.blueTintLight,
        borderRadius: AppRadii.heroCard,
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: -30,
            right: -20,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: (isDark ? AppColors.brandIndigo : AppColors.indigoTintLight)
                    .withValues(alpha: isDark ? 0.25 : 0.9),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: switch (kind) {
              OnboardingIllustrationKind.overview => _OverviewCard(),
              OnboardingIllustrationKind.benefits => _BenefitsCard(),
              OnboardingIllustrationKind.understanding => _UnderstandingCard(),
            },
          ),
        ],
      ),
    );
  }
}

class _OverviewCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppCard(
      elevated: true,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              const FormlyLogo(size: 36, showShadow: false),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 10,
                      width: 110,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary,
                        borderRadius: BorderRadius.circular(AppRadii.pill),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      height: 8,
                      width: 72,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.outlineVariant,
                        borderRadius: BorderRadius.circular(AppRadii.pill),
                      ),
                    ),
                  ],
                ),
              ),
              const AppIconBadge(
                icon: Icons.auto_awesome_rounded,
                tone: AppIconBadgeTone.secondary,
                size: 32,
                iconSize: 18,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          _MockRow(color: theme.colorScheme.primaryContainer, widthFactor: 0.9),
          const SizedBox(height: AppSpacing.xs),
          _MockRow(color: theme.colorScheme.secondaryContainer, widthFactor: 0.72),
        ],
      ),
    );
  }
}

class _BenefitsCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppCard(
          elevated: true,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          child: Row(
            children: [
              const AppIconBadge(
                icon: Icons.bolt_rounded,
                tone: AppIconBadgeTone.primary,
                size: 38,
                iconSize: 20,
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  'Instant inline validation',
                  style: theme.textTheme.titleSmall,
                ),
              ),
              const Icon(Icons.check_circle_rounded, color: AppColors.success),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        AppCard(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          child: Row(
            children: [
              const AppIconBadge(
                icon: Icons.shield_rounded,
                tone: AppIconBadgeTone.secondary,
                size: 38,
                iconSize: 20,
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  'Private, offline-ready speed',
                  style: theme.textTheme.titleSmall,
                ),
              ),
              const Icon(Icons.verified_rounded, color: AppColors.brandBlue),
            ],
          ),
        ),
      ],
    );
  }
}

class _UnderstandingCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppCard(
      elevated: true,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Text('Clear Field Label', style: theme.textTheme.labelLarge),
              const Spacer(),
              const AppIconBadge(
                icon: Icons.help_outline_rounded,
                tone: AppIconBadgeTone.info,
                size: 28,
                iconSize: 16,
                isCircular: true,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.sm,
            ),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHighest,
              borderRadius: AppRadii.control,
              border: Border.all(color: theme.colorScheme.primary, width: 1.5),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.edit_note_rounded,
                  size: 18,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: AppSpacing.xs),
                Expanded(
                  child: Text(
                    'Guided hints show what to type',
                    style: theme.textTheme.bodySmall,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Row(
            children: [
              const Icon(
                Icons.check_circle_outline_rounded,
                size: 15,
                color: AppColors.success,
              ),
              const SizedBox(width: 4),
              Text(
                'Looks great — ready to submit',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.brightness == Brightness.dark
                      ? AppColors.successDark
                      : AppColors.success,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MockRow extends StatelessWidget {
  const _MockRow({
    required this.color,
    required this.widthFactor,
  });

  final Color color;
  final double widthFactor;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: FractionallySizedBox(
        widthFactor: widthFactor,
        child: Container(
          height: 26,
          decoration: BoxDecoration(
            color: color,
            borderRadius: AppRadii.badge,
          ),
        ),
      ),
    );
  }
}
