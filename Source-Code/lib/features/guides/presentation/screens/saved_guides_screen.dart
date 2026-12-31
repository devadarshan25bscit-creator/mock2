import 'package:flutter/material.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/theme/theme.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../domain/models/guide_item.dart';
import '../controllers/guides_controller.dart';

/// Saved tab displaying bookmarked guides, active checklists, and recently viewed content.
class SavedGuidesScreen extends StatelessWidget {
  const SavedGuidesScreen({
    required this.guidesController,
    required this.onExplore,
    super.key,
  });

  final GuidesController guidesController;
  final VoidCallback onExplore;

  void _openGuide(BuildContext context, GuideItem guide) {
    guidesController.markViewed(guide);
    Navigator.of(context).pushNamed(AppRoutes.guideDetail, arguments: guide);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: guidesController,
      builder: (context, _) {
        final saved = guidesController.savedGuides;
        final checklists = guidesController.guidesWithSavedChecklists;
        final recent = guidesController.recentlyViewedGuides;

        if (saved.isEmpty && checklists.isEmpty && recent.isEmpty) {
          return EmptyStateView(
            icon: Icons.bookmark_border_rounded,
            title: 'No saved content yet',
            subtitle:
                'Bookmark guides or mark checklist items in Explore to keep them here.',
            tone: AppIconBadgeTone.secondary,
            actionLabel: 'Browse Explore',
            onAction: onExplore,
          );
        }

        return ListView(
          key: const PageStorageKey('saved_guides_list'),
          children: [
            SectionHeader(
              title: 'Bookmarked Guides',
              subtitle: '${saved.length} saved locally',
            ),
            const SizedBox(height: AppSpacing.xs),
            if (saved.isEmpty)
              AppCard(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Row(
                  children: [
                    const AppIconBadge(
                      icon: Icons.bookmark_border_rounded,
                      tone: AppIconBadgeTone.secondary,
                      size: 38,
                      iconSize: 20,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        'Tap the bookmark icon on any guide to save it here.',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              )
            else
              for (final guide in saved) ...[
                _SavedGuideTile(
                  guide: guide,
                  controller: guidesController,
                  showBookmarkToggle: true,
                  onTap: () => _openGuide(context, guide),
                ),
                const SizedBox(height: AppSpacing.sm),
              ],
            if (checklists.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.md),
              const SectionHeader(
                title: 'Saved Checklists',
                subtitle: 'Guides with active step or document progress',
              ),
              const SizedBox(height: AppSpacing.xs),
              for (final guide in checklists) ...[
                _SavedGuideTile(
                  guide: guide,
                  controller: guidesController,
                  showBookmarkToggle: false,
                  onTap: () => _openGuide(context, guide),
                ),
                const SizedBox(height: AppSpacing.sm),
              ],
            ],
            if (recent.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.md),
              const SectionHeader(
                title: 'Recently Viewed',
                subtitle: 'Jump back into guides you opened recently',
              ),
              const SizedBox(height: AppSpacing.xs),
              for (final guide in recent) ...[
                _SavedGuideTile(
                  guide: guide,
                  controller: guidesController,
                  showBookmarkToggle: false,
                  onTap: () => _openGuide(context, guide),
                ),
                const SizedBox(height: AppSpacing.sm),
              ],
            ],
          ],
        );
      },
    );
  }
}

class _SavedGuideTile extends StatelessWidget {
  const _SavedGuideTile({
    required this.guide,
    required this.controller,
    required this.showBookmarkToggle,
    required this.onTap,
  });

  final GuideItem guide;
  final GuidesController controller;
  final bool showBookmarkToggle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final completedSteps = controller.completedStepCount(guide.id);
    final readyDocs =
        controller.countDocumentsWithStatus(guide, DocumentStatus.ready);
    final totalDocs = guide.requiredDocuments.length;

    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      child: Row(
        children: [
          AppIconBadge(
            icon: guide.icon,
            tone: guide.category.tone,
            size: 42,
            iconSize: 22,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(guide.title, style: theme.textTheme.titleSmall),
                const SizedBox(height: 2),
                Text(
                  '$completedSteps/${guide.steps.length} steps • $readyDocs/$totalDocs docs ready',
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
          if (showBookmarkToggle)
            IconButton(
              tooltip: 'Remove bookmark',
              icon: Icon(
                Icons.bookmark_rounded,
                color: theme.colorScheme.primary,
              ),
              onPressed: () => controller.toggleSaved(guide),
            )
          else
            Icon(
              Icons.chevron_right_rounded,
              color: theme.colorScheme.onSurfaceVariant,
            ),
        ],
      ),
    );
  }
}
