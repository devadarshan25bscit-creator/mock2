import 'package:flutter/material.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/theme/theme.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../../guides/guides.dart';
import '../../../quiz/quiz.dart';

/// Personal learning dashboard displaying completed guides, quiz scores,
/// saved forms, and overall learning progress.
class PersonalDashboardSection extends StatelessWidget {
  const PersonalDashboardSection({
    required this.guidesController,
    required this.quizController,
    super.key,
  });

  final GuidesController guidesController;
  final QuizController quizController;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListenableBuilder(
      listenable: Listenable.merge([guidesController, quizController]),
      builder: (context, _) {
        final completedGuides = guidesController.completedGuides;
        final savedGuides = guidesController.savedGuides;
        final stepsDone = guidesController.totalStepsCompleted;
        final stepsTotal = guidesController.totalStepsAvailable;
        final stepProgress = guidesController.overallStepProgress;
        final quizBest = quizController.bestPercent;
        final quizzesTaken = quizController.quizzesCompleted;
        final lastScore = quizController.lastScore;
        final lastTotal = quizController.lastTotal;

        // Weighted learning progress combining guide steps (60%) & quiz best (40%).
        final learningProgress =
            (stepProgress * 0.6) + ((quizBest / 100.0) * 0.4);
        final learningPercent = (learningProgress * 100).round();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SectionHeader(
              title: 'Personal Dashboard',
              subtitle: 'Your guides, quiz scores, and learning progress',
            ),
            const SizedBox(height: AppSpacing.xs),
            AppCard(
              gradient: AppColors.primaryGradient,
              elevated: true,
              borderRadius: AppRadii.heroCard,
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.insights_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Text(
                        'Learning Progress',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '$learningPercent%',
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadii.pill),
                    child: LinearProgressIndicator(
                      value: learningProgress,
                      minHeight: 7,
                      backgroundColor: Colors.white.withValues(alpha: 0.22),
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    '${completedGuides.length}/${guidesController.allGuides.length} guides completed • $stepsDone/$stepsTotal steps done',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.white.withValues(alpha: 0.9),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                Expanded(
                  child: _MetricTile(
                    icon: Icons.task_alt_rounded,
                    tone: AppIconBadgeTone.success,
                    value: '${completedGuides.length}',
                    label: 'Completed Guides',
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: _MetricTile(
                    icon: Icons.emoji_events_rounded,
                    tone: AppIconBadgeTone.primary,
                    value: quizzesTaken > 0 ? '$quizBest%' : '—',
                    label: lastScore != null && lastTotal != null
                        ? 'Quiz Best ($lastScore/$lastTotal last)'
                        : 'Quiz Best Score',
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                Expanded(
                  child: _MetricTile(
                    icon: Icons.bookmark_rounded,
                    tone: AppIconBadgeTone.secondary,
                    value: '${savedGuides.length}',
                    label: 'Saved Forms',
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: _MetricTile(
                    icon: Icons.quiz_rounded,
                    tone: AppIconBadgeTone.info,
                    value: '$quizzesTaken',
                    label: 'Quizzes Taken',
                  ),
                ),
              ],
            ),
            if (completedGuides.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.md),
              const SectionHeader(title: 'Completed Guides'),
              const SizedBox(height: AppSpacing.xs),
              for (final guide in completedGuides.take(3)) ...[
                AppCard(
                  onTap: () => Navigator.of(context).pushNamed(
                    AppRoutes.guideDetail,
                    arguments: guide,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.sm,
                  ),
                  child: Row(
                    children: [
                      const AppIconBadge(
                        icon: Icons.check_circle_rounded,
                        tone: AppIconBadgeTone.success,
                        size: 36,
                        iconSize: 20,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(
                          guide.title,
                          style: theme.textTheme.titleSmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Icon(
                        Icons.chevron_right_rounded,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
              ],
            ],
            if (savedGuides.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.md),
              const SectionHeader(title: 'Saved Forms'),
              const SizedBox(height: AppSpacing.xs),
              for (final guide in savedGuides.take(3)) ...[
                AppCard(
                  onTap: () => Navigator.of(context).pushNamed(
                    AppRoutes.guideDetail,
                    arguments: guide,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.sm,
                  ),
                  child: Row(
                    children: [
                      AppIconBadge(
                        icon: guide.icon,
                        tone: guide.category.tone,
                        size: 36,
                        iconSize: 20,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Text(
                          guide.title,
                          style: theme.textTheme.titleSmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Icon(
                        Icons.chevron_right_rounded,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
              ],
            ],
          ],
        );
      },
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.icon,
    required this.tone,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final AppIconBadgeTone tone;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: Row(
        children: [
          AppIconBadge(
            icon: icon,
            tone: tone,
            size: 38,
            iconSize: 20,
          ),
          const SizedBox(width: AppSpacing.xs),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(value, style: theme.textTheme.titleLarge),
                Text(
                  label,
                  style: theme.textTheme.bodySmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
