import 'package:flutter/material.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/theme.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../../auth/auth.dart';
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
    required this.authController,
    super.key,
  });

  final HomeController homeController;
  final ItemsController itemsController;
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
                itemsController: itemsController,
                onBrowseItems: () => homeController.selectTab(1),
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
                        child: const Icon(
                          Icons.auto_awesome_rounded,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Text(
                        'MODULAR STARTER',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: Colors.white.withValues(alpha: 0.9),
                          letterSpacing: 1.0,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    AppStrings.welcomeTitle,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    AppStrings.welcomeSubtitle,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: Colors.white.withValues(alpha: 0.9),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            const SectionHeader(title: AppStrings.quickOverview),
            const SizedBox(height: AppSpacing.xs),
            Row(
              children: [
                Expanded(
                  child: QuickStatCard(
                    icon: Icons.layers_rounded,
                    label: AppStrings.totalItems,
                    value: '${itemsController.totalCount}',
                    tone: AppIconBadgeTone.primary,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: QuickStatCard(
                    icon: Icons.pending_actions_rounded,
                    label: AppStrings.activeItems,
                    value: '${itemsController.activeCount}',
                    tone: AppIconBadgeTone.secondary,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: QuickStatCard(
                    icon: Icons.verified_rounded,
                    label: AppStrings.completedItems,
                    value: '${itemsController.completedCount}',
                    tone: AppIconBadgeTone.success,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            const SectionHeader(title: AppStrings.quickActions),
            const SizedBox(height: AppSpacing.xs),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                AppButton(
                  label: AppStrings.createItem,
                  icon: Icons.add_rounded,
                  onPressed: onCreateItem,
                ),
                AppButton(
                  label: AppStrings.viewItems,
                  icon: Icons.arrow_forward_rounded,
                  variant: AppButtonVariant.outlined,
                  onPressed: onBrowseItems,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            const SectionHeader(title: AppStrings.architectureHighlights),
            const SizedBox(height: AppSpacing.xs),
            const AppCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  ListTile(
                    leading: AppIconBadge(
                      icon: Icons.account_tree_rounded,
                      tone: AppIconBadgeTone.primary,
                    ),
                    title: Text('Feature-first modules'),
                    subtitle: Text('Each feature owns its data, domain, and UI.'),
                  ),
                  Divider(),
                  ListTile(
                    leading: AppIconBadge(
                      icon: Icons.palette_rounded,
                      tone: AppIconBadgeTone.secondary,
                    ),
                    title: Text('Blue, White & Indigo system'),
                    subtitle: Text(
                      'Accessible tokens, rounded cards, and subtle shadows.',
                    ),
                  ),
                  Divider(),
                  ListTile(
                    leading: AppIconBadge(
                      icon: Icons.android_rounded,
                      tone: AppIconBadgeTone.info,
                    ),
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
