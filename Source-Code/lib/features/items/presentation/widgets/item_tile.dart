import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../domain/models/sample_item.dart';

/// Displays a single [SampleItem] with completion toggle, edit tap, and delete action.
class ItemTile extends StatelessWidget {
  const ItemTile({
    required this.item,
    required this.onToggle,
    required this.onTap,
    required this.onDelete,
    super.key,
  });

  final SampleItem item;
  final VoidCallback onToggle;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final mutedStyle = theme.textTheme.titleMedium?.copyWith(
      decoration: item.isCompleted ? TextDecoration.lineThrough : null,
      color: item.isCompleted
          ? theme.colorScheme.onSurfaceVariant
          : theme.colorScheme.onSurface,
    );

    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.spacingXs,
        vertical: AppConstants.spacingXs,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Checkbox(
            value: item.isCompleted,
            onChanged: (_) => onToggle(),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: AppConstants.spacingXxs,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.title, style: mutedStyle),
                  if (item.description.isNotEmpty) ...[
                    const SizedBox(height: AppConstants.spacingXxs),
                    Text(
                      item.description,
                      style: theme.textTheme.bodyMedium,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
          ),
          IconButton(
            tooltip: 'Delete item',
            icon: const Icon(Icons.delete_outline),
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }
}
