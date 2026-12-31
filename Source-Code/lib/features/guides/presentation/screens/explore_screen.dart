import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/theme.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../domain/models/guide_item.dart';
import '../controllers/guides_controller.dart';
import '../widgets/guide_detail_sheet.dart';

/// Explore tab for discovering, filtering, and bookmarking Formly guides.
class ExploreScreen extends StatefulWidget {
  const ExploreScreen({
    required this.guidesController,
    super.key,
  });

  final GuidesController guidesController;

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openGuide(GuideItem guide) {
    widget.guidesController.markViewed(guide);
    GuideDetailSheet.show(context, guide);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.guidesController,
      builder: (context, _) {
        final controller = widget.guidesController;
        final visible = controller.filteredGuides;

        return Column(
          children: [
            AppTextField(
              controller: _searchController,
              hint: 'Search all guides...',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: controller.hasActiveFilter
                  ? IconButton(
                      tooltip: AppStrings.clearSearch,
                      icon: const Icon(Icons.close_rounded),
                      onPressed: () {
                        _searchController.clear();
                        controller.clearFilters();
                      },
                    )
                  : null,
              onChanged: controller.setSearchQuery,
            ),
            const SizedBox(height: AppSpacing.sm),
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  for (final category in GuideCategory.values) ...[
                    FilterChip(
                      selected: controller.selectedCategory == category,
                      avatar: Icon(category.icon, size: 16),
                      label: Text(category.label),
                      onSelected: (_) => controller.toggleCategory(category),
                    ),
                    const SizedBox(width: AppSpacing.xs),
                  ],
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Expanded(
              child: visible.isEmpty
                  ? EmptyStateView(
                      icon: Icons.explore_off_rounded,
                      title: 'No guides found',
                      subtitle: 'Try clearing your search or category filter.',
                      actionLabel: AppStrings.clearSearch,
                      onAction: () {
                        _searchController.clear();
                        controller.clearFilters();
                      },
                    )
                  : ListView.separated(
                      key: const PageStorageKey('explore_guides_list'),
                      itemCount: visible.length,
                      separatorBuilder: (_, _) =>
                          const SizedBox(height: AppSpacing.sm),
                      itemBuilder: (context, index) {
                        final guide = visible[index];
                        final saved = controller.isSaved(guide.id);

                        return AppCard(
                          onTap: () => _openGuide(guide),
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.md,
                            vertical: AppSpacing.sm,
                          ),
                          child: Row(
                            children: [
                              AppIconBadge(
                                icon: guide.icon,
                                tone: AppIconBadgeTone.primary,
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
                                      style:
                                          Theme.of(context).textTheme.titleSmall,
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      guide.summary,
                                      style:
                                          Theme.of(context).textTheme.bodySmall,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                tooltip: saved ? 'Remove bookmark' : 'Save guide',
                                icon: Icon(
                                  saved
                                      ? Icons.bookmark_rounded
                                      : Icons.bookmark_border_rounded,
                                  color: saved
                                      ? Theme.of(context).colorScheme.primary
                                      : Theme.of(context)
                                          .colorScheme
                                          .onSurfaceVariant,
                                ),
                                onPressed: () => controller.toggleSaved(guide),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }
}
