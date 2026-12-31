import 'package:flutter/material.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../../items/items.dart';
import '../../../settings/settings.dart';
import '../controllers/home_controller.dart';
import '../widgets/quick_stat_card.dart';

/// Top-level application shell hosting bottom navigation across primary modules.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    required this.homeController,
    required this.itemsController,
    required this.themeController,
    super.key,
  });

  final HomeController homeController;
  final ItemsController itemsController;
  final ThemeController themeController;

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
          title: _titles[tabIndex],
          floatingActionButton: tabIndex == 1
              ? FloatingActionButton(
                  tooltip: AppStrings.createItem,
                  onPressed: () =>
                      Navigator.of(context).pushNamed(AppRoutes.itemForm),
                  child: const Icon(Icons.add),
                )
              : null,
          bottomNavigationBar: NavigationBar(
            selectedIndex: tabIndex,
            onDestinationSelected: homeController.selectTab,
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: AppStrings.navHome,
              ),
              NavigationDestination(
                icon: Icon(Icons.checklist_outlined),
                selectedIcon: Icon(Icons.checklist),
                label: AppStrings.navItems,
              ),
              NavigationDestination(
                icon: Icon(Icons.settings_outlined),
                selectedIcon: Icon(Icons.settings),
                label: AppStrings.navSettings,
              ),
            ],
          ),
          body: IndexedStack(
            index: tabIndex,
            children: [
              _DashboardTab(
                itemsController: itemsController,
                onBrowseItems: () => homeController.selectTab(1),
                onCreateItem: () =>
                    Navigator.of(context).pushNamed(AppRoutes.itemForm),
              ),
              ItemsListScreen(controller: itemsController),
              SettingsScreen(themeController: themeController),
            ],
          ),
        );
      },
    );
  }
}

class _DashboardTab extends StatelessWidget {
  const _DashboardTab({
    required this.itemsController,
    required this.onBrowseItems,
    required this.onCreateItem,
  });

  final ItemsController itemsController;
  final VoidCallback onBrowseItems;
  final VoidCallback onCreateItem;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListenableBuilder(
      listenable: itemsController,
      builder: (context, _) {
        return ListView(
          children: [
            AppCard(
              color: theme.colorScheme.primaryContainer.withValues(alpha: 0.45),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.welcomeTitle,
                    style: theme.textTheme.headlineMedium,
                  ),
                  const SizedBox(height: AppConstants.spacingXs),
                  Text(
                    AppStrings.welcomeSubtitle,
                    style: theme.textTheme.bodyLarge,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppConstants.spacingLg),
            const SectionHeader(title: AppStrings.quickOverview),
            const SizedBox(height: AppConstants.spacingXs),
            Row(
              children: [
                Expanded(
                  child: QuickStatCard(
                    icon: Icons.layers_outlined,
                    label: AppStrings.totalItems,
                    value: '${itemsController.totalCount}',
                  ),
                ),
                const SizedBox(width: AppConstants.spacingSm),
                Expanded(
                  child: QuickStatCard(
                    icon: Icons.pending_actions_outlined,
                    label: AppStrings.activeItems,
                    value: '${itemsController.activeCount}',
                    accentColor: AppColors.info,
                  ),
                ),
                const SizedBox(width: AppConstants.spacingSm),
                Expanded(
                  child: QuickStatCard(
                    icon: Icons.check_circle_outline,
                    label: AppStrings.completedItems,
                    value: '${itemsController.completedCount}',
                    accentColor: AppColors.success,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppConstants.spacingLg),
            const SectionHeader(title: AppStrings.quickActions),
            const SizedBox(height: AppConstants.spacingXs),
            Wrap(
              spacing: AppConstants.spacingSm,
              runSpacing: AppConstants.spacingSm,
              children: [
                AppButton(
                  label: AppStrings.createItem,
                  icon: Icons.add,
                  onPressed: onCreateItem,
                ),
                AppButton(
                  label: AppStrings.viewItems,
                  icon: Icons.arrow_forward,
                  variant: AppButtonVariant.outlined,
                  onPressed: onBrowseItems,
                ),
              ],
            ),
            const SizedBox(height: AppConstants.spacingLg),
            const SectionHeader(title: AppStrings.architectureHighlights),
            const SizedBox(height: AppConstants.spacingXs),
            const AppCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.folder_outlined),
                    title: Text('Feature-first modules'),
                    subtitle: Text('Each feature owns its data, domain, and UI.'),
                  ),
                  Divider(),
                  ListTile(
                    leading: Icon(Icons.widgets_outlined),
                    title: Text('Reusable design system'),
                    subtitle: Text('Shared Material 3 widgets and theme tokens.'),
                  ),
                  Divider(),
                  ListTile(
                    leading: Icon(Icons.android_outlined),
                    title: Text('Android ready'),
                    subtitle: Text(
                      'Edge-to-edge UI, SafeArea, and keyboard-safe layouts.',
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
