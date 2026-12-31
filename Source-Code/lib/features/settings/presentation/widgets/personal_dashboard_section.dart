import 'package:flutter/material.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/theme.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../../guides/guides.dart';
import '../../../quiz/quiz.dart';
import '../../../rewards/rewards.dart';

/// Personal learning dashboard displaying learning streak, XP, achievement badges,
/// milestones & rewards, completed guides, quiz scores, and saved forms.
class PersonalDashboardSection extends StatelessWidget {
  const PersonalDashboardSection({
    required this.guidesController,
    required this.quizController,
    required this.rewardsController,
    super.key,
  });

  final GuidesController guidesController;
  final QuizController quizController;
  final RewardsController rewardsController;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListenableBuilder(
      listenable: Listenable.merge([
        guidesController,
        quizController,
        rewardsController,
      ]),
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

        final learningProgress =
            (stepProgress * 0.6) + ((quizBest / 100.0) * 0.4);
        final learningPercent = (learningProgress * 100).round();

        final streak = rewardsController.streakDays;
        final totalXp = rewardsController.totalXp;
        final badges = rewardsController.badges;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SectionHeader(
              title: 'Personal Dashboard',
              subtitle: 'Your streaks, badges, quiz scores, and learning progress',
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
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.sm,
                          vertical: AppSpacing.xxs + 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(AppRadii.pill),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.local_fire_department_rounded,
                              color: Colors.white,
                              size: 16,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '$streak-Day Streak',
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.sm,
                          vertical: AppSpacing.xxs + 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(AppRadii.pill),
                        ),
                        child: Text(
                          '$totalXp XP',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: Colors.white,
                          ),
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
                  Text(
                    'Learning Progress',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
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
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    rewardsController.encouragingMessage,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.white.withValues(alpha: 0.95),
                      fontWeight: FontWeight.w600,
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
            const SizedBox(height: AppSpacing.lg),
            SectionHeader(
              title: 'Achievement Badges',
              subtitle:
                  '${rewardsController.unlockedBadgeCount}/${badges.length} unlocked',
            ),
            const SizedBox(height: AppSpacing.xs),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              children: [
                for (final badge in badges)
                  _AchievementBadgeCard(badge: badge),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            const SectionHeader(
              title: 'Milestones & Rewards',
              subtitle: 'Claim rewards as you earn XP',
            ),
            const SizedBox(height: AppSpacing.xs),
            for (final milestone in RewardsController.milestones) ...[
              _MilestoneRewardCard(
                milestone: milestone,
                totalXp: totalXp,
                isReached: rewardsController.isMilestoneReached(milestone),
                isClaimed: rewardsController.isMilestoneClaimed(milestone.id),
                onClaim: () {
                  rewardsController.claimMilestone(milestone.id);
                  context.showSnackBar(
                    'Claimed ${milestone.rewardLabel}! Keep up the great work!',
                  );
                },
              ),
              const SizedBox(height: AppSpacing.sm),
            ],
            if (completedGuides.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.sm),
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
              const SizedBox(height: AppSpacing.sm),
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

class _AchievementBadgeCard extends StatelessWidget {
  const _AchievementBadgeCard({required this.badge});

  final AchievementBadge badge;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final unlocked = badge.isUnlocked;

    return SizedBox(
      width: 170,
      child: AppCard(
        color: unlocked
            ? theme.colorScheme.surface
            : theme.colorScheme.surfaceContainerHighest,
        padding: const EdgeInsets.all(AppSpacing.sm),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Opacity(
                  opacity: unlocked ? 1.0 : 0.45,
                  child: AppIconBadge(
                    icon: badge.icon,
                    tone: badge.tone,
                    size: 34,
                    iconSize: 18,
                  ),
                ),
                const Spacer(),
                Text(
                  unlocked ? '+${badge.points} XP' : 'Locked',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: unlocked
                        ? AppColors.success
                        : theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              badge.title,
              style: theme.textTheme.titleSmall,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Text(
              unlocked ? badge.encouragement : badge.description,
              style: theme.textTheme.bodySmall,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class _MilestoneRewardCard extends StatelessWidget {
  const _MilestoneRewardCard({
    required this.milestone,
    required this.totalXp,
    required this.isReached,
    required this.isClaimed,
    required this.onClaim,
  });

  final LearningMilestone milestone;
  final int totalXp;
  final bool isReached;
  final bool isClaimed;
  final VoidCallback onClaim;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ratio = (totalXp / milestone.targetXp).clamp(0.0, 1.0);

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppIconBadge(
                icon: milestone.icon,
                tone: isReached
                    ? AppIconBadgeTone.success
                    : AppIconBadgeTone.secondary,
                size: 38,
                iconSize: 20,
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(milestone.title, style: theme.textTheme.titleSmall),
                    Text(
                      'Reward: ${milestone.rewardLabel} • ${milestone.targetXp} XP',
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              if (isClaimed)
                const Chip(
                  avatar: Icon(
                    Icons.check_circle_rounded,
                    size: 16,
                    color: AppColors.success,
                  ),
                  label: Text('Claimed'),
                )
              else if (isReached)
                FilledButton.tonalIcon(
                  onPressed: onClaim,
                  icon: const Icon(Icons.card_giftcard_rounded, size: 16),
                  label: const Text('Claim'),
                )
              else
                Text(
                  '${(ratio * 100).round()}%',
                  style: theme.textTheme.labelMedium,
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadii.pill),
            child: LinearProgressIndicator(
              value: ratio,
              minHeight: 5,
              backgroundColor: theme.colorScheme.primaryContainer,
            ),
          ),
        ],
      ),
    );
  }
}
