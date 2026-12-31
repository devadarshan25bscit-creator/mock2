import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/theme.dart';
import '../../../../shared/widgets/widgets.dart';
import '../controllers/guides_controller.dart';

/// Instant search bar paired with recent searches and dynamic suggestions.
class GuideSearchPanel extends StatelessWidget {
  const GuideSearchPanel({
    required this.controller,
    required this.textController,
    this.hint = 'Search forms, categories, or keywords...',
    super.key,
  });

  final GuidesController controller;
  final TextEditingController textController;
  final String hint;

  void _selectTerm(String term) {
    textController.value = TextEditingValue(
      text: term,
      selection: TextSelection.collapsed(offset: term.length),
    );
    controller.applySearch(term);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final recent = controller.recentSearches;
    final suggestions = controller.searchSuggestions;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppTextField(
          controller: textController,
          hint: hint,
          prefixIcon: const Icon(Icons.search_rounded),
          textInputAction: TextInputAction.search,
          onChanged: controller.setSearchQuery,
          onFieldSubmitted: controller.addRecentSearch,
          suffixIcon: controller.hasActiveFilter
              ? IconButton(
                  tooltip: AppStrings.clearSearch,
                  icon: const Icon(Icons.close_rounded),
                  onPressed: () {
                    textController.clear();
                    controller.clearFilters();
                  },
                )
              : null,
        ),
        if (recent.isNotEmpty && controller.searchQuery.trim().isEmpty) ...[
          const SizedBox(height: AppSpacing.xs),
          Row(
            children: [
              Text('Recent', style: theme.textTheme.labelMedium),
              const Spacer(),
              TextButton(
                onPressed: controller.clearRecentSearches,
                style: TextButton.styleFrom(
                  minimumSize: const Size(0, 32),
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
                ),
                child: const Text('Clear all'),
              ),
            ],
          ),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              for (final term in recent)
                InputChip(
                  avatar: const Icon(Icons.history_rounded, size: 16),
                  label: Text(term),
                  onPressed: () => _selectTerm(term),
                  onDeleted: () => controller.removeRecentSearch(term),
                ),
            ],
          ),
        ],
        if (suggestions.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.xs),
          Text(
            controller.searchQuery.trim().isEmpty
                ? 'Suggestions'
                : 'Matching suggestions',
            style: theme.textTheme.labelMedium,
          ),
          const SizedBox(height: AppSpacing.xxs),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              for (final term in suggestions)
                ActionChip(
                  avatar: Icon(
                    Icons.auto_awesome_rounded,
                    size: 16,
                    color: theme.colorScheme.primary,
                  ),
                  label: Text(term),
                  onPressed: () => _selectTerm(term),
                ),
            ],
          ),
        ],
      ],
    );
  }
}

/// Helpful empty state offering filter reset and quick-pick recovery terms.
class GuideEmptySearchState extends StatelessWidget {
  const GuideEmptySearchState({
    required this.controller,
    required this.textController,
    super.key,
  });

  final GuidesController controller;
  final TextEditingController textController;

  @override
  Widget build(BuildContext context) {
    final query = controller.searchQuery.trim();
    final title = query.isEmpty
        ? 'No guides in this category'
        : 'No matches for "$query"';

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        EmptyStateView(
          icon: Icons.search_off_rounded,
          title: title,
          subtitle:
              'Try searching a form name, category (e.g. Banking), or keyword (e.g. KYC, Passport).',
          tone: AppIconBadgeTone.secondary,
          actionLabel: AppStrings.clearSearch,
          onAction: () {
            textController.clear();
            controller.clearFilters();
          },
        ),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: AppSpacing.xs,
          runSpacing: AppSpacing.xs,
          children: [
            for (final term in const ['Passport', 'KYC', 'Scholarship', 'Loan'])
              ActionChip(
                label: Text('Try "$term"'),
                onPressed: () {
                  textController.value = TextEditingValue(
                    text: term,
                    selection: TextSelection.collapsed(offset: term.length),
                  );
                  controller.clearFilters();
                  controller.applySearch(term);
                },
              ),
          ],
        ),
      ],
    );
  }
}
