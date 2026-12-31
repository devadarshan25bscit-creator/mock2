import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../shared/widgets/widgets.dart';

/// Compact KPI / metric tile composed from [AppCard].
class QuickStatCard extends StatelessWidget {
  const QuickStatCard({
    required this.icon,
    required this.label,
    required this.value,
    this.accentColor,
    super.key,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color? accentColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = accentColor ?? theme.colorScheme.primary;

    return AppCard(
      padding: const EdgeInsets.all(AppConstants.spacingSm + 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: AppConstants.spacingXs),
          Text(
            value,
            style: theme.textTheme.headlineMedium,
          ),
          const SizedBox(height: AppConstants.spacingXxs),
          Text(
            label,
            style: theme.textTheme.bodyMedium,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
