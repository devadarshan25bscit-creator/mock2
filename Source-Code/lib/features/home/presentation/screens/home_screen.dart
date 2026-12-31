import 'package:flutter/material.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/theme.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../../auth/auth.dart';
import '../../../guides/guides.dart';
import '../../../items/items.dart';
import '../../../settings/settings.dart';
import '../controllers/home_controller.dart';
import '../widgets/dashboard_greeting_card.dart';
import '../widgets/dashboard_guide_cards.dart';

/// Top-level application shell hosting bottom navigation across primary modules.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    required this.homeController,
    required this.itemsController,
    required this.guidesController,
    required this.themeController,
    required this.authController,
    super.key,
  });

  final HomeController homeController;
  final ItemsController itemsController;
  final GuidesController guidesController;
  final ThemeController themeController;
  final AuthController authController;

  static const List<String> _titles = [
    AppConstants.appName,
    AppStrings.itemsTitle,
    AppStrings.settingsTitle,
  ];

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: homeController,
      builder: (context, _) {
        final tabIndex = homeController.selectedIndex;

        return AppScaffold(
          appBar: AppBar(
            title: tabIndex == 0
                ? Row(
                    children: [
                      const FormlyLogo(size: 30, showShadow: false),
                      const SizedBox(width: AppSpacing.xs),
                      Text(_titles[tabIndex]),
                    ],
                  )
                : Text(_titles[tabIndex]),
          ),
          floatingActionButton: tabIndex == 1
              ? FloatingActionButton(
                  tooltip: AppStrings.createItem,
                  onPressed: () =>
                      Navigator.of(context).pushNamed(AppRoutes.itemForm),
                  child: const Icon(Icons.add_rounded),
                )
              : null,
          bottomNavigationBar: NavigationBar(
            selectedIndex: tabIndex,
            onDestinationSelected: homeController.selectTab,
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home_rounded),
                label: AppStrings.navHome,
              ),
              NavigationDestination(
                icon: Icon(Icons.check_circle_outline_rounded),
                selectedIcon: Icon(Icons.check_circle_rounded),
                label: AppStrings.navItems,
              ),
              NavigationDestination(
                icon: Icon(Icons.tune_outlined),
                selectedIcon: Icon(Icons.tune_rounded),
                label: AppStrings.navSettings,
              ),
            ],
          ),
          body: IndexedStack(
            index: tabIndex,
            children: [
              _DashboardTab(
                authController: authController,
                itemsController: itemsController,
                guidesController: guidesController,
                onBrowseItems: () => homeController.selectTab(1),
                onOpenSettings: () => homeController.selectTab(2),
                onCreateItem: () =>
                    Navigator.of(context).pushNamed(AppRoutes.itemForm),
              ),
              ItemsListScreen(controller: itemsController),
              SettingsScreen(
                themeController: themeController,
                authController: authController,
              ),
            ],
          ),
        );
      },
    );
  }
}

class _DashboardTab extends StatefulWidget {
  const _DashboardTab({
    required this.authController,
    required this.itemsController,
    required this.guidesController,
    required this.onBrowseItems,
    required this.onOpenSettings,
    required this.onCreateItem,
  });

  final AuthController authController;
  final ItemsController itemsController;
  final GuidesController guidesController;
  final VoidCallback onBrowseItems;
  final VoidCallback onOpenSettings;
  final VoidCallback onCreateItem;

  @override
  State<_DashboardTab> createState() => _DashboardTabState();
}

