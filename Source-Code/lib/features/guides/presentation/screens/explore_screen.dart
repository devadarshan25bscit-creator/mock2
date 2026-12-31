import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../app/router/app_routes.dart';
import '../../../../core/theme/theme.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../domain/models/guide_item.dart';
import '../controllers/guides_controller.dart';
import '../widgets/guide_search_panel.dart';

/// Explore screen featuring Recommended, Popular, and Latest guides,
/// category chips, filter tabs, sorting, and clean card layouts.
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
    Navigator.of(context).pushNamed(AppRoutes.guideDetail, arguments: guide);
  }

  void _resetAll() {
    _searchController.clear();
    widget.guidesController.clearFilters();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListenableBuilder(
      listenable: widget.guidesController,
      builder: (context, _) {
        final controller = widget.guidesController;
        final showSectionedView = !controller.hasActiveFilter;
        final results = controller.exploreGuides;

        return ListView(
          key: const PageStorageKey('explore_guides_list'),
          children: [
            GuideSearchPanel(
              controller: controller,
              textController: _searchController,
              hint: 'Search all forms, categories, or keywords...',
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (final tab in GuideFilterTab.values) ...[
                          ChoiceChip(
                            label: Text(tab.label),
                            selected: controller.filterTab == tab,
                            onSelected: (_) => controller.setFilterTab(tab),
                          ),
                          const SizedBox(width: AppSpacing.xs),
                        ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.xs),
                PopupMenuButton<GuideSortOption>(
                  tooltip: 'Sort guides',
                  initialValue: controller.sortOption,
                  onSelected: controller.setSortOption,
                  itemBuilder: (context) => [
                    for (final option in GuideSortOption.values)
                      PopupMenuItem(
                        value: option,
                        child: Row(
                          children: [
                            if (controller.sortOption == option)
                              Icon(
                                Icons.check_rounded,
                                size: 18,
                                color: theme.colorScheme.primary,
                              )
                            else
                              const SizedBox(width: 18),
                            const SizedBox(width: AppSpacing.xs),
                            Text(option.label),
                          ],
                        ),
                      ),
                  ],
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: AppSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      borderRadius: AppRadii.control,
                      border: Border.all(
                        color: theme.colorScheme.outlineVariant,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.sort_rounded,
                          size: 18,
                          color: theme.colorScheme.primary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          controller.sortOption.label,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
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
            const SizedBox(height: AppSpacing.lg),
            if (showSectionedView) ...[
              const SectionHeader(
                title: 'Recommended',
                subtitle: 'Top picks tailored for everyday forms',
              ),
              const SizedBox(height: AppSpacing.xs),
              SizedBox(
                height: 186,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.recommendedGuides.length,
                  separatorBuilder: (_, _) =>
                      const SizedBox(width: AppSpacing.sm),
                  itemBuilder: (context, index) {
                    final guide = controller.recommendedGuides[index];
                    return _RecommendedGuideCard(
                      guide: guide,
                      isSaved: controller.isSaved(guide.id),
                      onTap: () => _openGuide(guide),
                      onToggleSave: () => controller.toggleSaved(guide),
                    );
                  },
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              const SectionHeader(title: 'Popular'),
              const SizedBox(height: AppSpacing.xs),
              for (final guide in controller.popularGuides) ...[
                _ExploreGuideCard(
                  guide: guide,
                  badgeLabel: 'Popular',
                  isSaved: controller.isSaved(guide.id),
                  onTap: () => _openGuide(guide),
                  onToggleSave: () => controller.toggleSaved(guide),
                ),
                const SizedBox(height: AppSpacing.sm),
              ],
              const SizedBox(height: AppSpacing.sm),
              const SectionHeader(title: 'Latest'),
              const SizedBox(height: AppSpacing.xs),
              for (final guide in controller.latestGuides) ...[
                _ExploreGuideCard(
                  guide: guide,
                  badgeLabel: 'New',
                  isSaved: controller.isSaved(guide.id),
                  onTap: () => _openGuide(guide),
                  onToggleSave: () => controller.toggleSaved(guide),
                ),
                const SizedBox(height: AppSpacing.sm),
              ],
            ] else if (results.isEmpty) ...[
              GuideEmptySearchState(
                controller: controller,
                textController: _searchController,
              ),
            ] else ...[
              SectionHeader(
                title:
                    '${results.length} ${results.length == 1 ? 'guide' : 'guides'}',
                actionLabel: AppStrings.clearSearch,
                onAction: _resetAll,
              ),
              const SizedBox(height: AppSpacing.xs),
              for (final guide in results) ...[
                _ExploreGuideCard(
                  guide: guide,
                  badgeLabel: guide.isLatest
                      ? 'New'
                      : (guide.isPopular ? 'Popular' : null),
                  isSaved: controller.isSaved(guide.id),
                  onTap: () => _openGuide(guide),
                  onToggleSave: () => controller.toggleSaved(guide),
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

class _RecommendedGuideCard extends StatelessWidget {
  const _RecommendedGuideCard({
    required this.guide,
    required this.isSaved,
    required this.onTap,
    required this.onToggleSave,
  });

  final GuideItem guide;
  final bool isSaved;
  final VoidCallback onTap;
  final VoidCallback onToggleSave;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width: 256,
      child: AppCard(
        elevated: true,
        onTap: onTap,
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                AppIconBadge(
                  icon: guide.icon,
                  tone: guide.category.tone,
                  size: 38,
                  iconSize: 20,
                ),
                const Spacer(),
                IconButton(
                  tooltip: isSaved ? 'Remove bookmark' : 'Save guide',
                  visualDensity: VisualDensity.compact,
                  icon: Icon(
                    isSaved
                        ? Icons.bookmark_rounded
                        : Icons.bookmark_border_rounded,
                    color: isSaved
                        ? theme.colorScheme.primary
                        : theme.colorScheme.onSurfaceVariant,
                  ),
                  onPressed: onToggleSave,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              guide.title,
              style: theme.textTheme.titleMedium,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: AppSpacing.xxs),
            Text(
              guide.summary,
              style: theme.textTheme.bodySmall,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const Spacer(),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.xs,
                    vertical: AppSpacing.xxs,
                  ),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(AppRadii.pill),
                  ),
                  child: Text(
                    guide.category.label,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: theme.colorScheme.onPrimaryContainer,
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  '${guide.readMinutes} min',
                  style: theme.textTheme.labelMedium,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ExploreGuideCard extends StatelessWidget {
  const _ExploreGuideCard({
    required this.guide,
    required this.isSaved,
    required this.onTap,
    required this.onToggleSave,
    this.badgeLabel,
  });

  final GuideItem guide;
  final String? badgeLabel;
  final bool isSaved;
  final VoidCallback onTap;
  final VoidCallback onToggleSave;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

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
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        guide.title,
                        style: theme.textTheme.titleSmall,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (badgeLabel != null) ...[
                      const SizedBox(width: AppSpacing.xs),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.xs,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.secondaryContainer,
                          borderRadius: BorderRadius.circular(AppRadii.pill),
                        ),
                        child: Text(
                          badgeLabel!,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: theme.colorScheme.onSecondaryContainer,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  '${guide.category.label} • ${guide.readMinutes} min read',
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: isSaved ? 'Remove bookmark' : 'Save guide',
            icon: Icon(
              isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
              color: isSaved
                  ? theme.colorScheme.primary
                  : theme.colorScheme.onSurfaceVariant,
            ),
            onPressed: onToggleSave,
          ),
        ],
      ),
    );
  }
}
