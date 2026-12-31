import 'package:flutter/material.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/theme.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../domain/models/sample_item.dart';
import '../controllers/items_controller.dart';
import '../widgets/item_tile.dart';

/// Displays searchable items with empty, loading, and error states.
class ItemsListScreen extends StatefulWidget {
  const ItemsListScreen({
    required this.controller,
    super.key,
  });

  final ItemsController controller;

  @override
  State<ItemsListScreen> createState() => _ItemsListScreenState();
}

class _ItemsListScreenState extends State<ItemsListScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openCreateForm() {
    Navigator.of(context).pushNamed(AppRoutes.itemForm);
  }

  void _openEditForm(SampleItem item) {
    Navigator.of(context).pushNamed(AppRoutes.itemForm, arguments: item);
  }

  Future<void> _deleteItem(SampleItem item) async {
    final deleted = await widget.controller.deleteItem(item.id);
    if (!mounted) return;
    if (deleted) {
      context.showSnackBar(AppStrings.itemDeleted);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final controller = widget.controller;

        return Column(
          children: [
            AppTextField(
              controller: _searchController,
              hint: AppStrings.searchHint,
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: controller.searchQuery.isEmpty
                  ? null
                  : IconButton(
                      tooltip: AppStrings.clearSearch,
                      icon: const Icon(Icons.close_rounded),
                      onPressed: () {
                        _searchController.clear();
                        controller.setSearchQuery('');
                      },
                    ),
              onChanged: controller.setSearchQuery,
            ),
            const SizedBox(height: AppSpacing.md),
            Expanded(child: _buildBody(controller)),
          ],
        );
      },
    );
  }

  Widget _buildBody(ItemsController controller) {
    if (controller.isLoading) {
      return const LoadingIndicator();
    }

    if (controller.errorMessage != null && controller.items.isEmpty) {
      return EmptyStateView(
        icon: Icons.error_outline_rounded,
        title: AppStrings.genericError,
        subtitle: controller.errorMessage!,
        actionLabel: AppStrings.retry,
        onAction: controller.loadItems,
      );
    }

    if (controller.items.isEmpty) {
      return EmptyStateView(
        icon: Icons.inbox_rounded,
        title: AppStrings.noItemsTitle,
        subtitle: AppStrings.noItemsSubtitle,
        actionLabel: AppStrings.createItem,
        onAction: _openCreateForm,
      );
    }

    final visibleItems = controller.filteredItems;
    if (visibleItems.isEmpty) {
      return EmptyStateView(
        icon: Icons.search_off_rounded,
        title: AppStrings.noSearchResultsTitle,
        subtitle: AppStrings.noSearchResultsSubtitle,
        tone: AppIconBadgeTone.secondary,
        actionLabel: AppStrings.clearSearch,
        onAction: () {
          _searchController.clear();
          controller.setSearchQuery('');
        },
      );
    }

    return ListView.separated(
      itemCount: visibleItems.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
      itemBuilder: (context, index) {
        final item = visibleItems[index];
        return ItemTile(
          item: item,
          onToggle: () => controller.toggleCompleted(item),
          onTap: () => _openEditForm(item),
          onDelete: () => _deleteItem(item),
        );
      },
    );
  }
}
