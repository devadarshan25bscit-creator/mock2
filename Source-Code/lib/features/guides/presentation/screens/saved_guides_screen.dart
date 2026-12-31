import 'package:flutter/material.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/theme/theme.dart';
import '../../../../shared/widgets/widgets.dart';
import '../controllers/guides_controller.dart';

/// Saved tab displaying bookmarked Formly guides.
class SavedGuidesScreen extends StatelessWidget {
  const SavedGuidesScreen({
    required this.guidesController,
    required this.onExplore,
    super.key,
  });

  final GuidesController guidesController;
  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: guidesController,
      builder: (context, _) {
        final saved = guidesController.savedGuides;

        if (saved.isEmpty) {
          return EmptyStateView(
            icon: Icons.bookmark_border_rounded,
            title: 'No saved guides yet',
            subtitle:
                'Bookmark guides in Explore to keep your favorites handy.',
            tone: AppIconBadgeTone.secondary,
            actionLabel: 'Browse Explore',
            onAction: onExplore,
          );
        }

        return ListView.separated(
          key: const PageStorageKey('saved_guides_list'),
          itemCount: saved.length,
          separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
          itemBuilder: (context, index) {
            final guide = saved[index];
            return AppCard(
              onTap: () {
                guidesController.markViewed(guide);
                Navigator.of(context).pushNamed(
                  AppRoutes.guideDetail,
                  arguments: guide,
                );
              },
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              child: Row(
                children: [
                  AppIconBadge(
                    icon: guide.icon,
                    tone: AppIconBadgeTone.secondary,
                    size: 42,
                    iconSize: 22,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          guide.title,
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${guide.category.label} • ${guide.readMinutes} min read',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Remove bookmark',
                    icon: Icon(
                      Icons.bookmark_rounded,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    onPressed: () => guidesController.toggleSaved(guide),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
