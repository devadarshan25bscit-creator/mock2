import 'package:flutter/material.dart';

import '../../../../core/theme/theme.dart';
import '../../../../shared/widgets/widgets.dart';

/// Compact metric card composed from [AppCard] and [AppIconBadge].
class QuickStatCard extends StatelessWidget {
  const QuickStatCard({
    required this.icon,
    required this.label,
    required this.value,
    this.tone = AppIconBadgeTone.primary,
    super.key,
  });

  final IconData icon;
  final String label;
  final String value;
  final AppIconBadgeTone tone;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppCard(
      padding: AppSpacing.cardCompact,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppIconBadge(
            icon: icon,
            tone: tone,
            size: 36,
            iconSize: 20,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            value,
            style: theme.textTheme.headlineMedium,
          ),
          const SizedBox(height: AppSpacing.xxs),
          Text(
            label,
            style: theme.textTheme.bodySmall,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