class _DashboardTabState extends State<_DashboardTab> {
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
      listenable: Listenable.merge([
        widget.authController,
        widget.itemsController,
        widget.guidesController,
      ]),
      builder: (context, _) {
        final guides = widget.guidesController;
        final displayName = widget.authController.displayName ?? 'there';
        final featured = guides.featuredGuides;
        final popular = guides.popularGuides;
        final recent = guides.recentlyViewedGuides;

        return ListView(
          children: [
            DashboardGreetingCard(
              displayName: displayName,
              activeCount: widget.itemsController.activeCount,
              completedCount: widget.itemsController.completedCount,
            ),
            const SizedBox(height: AppSpacing.md),
            AppTextField(
              controller: _searchController,
              hint: 'Search guides, topics, or categories...',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: guides.hasActiveFilter
                  ? IconButton(
                      tooltip: AppStrings.clearSearch,
                      icon: const Icon(Icons.close_rounded),
                      onPressed: () {
                        _searchController.clear();
                        guides.clearFilters();
                      },
                    )
                  : null,
              onChanged: guides.setSearchQuery,
            ),
            const SizedBox(height: AppSpacing.lg),
            const SectionHeader(title: AppStrings.quickActions),
            const SizedBox(height: AppSpacing.xs),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                QuickActionChipCard(
                  icon: Icons.add_rounded,
                  label: AppStrings.createItem,
                  tone: AppIconBadgeTone.primary,
                  onTap: widget.onCreateItem,
                ),
                QuickActionChipCard(
                  icon: Icons.checklist_rounded,
                  label: AppStrings.viewItems,
                  tone: AppIconBadgeTone.secondary,
                  onTap: widget.onBrowseItems,
                ),
                QuickActionChipCard(
                  icon: Icons.tune_rounded,
                  label: AppStrings.settingsTitle,
                  tone: AppIconBadgeTone.info,
                  onTap: widget.onOpenSettings,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            SectionHeader(
              title: 'Categories',
              actionLabel:
                  guides.selectedCategory != null ? AppStrings.clearSearch : null,
              onAction: guides.selectedCategory != null
                  ? () {
                      _searchController.clear();
                      guides.clearFilters();
                    }
                  : null,
            ),
            const SizedBox(height: AppSpacing.xs),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  for (final category in GuideCategory.values) ...[
                    CategoryFilterCard(
                      category: category,
                      count: guides.countForCategory(category),
                      isSelected: guides.selectedCategory == category,
                      onTap: () => guides.toggleCategory(category),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                  ],
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            if (guides.filteredGuides.isEmpty)
              EmptyStateView(
                icon: Icons.search_off_rounded,
                title: 'No matching guides',
                subtitle: 'Try a different keyword or clear your filters.',
                tone: AppIconBadgeTone.secondary,
                actionLabel: AppStrings.clearSearch,
                onAction: () {
                  _searchController.clear();
                  guides.clearFilters();
                },
              )
            else ...[
              if (featured.isNotEmpty) ...[
                const SectionHeader(
                  title: 'Featured Guides',
                  subtitle: 'Curated walkthroughs for Formly',
                ),
                const SizedBox(height: AppSpacing.xs),
                SizedBox(
                  height: 176,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: featured.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(width: AppSpacing.sm),
                    itemBuilder: (context, index) {
                      final guide = featured[index];
                      return FeaturedGuideCard(
                        guide: guide,
                        onTap: () => _openGuide(guide),
                      );
                    },
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
              ],
              if (popular.isNotEmpty) ...[
                const SectionHeader(title: 'Popular'),
                const SizedBox(height: AppSpacing.xs),
                for (final guide in popular) ...[
                  GuideListTileCard(
                    guide: guide,
                    trailingBadge: 'Popular',
                    tone: AppIconBadgeTone.secondary,
                    onTap: () => _openGuide(guide),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                ],
                const SizedBox(height: AppSpacing.sm),
              ],
              if (recent.isNotEmpty) ...[
                const SectionHeader(title: 'Recently Viewed Guides'),
                const SizedBox(height: AppSpacing.xs),
                for (final guide in recent) ...[
                  GuideListTileCard(
                    guide: guide,
                    tone: AppIconBadgeTone.info,
                    onTap: () => _openGuide(guide),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                ],
              ],
            ],
          ],
        );
      },
    );
  }
}
