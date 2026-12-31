import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/theme.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../domain/models/guide_item.dart';
import '../controllers/guides_controller.dart';

/// Full-page interactive guide covering Form Purpose, Eligibility,
/// Required Documents, Fees, Deadlines, Interactive Step-by-Step Progress,
/// Next Actions, and Official Links.
class GuideDetailScreen extends StatelessWidget {
  const GuideDetailScreen({
    required this.guide,
    required this.guidesController,
    super.key,
  });

  final GuideItem guide;
  final GuidesController guidesController;

  Future<void> _copyLink(BuildContext context, GuideOfficialLink link) async {
    await Clipboard.setData(ClipboardData(text: link.url));
    if (!context.mounted) return;
    context.showSnackBar('Copied link: ${link.url}');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListenableBuilder(
      listenable: guidesController,
      builder: (context, _) {
        final isSaved = guidesController.isSaved(guide.id);
        final completedCount = guidesController.completedStepCount(guide.id);
        final totalSteps = guide.steps.length;
        final progress = guidesController.progressForGuide(guide);
        final nextIndex = guidesController.nextIncompleteStepIndex(guide);
        final allDone = nextIndex == null && totalSteps > 0;

        return AppScaffold(
          title: guide.category.label,
          actions: [
            IconButton(
              tooltip: isSaved ? 'Remove bookmark' : 'Save guide',
              icon: Icon(
                isSaved
                    ? Icons.bookmark_rounded
                    : Icons.bookmark_border_rounded,
                color: isSaved ? theme.colorScheme.primary : null,
              ),
              onPressed: () => guidesController.toggleSaved(guide),
            ),
          ],
          body: ListView(
            children: [
              // Hero Overview Card
              AppCard(
                gradient: AppColors.primaryGradient,
                elevated: true,
                borderRadius: AppRadii.heroCard,
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(AppSpacing.xs),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.18),
                            borderRadius: AppRadii.badge,
                          ),
                          child: Icon(
                            guide.icon,
                            color: Colors.white,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Text(
                          '${guide.category.label} • ${guide.readMinutes} min read',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: Colors.white.withValues(alpha: 0.9),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      guide.title,
                      style: theme.textTheme.headlineMedium?.copyWith(
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      guide.summary,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.92),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),

              // Interactive Progress & Next Action Card
              AppCard(
                elevated: true,
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        AppIconBadge(
                          icon: allDone
                              ? Icons.task_alt_rounded
                              : Icons.directions_run_rounded,
                          tone: allDone
                              ? AppIconBadgeTone.success
                              : AppIconBadgeTone.primary,
                          size: 36,
                          iconSize: 20,
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Application Progress',
                                style: theme.textTheme.titleMedium,
                              ),
                              Text(
                                '$completedCount of $totalSteps steps completed',
                                style: theme.textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        Text(
                          '${(progress * 100).round()}%',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppRadii.pill),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 7,
                        backgroundColor: theme.colorScheme.primaryContainer,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    if (nextIndex != null) ...[
                      Container(
                        padding: const EdgeInsets.all(AppSpacing.sm),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primaryContainer
                              .withValues(alpha: 0.55),
                          borderRadius: AppRadii.control,
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.arrow_forward_rounded,
                              size: 18,
                              color: theme.colorScheme.primary,
                            ),
                            const SizedBox(width: AppSpacing.xs),
                            Expanded(
                              child: Text(
                                'Next action: ${guide.steps[nextIndex].title}',
                                style: theme.textTheme.titleSmall,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      AppButton(
                        label: 'Complete Step ${nextIndex + 1}',
                        icon: Icons.check_rounded,
                        isExpanded: true,
                        onPressed: () =>
                            guidesController.completeNextStep(guide),
                      ),
                    ] else ...[
                      Container(
                        padding: const EdgeInsets.all(AppSpacing.sm),
                        decoration: BoxDecoration(
                          color: AppColors.successTintLight,
                          borderRadius: AppRadii.control,
                        ),
                        child: const Row(
                          children: [
                            Icon(
                              Icons.verified_rounded,
                              size: 18,
                              color: AppColors.success,
                            ),
                            SizedBox(width: AppSpacing.xs),
                            Expanded(
                              child: Text(
                                'All steps completed! You are ready to submit.',
                                style: TextStyle(
                                  color: AppColors.success,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      AppButton(
                        label: 'Reset Progress',
                        icon: Icons.refresh_rounded,
                        variant: AppButtonVariant.outlined,
                        isExpanded: true,
                        onPressed: () =>
                            guidesController.resetGuideProgress(guide.id),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),

              // Interactive Step-by-Step Application Instructions
              const SectionHeader(
                title: 'Application Instructions',
                subtitle: 'Tap any step to mark it complete',
              ),
              const SizedBox(height: AppSpacing.xs),
              for (var i = 0; i < guide.steps.length; i++) ...[
                _InteractiveStepCard(
                  stepNumber: i + 1,
                  step: guide.steps[i],
                  isCompleted: guidesController.isStepCompleted(guide.id, i),
                  isCurrentNext: nextIndex == i,
                  onToggle: () => guidesController.toggleStep(guide.id, i),
                ),
                const SizedBox(height: AppSpacing.sm),
              ],
              const SizedBox(height: AppSpacing.sm),

              // Sample Form & Confusing Fields
              if (guide.fieldExamples.isNotEmpty) ...[
                _DetailSectionCard(
                  icon: Icons.help_center_rounded,
                  tone: AppIconBadgeTone.secondary,
                  title: 'Sample Form & Confusing Fields',
                  child: Column(
                    children: [
                      for (var i = 0; i < guide.fieldExamples.length; i++) ...[
                        _FieldExampleCard(example: guide.fieldExamples[i]),
                        if (i < guide.fieldExamples.length - 1)
                          const SizedBox(height: AppSpacing.sm),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
              ],

              // Form Purpose
              _DetailSectionCard(
                icon: Icons.info_outline_rounded,
                tone: AppIconBadgeTone.primary,
                title: 'Form Purpose',
                child: Text(guide.purpose, style: theme.textTheme.bodyMedium),
              ),
              const SizedBox(height: AppSpacing.md),

              // Fees & Deadlines
              _DetailSectionCard(
                icon: Icons.payments_rounded,
                tone: AppIconBadgeTone.success,
                title: 'Fees',
                child: Text(
                  guide.feeSummary,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),

              _DetailSectionCard(
                icon: Icons.event_available_rounded,
                tone: AppIconBadgeTone.warning,
                title: 'Deadlines',
                child: Text(
                  guide.deadlineNote,
                  style: theme.textTheme.bodyMedium,
                ),
              ),
              const SizedBox(height: AppSpacing.md),

              // Eligibility
              _DetailSectionCard(
                icon: Icons.verified_user_rounded,
                tone: AppIconBadgeTone.secondary,
                title: 'Eligibility',
                child: _BulletList(items: guide.eligibility),
              ),
              const SizedBox(height: AppSpacing.md),

              // Required Documents (Interactive Ready / Missing / N/A Checklist)
              _DetailSectionCard(
                icon: Icons.description_rounded,
                tone: AppIconBadgeTone.info,
                title: 'Required Documents',
                trailing: guidesController.hasAnyDocumentMarked(guide.id)
                    ? TextButton(
                        onPressed: () =>
                            guidesController.resetDocumentStatuses(guide.id),
                        style: TextButton.styleFrom(
                          minimumSize: const Size(0, 32),
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.xs,
                          ),
                        ),
                        child: const Text('Reset'),
                      )
                    : null,
                child: _InteractiveDocumentChecklist(
                  guide: guide,
                  controller: guidesController,
                ),
              ),
              const SizedBox(height: AppSpacing.md),

              // Official Links
              _DetailSectionCard(
                icon: Icons.public_rounded,
                tone: AppIconBadgeTone.secondary,
                title: 'Official Links',
                child: Column(
                  children: [
                    for (var i = 0; i < guide.officialLinks.length; i++) ...[
                      _OfficialLinkTile(
                        link: guide.officialLinks[i],
                        onCopy: () =>
                            _copyLink(context, guide.officialLinks[i]),
                      ),
                      if (i < guide.officialLinks.length - 1)
                        const SizedBox(height: AppSpacing.xs),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
            ],
          ),
        );
      },
    );
  }
}

class _InteractiveStepCard extends StatelessWidget {
  const _InteractiveStepCard({
    required this.stepNumber,
    required this.step,
    required this.isCompleted,
    required this.isCurrentNext,
    required this.onToggle,
  });

  final int stepNumber;
  final GuideStep step;
  final bool isCompleted;
  final bool isCurrentNext;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppCard(
      onTap: onToggle,
      elevated: isCurrentNext,
      color: isCurrentNext
          ? theme.colorScheme.primaryContainer.withValues(alpha: 0.35)
          : theme.colorScheme.surface,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 15,
            backgroundColor: isCompleted
                ? AppColors.success
                : (isCurrentNext
                    ? theme.colorScheme.primary
                    : theme.colorScheme.surfaceContainerHighest),
            child: isCompleted
                ? const Icon(Icons.check_rounded, size: 17, color: Colors.white)
                : Text(
                    '$stepNumber',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: isCurrentNext
                          ? Colors.white
                          : theme.colorScheme.onSurface,
                    ),
                  ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        step.title,
                        style: theme.textTheme.titleSmall?.copyWith(
                          decoration:
                              isCompleted ? TextDecoration.lineThrough : null,
                        ),
                      ),
                    ),
                    if (isCurrentNext && !isCompleted)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.xs,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary,
                          borderRadius: BorderRadius.circular(AppRadii.pill),
                        ),
                        child: Text(
                          'Next',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: Colors.white,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xxs),
                Text(step.explanation, style: theme.textTheme.bodyMedium),
                const SizedBox(height: AppSpacing.xs),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.lightbulb_outline_rounded,
                      size: 15,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        step.actionHint,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailSectionCard extends StatelessWidget {
  const _DetailSectionCard({
    required this.icon,
    required this.tone,
    required this.title,
    required this.child,
    this.trailing,
  });

  final IconData icon;
  final AppIconBadgeTone tone;
  final String title;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppIconBadge(
                icon: icon,
                tone: tone,
                size: 34,
                iconSize: 18,
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              ?trailing,
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          child,
        ],
      ),
    );
  }
}

class _BulletList extends StatelessWidget {
  const _BulletList({required this.items});

  final List<String> items;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        for (var i = 0; i < items.length; i++) ...[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Icon(
                  Icons.circle,
                  size: 6,
                  color: theme.colorScheme.primary,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(items[i], style: theme.textTheme.bodyMedium),
              ),
            ],
          ),
          if (i < items.length - 1) const SizedBox(height: AppSpacing.xs),
        ],
      ],
    );
  }
}

class _InteractiveDocumentChecklist extends StatelessWidget {
  const _InteractiveDocumentChecklist({
    required this.guide,
    required this.controller,
  });

  final GuideItem guide;
  final GuidesController controller;

  @override
  Widget build(BuildContext context) {
    final readyCount =
        controller.countDocumentsWithStatus(guide, DocumentStatus.ready);
    final missingCount =
        controller.countDocumentsWithStatus(guide, DocumentStatus.missing);
    final naCount = controller.countDocumentsWithStatus(
      guide,
      DocumentStatus.notApplicable,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: AppSpacing.xs,
          runSpacing: AppSpacing.xs,
          children: [
            _StatusSummaryPill(
              label: '$readyCount Ready',
              color: AppColors.success,
              bgColor: AppColors.successTintLight,
            ),
            _StatusSummaryPill(
              label: '$missingCount Missing',
              color: AppColors.error,
              bgColor: AppColors.errorTintLight,
            ),
            _StatusSummaryPill(
              label: '$naCount N/A',
              color: AppColors.lightTextSecondary,
              bgColor: AppColors.lightSurfaceMuted,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        for (var i = 0; i < guide.requiredDocuments.length; i++) ...[
          _DocumentChecklistItem(
            documentName: guide.requiredDocuments[i],
            status: controller.documentStatus(guide.id, i),
            onSelectStatus: (status) =>
                controller.setDocumentStatus(guide.id, i, status),
          ),
          if (i < guide.requiredDocuments.length - 1) ...[
            const SizedBox(height: AppSpacing.xs),
            const Divider(),
            const SizedBox(height: AppSpacing.xs),
          ],
        ],
      ],
    );
  }
}

class _StatusSummaryPill extends StatelessWidget {
  const _StatusSummaryPill({
    required this.label,
    required this.color,
    required this.bgColor,
  });

  final String label;
  final Color color;
  final Color bgColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xs,
        vertical: AppSpacing.xxs,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(AppRadii.pill),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(color: color),
      ),
    );
  }
}

class _DocumentChecklistItem extends StatelessWidget {
  const _DocumentChecklistItem({
    required this.documentName,
    required this.status,
    required this.onSelectStatus,
  });

  final String documentName;
  final DocumentStatus status;
  final ValueChanged<DocumentStatus> onSelectStatus;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isNa = status == DocumentStatus.notApplicable;

    final (icon, iconColor) = switch (status) {
      DocumentStatus.ready => (Icons.check_circle_rounded, AppColors.success),
      DocumentStatus.missing => (Icons.cancel_rounded, AppColors.error),
      DocumentStatus.notApplicable => (
          Icons.do_not_disturb_on_rounded,
          theme.colorScheme.onSurfaceVariant,
        ),
      DocumentStatus.pending => (
          Icons.radio_button_unchecked_rounded,
          theme.colorScheme.onSurfaceVariant,
        ),
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 18, color: iconColor),
            const SizedBox(width: AppSpacing.xs),
            Expanded(
              child: Text(
                documentName,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: isNa
                      ? theme.colorScheme.onSurfaceVariant
                      : theme.colorScheme.onSurface,
                  decoration: isNa ? TextDecoration.lineThrough : null,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        Wrap(
          spacing: AppSpacing.xs,
          runSpacing: AppSpacing.xs,
          children: [
            _StatusChoicePill(
              label: DocumentStatus.ready.label,
              isSelected: status == DocumentStatus.ready,
              selectedColor: AppColors.success,
              selectedBg: AppColors.successTintLight,
              onTap: () => onSelectStatus(DocumentStatus.ready),
            ),
            _StatusChoicePill(
              label: DocumentStatus.missing.label,
              isSelected: status == DocumentStatus.missing,
              selectedColor: AppColors.error,
              selectedBg: AppColors.errorTintLight,
              onTap: () => onSelectStatus(DocumentStatus.missing),
            ),
            _StatusChoicePill(
              label: DocumentStatus.notApplicable.label,
              isSelected: status == DocumentStatus.notApplicable,
              selectedColor: theme.colorScheme.onSurface,
              selectedBg: theme.colorScheme.surfaceContainerHighest,
              onTap: () => onSelectStatus(DocumentStatus.notApplicable),
            ),
          ],
        ),
      ],
    );
  }
}

class _StatusChoicePill extends StatelessWidget {
  const _StatusChoicePill({
    required this.label,
    required this.isSelected,
    required this.selectedColor,
    required this.selectedBg,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final Color selectedColor;
  final Color selectedBg;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadii.pill),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.xxs + 2,
        ),
        decoration: BoxDecoration(
          color: isSelected ? selectedBg : theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(AppRadii.pill),
          border: Border.all(
            color:
                isSelected ? selectedColor : theme.colorScheme.outlineVariant,
          ),
        ),
        child: Text(
          label,
          style: theme.textTheme.labelMedium?.copyWith(
            color: isSelected
                ? selectedColor
                : theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

class _FieldExampleCard extends StatelessWidget {
  const _FieldExampleCard({required this.example});

  final GuideFieldExample example;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: AppRadii.control,
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            example.fieldLabel,
            style: theme.textTheme.titleSmall?.copyWith(
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(height: AppSpacing.xxs),
          Text(example.plainExplanation, style: theme.textTheme.bodyMedium),
          const SizedBox(height: AppSpacing.xs),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.xs,
            ),
            decoration: BoxDecoration(
              color: isDark ? AppColors.blueTintDark : AppColors.blueTintLight,
              borderRadius: AppRadii.badge,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'EXAMPLE',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.primary,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  example.illustrativeExample,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.info_outline_rounded,
                size: 15,
                color: theme.colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  'Avoid: ${example.avoidMistake}',
                  style: theme.textTheme.bodySmall,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _OfficialLinkTile extends StatelessWidget {
  const _OfficialLinkTile({
    required this.link,
    required this.onCopy,
  });

  final GuideOfficialLink link;
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: onCopy,
      borderRadius: AppRadii.control,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerHighest,
          borderRadius: AppRadii.control,
        ),
        child: Row(
          children: [
            Icon(
              Icons.link_rounded,
              size: 18,
              color: theme.colorScheme.primary,
            ),
            const SizedBox(width: AppSpacing.xs),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(link.label, style: theme.textTheme.titleSmall),
                  Text(
                    link.url,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.xs),
            Icon(
              Icons.copy_rounded,
              size: 16,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}
