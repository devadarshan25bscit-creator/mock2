import 'package:flutter/material.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/theme.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../../auth/auth.dart';
import '../../../guides/guides.dart';
import '../../../items/items.dart';
import '../../../quiz/quiz.dart';
import '../../../reminders/reminders.dart';
import '../../../rewards/rewards.dart';
import '../../../settings/settings.dart';
import '../controllers/home_controller.dart';
import '../widgets/dashboard_greeting_card.dart';
import '../widgets/dashboard_guide_cards.dart';

/// Top-level application shell with smooth 5-tab bottom navigation
/// (Home, Explore, Saved, Quiz, Profile) that preserves each tab's state.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    required this.homeController,
    required this.itemsController,
    required this.guidesController,
    required this.remindersController,
    required this.quizController,
    required this.rewardsController,
    required this.profileController,
    required this.themeController,
    required this.authController,
    super.key,
  });

  final HomeController homeController;
  final ItemsController itemsController;
  final GuidesController guidesController;
  final RemindersController remindersController;
  final QuizController quizController;
  final RewardsController rewardsController;
  final ProfileController profileController;
  final ThemeController themeController;
  final AuthController authController;

  static const List<String> _titles = [
    AppConstants.appName,
    AppStrings.exploreTitle,
    AppStrings.savedTitle,
    AppStrings.quizTitle,
    AppStrings.profileTitle,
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
                      Flexible(
                        child: Text(
                          _titles[tabIndex],
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  )
                : Text(_titles[tabIndex]),
          ),
          floatingActionButton: tabIndex == 0
              ? FloatingActionButton.extended(
                  onPressed: () =>
                      Navigator.of(context).pushNamed(AppRoutes.assistant),
                  icon: const Icon(Icons.auto_awesome_rounded),
                  label: const Text('Ask Formly'),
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
                icon: Icon(Icons.explore_outlined),
                selectedIcon: Icon(Icons.explore_rounded),
                label: AppStrings.navExplore,
              ),
              NavigationDestination(
                icon: Icon(Icons.bookmark_border_rounded),
                selectedIcon: Icon(Icons.bookmark_rounded),
                label: AppStrings.navSaved,
              ),
              NavigationDestination(
                icon: Icon(Icons.quiz_outlined),
                selectedIcon: Icon(Icons.quiz_rounded),
                label: AppStrings.navQuiz,
              ),
              NavigationDestination(
                icon: Icon(Icons.person_outline_rounded),
                selectedIcon: Icon(Icons.person_rounded),
                label: AppStrings.navProfile,
              ),
            ],
          ),
          body: _SmoothTabStack(
            index: tabIndex,
            children: [
              _DashboardTab(
                authController: authController,
                itemsController: itemsController,
                guidesController: guidesController,
                onExplore: () => homeController.selectTab(1),
                onQuiz: () => homeController.selectTab(3),
                onBrowseItems: () =>
                    Navigator.of(context).pushNamed(AppRoutes.items),
                onOpenReminders: () =>
                    Navigator.of(context).pushNamed(AppRoutes.reminders),
                onOpenAssistant: () =>
                    Navigator.of(context).pushNamed(AppRoutes.assistant),
                onOpenProfile: () => homeController.selectTab(4),
                onCreateItem: () =>
                    Navigator.of(context).pushNamed(AppRoutes.itemForm),
              ),
              ExploreScreen(guidesController: guidesController),
              SavedGuidesScreen(
                guidesController: guidesController,
                onExplore: () => homeController.selectTab(1),
              ),
              QuizScreen(quizController: quizController),
              SettingsScreen(
                profileController: profileController,
                themeController: themeController,
                authController: authController,
                remindersController: remindersController,
                guidesController: guidesController,
                quizController: quizController,
                rewardsController: rewardsController,
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Keeps all tab subtrees mounted to preserve scroll/form/quiz state while
/// smoothly cross-fading between the active and inactive tabs.
class _SmoothTabStack extends StatelessWidget {
  const _SmoothTabStack({
    required this.index,
    required this.children,
  });

  final int index;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        for (var i = 0; i < children.length; i++)
          IgnorePointer(
            ignoring: i != index,
            child: TickerMode(
              enabled: i == index,
              child: AnimatedOpacity(
                opacity: i == index ? 1.0 : 0.0,
                duration: AppConstants.shortAnimation,
                curve: Curves.easeOutCubic,
                child: children[i],
              ),
            ),
          ),
      ],
    );
  }
}

class _DashboardTab extends StatefulWidget {
  const _DashboardTab({
    required this.authController,
    required this.itemsController,
    required this.guidesController,
    required this.onExplore,
    required this.onQuiz,
    required this.onBrowseItems,
    required this.onOpenReminders,
    required this.onOpenAssistant,
    required this.onOpenProfile,
    required this.onCreateItem,
  });

  final AuthController authController;
  final ItemsController itemsController;
  final GuidesController guidesController;
  final VoidCallback onExplore;
  final VoidCallback onQuiz;
  final VoidCallback onBrowseItems;
  final VoidCallback onOpenReminders;
  final VoidCallback onOpenAssistant;
  final VoidCallback onOpenProfile;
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
    Navigator.of(context).pushNamed(AppRoutes.guideDetail, arguments: guide);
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
          key: const PageStorageKey('dashboard_scroll'),
          children: [
            DashboardGreetingCard(
              displayName: displayName,
              activeCount: widget.itemsController.activeCount,
              completedCount: widget.itemsController.completedCount,
            ),
            const SizedBox(height: AppSpacing.md),
            GuideSearchPanel(
              controller: guides,
              textController: _searchController,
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
                  icon: Icons.explore_rounded,
                  label: AppStrings.navExplore,
                  tone: AppIconBadgeTone.info,
                  onTap: widget.onExplore,
                ),
                QuickActionChipCard(
                  icon: Icons.quiz_rounded,
                  label: AppStrings.navQuiz,
                  tone: AppIconBadgeTone.success,
                  onTap: widget.onQuiz,
                ),
                QuickActionChipCard(
                  icon: Icons.notifications_active_rounded,
                  label: 'Reminders',
                  tone: AppIconBadgeTone.warning,
                  onTap: widget.onOpenReminders,
                ),
                QuickActionChipCard(
                  icon: Icons.insights_rounded,
                  label: 'My Progress',
                  tone: AppIconBadgeTone.primary,
                  onTap: widget.onOpenProfile,
                ),
                QuickActionChipCard(
                  icon: Icons.auto_awesome_rounded,
                  label: 'Ask Assistant',
                  tone: AppIconBadgeTone.secondary,
                  onTap: widget.onOpenAssistant,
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
            LayoutBuilder(
              builder: (context, constraints) {
                final columns = constraints.maxWidth >= 560 ? 3 : 2;
                const spacing = AppSpacing.sm;
                final itemWidth =
                    (constraints.maxWidth - spacing * (columns - 1)) / columns;

                return Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  children: [
                    for (final category in GuideCategory.values)
                      SizedBox(
                        width: itemWidth,
                        child: CategoryFilterCard(
                          category: category,
                          count: guides.countForCategory(category),
                          isSelected: guides.selectedCategory == category,
                          onTap: () => guides.toggleCategory(category),
                        ),
                      ),
                  ],
                );
              },
            ),
            const SizedBox(height: AppSpacing.lg),
            if (guides.filteredGuides.isEmpty)
              GuideEmptySearchState(
                controller: guides,
                textController: _searchController,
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
