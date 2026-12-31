import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/theme.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../domain/models/guide_item.dart';
import '../controllers/guides_controller.dart';

/// Full-page guide view covering Form Purpose, Eligibility, Required Documents,
/// Fees, Deadlines, Application Instructions, and Official Links.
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

              // Required Documents
              _DetailSectionCard(
                icon: Icons.description_rounded,
                tone: AppIconBadgeTone.info,
                title: 'Required Documents',
                child: _ChecklistRows(items: guide.requiredDocuments),
              ),
              const SizedBox(height: AppSpacing.md),

              // Application Instructions
              _DetailSectionCard(
                icon: Icons.format_list_numbered_rounded,
                tone: AppIconBadgeTone.primary,
                title: 'Application Instructions',
                child: Column(
                  children: [
                    for (var i = 0; i < guide.steps.length; i++) ...[
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 12,
                            backgroundColor: theme.colorScheme.primaryContainer,
                            child: Text(
                              '${i + 1}',
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: theme.colorScheme.onPrimaryContainer,
                              ),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Text(
                              guide.steps[i],
                              style: theme.textTheme.bodyMedium,
                            ),
                          ),
                        ],
                      ),
                      if (i < guide.steps.length - 1)
                        const SizedBox(height: AppSpacing.sm),
                    ],
                  ],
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

class _DetailSectionCard extends StatelessWidget {
  const _DetailSectionCard({
    required this.icon,
    required this.tone,
    required this.title,
    required this.child,
  });

  final IconData icon;
  final AppIconBadgeTone tone;
  final String title;
  final Widget child;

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
              Text(title, style: Theme.of(context).textTheme.titleMedium),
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

class _ChecklistRows extends StatelessWidget {
  const _ChecklistRows({required this.items});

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
              Icon(
                Icons.check_circle_outline_rounded,
                size: 18,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(width: AppSpacing.xs),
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
