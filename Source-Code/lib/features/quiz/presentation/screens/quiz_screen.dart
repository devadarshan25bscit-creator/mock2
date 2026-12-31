import 'package:flutter/material.dart';

import '../../../../core/theme/theme.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../domain/models/quiz_question.dart';
import '../controllers/quiz_controller.dart';

/// Interactive multiple-choice quiz covering Forms, Eligibility, Documents,
/// and Application Procedures with animated results, explanations, and retries.
class QuizScreen extends StatelessWidget {
  const QuizScreen({
    required this.quizController,
    super.key,
  });

  final QuizController quizController;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: quizController,
      builder: (context, _) {
        if (quizController.isCompleted) {
          return _QuizResultView(controller: quizController);
        }

        final theme = Theme.of(context);
        final question = quizController.currentQuestion;
        final total = quizController.questions.length;
        final current = quizController.currentIndex + 1;
        final selected = quizController.selectedOptionFor(question.id);
        final isChecked = quizController.isCurrentChecked;
        final isLast = current == total;

        return ListView(
          key: const PageStorageKey('quiz_scroll'),
          children: [
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  ChoiceChip(
                    label: const Text('All Topics'),
                    selected: quizController.selectedTopic == null &&
                        !quizController.isRetryingMissed,
                    onSelected: (_) => quizController.selectTopic(null),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  for (final topic in QuizTopic.values) ...[
                    ChoiceChip(
                      avatar: Icon(topic.icon, size: 16),
                      label: Text(topic.label),
                      selected: quizController.selectedTopic == topic &&
                          !quizController.isRetryingMissed,
                      onSelected: (_) => quizController.selectTopic(topic),
                    ),
                    const SizedBox(width: AppSpacing.xs),
                  ],
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            AppCard(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      AppIconBadge(
                        icon: question.topic.icon,
                        tone: AppIconBadgeTone.primary,
                        size: 36,
                        iconSize: 20,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Question $current of $total',
                              style: theme.textTheme.titleSmall,
                            ),
                            Text(
                              question.topic.label,
                              style: theme.textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      Text(
                        '${((current / total) * 100).round()}%',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadii.pill),
                    child: LinearProgressIndicator(
                      value: current / total,
                      minHeight: 6,
                      backgroundColor: theme.colorScheme.primaryContainer,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            AppCard(
              elevated: true,
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    question.prompt,
                    style: theme.textTheme.titleLarge,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  for (var i = 0; i < question.options.length; i++) ...[
                    _OptionCard(
                      label: question.options[i],
                      isSelected: selected == i,
                      isChecked: isChecked,
                      isCorrectOption: i == question.correctIndex,
                      onTap: () => quizController.selectOption(i),
                    ),
                    if (i < question.options.length - 1)
                      const SizedBox(height: AppSpacing.sm),
                  ],
                  if (isChecked) ...[
                    const SizedBox(height: AppSpacing.md),
                    _FeedbackBanner(
                      isCorrect: selected == question.correctIndex,
                      explanation: question.explanation,
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Row(
              children: [
                if (quizController.currentIndex > 0) ...[
                  Expanded(
                    child: AppButton(
                      label: 'Back',
                      variant: AppButtonVariant.outlined,
                      onPressed: quizController.previous,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                ],
                if (!isChecked) ...[
                  Expanded(
                    child: AppButton(
                      label: 'Check Answer',
                      variant: AppButtonVariant.secondary,
                      onPressed: quizController.canAdvance
                          ? quizController.checkCurrentAnswer
                          : null,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                ],
                Expanded(
                  flex: 2,
                  child: AppButton(
                    label: isLast ? 'Finish Quiz' : 'Next Question',
                    icon: isLast
                        ? Icons.check_rounded
                        : Icons.arrow_forward_rounded,
                    onPressed: quizController.canAdvance
                        ? quizController.nextOrFinish
                        : null,
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}

class _OptionCard extends StatelessWidget {
  const _OptionCard({
    required this.label,
    required this.isSelected,
    required this.isChecked,
    required this.isCorrectOption,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final bool isChecked;
  final bool isCorrectOption;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    Color bgColor;
    IconData iconData;
    Color iconColor;

    if (isChecked && isCorrectOption) {
      bgColor = AppColors.successTintLight;
      iconData = Icons.check_circle_rounded;
      iconColor = AppColors.success;
    } else if (isChecked && isSelected && !isCorrectOption) {
      bgColor = AppColors.errorTintLight;
      iconData = Icons.cancel_rounded;
      iconColor = AppColors.error;
    } else if (isSelected) {
      bgColor = theme.colorScheme.primaryContainer;
      iconData = Icons.radio_button_checked_rounded;
      iconColor = theme.colorScheme.primary;
    } else {
      bgColor = theme.colorScheme.surfaceContainerHighest;
      iconData = Icons.radio_button_off_rounded;
      iconColor = theme.colorScheme.onSurfaceVariant;
    }

    return AppCard(
      color: bgColor,
      onTap: isChecked ? null : onTap,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      child: Row(
        children: [
          Icon(iconData, color: iconColor),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: isChecked && (isCorrectOption || isSelected)
                    ? AppColors.lightTextPrimary
                    : theme.colorScheme.onSurface,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FeedbackBanner extends StatelessWidget {
  const _FeedbackBanner({
    required this.isCorrect,
    required this.explanation,
  });

  final bool isCorrect;
  final String explanation;

  @override
  Widget build(BuildContext context) {
    final color = isCorrect ? AppColors.success : AppColors.error;
    final bg =
        isCorrect ? AppColors.successTintLight : AppColors.errorTintLight;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: AppRadii.control,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            isCorrect ? Icons.check_circle_rounded : Icons.info_rounded,
            size: 18,
            color: color,
          ),
          const SizedBox(width: AppSpacing.xs),
          Expanded(
            child: Text(
              explanation,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.lightTextPrimary,
                    fontWeight: FontWeight.w500,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuizResultView extends StatelessWidget {
  const _QuizResultView({required this.controller});

  final QuizController controller;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final total = controller.questions.length;
    final score = controller.score;
    final missedCount = total - score;
    final accuracy = controller.accuracy;
    final percent = (accuracy * 100).round();

    final (headline, tierNote, icon) = switch (accuracy) {
      >= 0.8 => (
          'Formly Master!',
          'You have a strong grasp of forms, eligibility, documents, and procedures.',
          Icons.emoji_events_rounded,
        ),
      >= 0.5 => (
          'Great Progress!',
          'Solid foundation — review any missed explanations below to sharpen up.',
          Icons.military_tech_rounded,
        ),
      _ => (
          'Keep Practicing!',
          'Review the correct answers and explanations below, then retry.',
          Icons.auto_awesome_rounded,
        ),
    };

    final topicSummaries = controller.topicSummaries;

    return ListView(
      children: [
        // Animated Score Hero Card
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: accuracy),
          duration: const Duration(milliseconds: 700),
          curve: Curves.easeOutCubic,
          builder: (context, animatedValue, _) {
            final animatedPercent = (animatedValue * 100).round();

            return AppCard(
              gradient: AppColors.primaryGradient,
              elevated: true,
              borderRadius: AppRadii.heroCard,
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                children: [
                  SizedBox(
                    width: 108,
                    height: 108,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: 108,
                          height: 108,
                          child: CircularProgressIndicator(
                            value: animatedValue,
                            strokeWidth: 8,
                            strokeCap: StrokeCap.round,
                            backgroundColor:
                                Colors.white.withValues(alpha: 0.22),
                            color: Colors.white,
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(icon, color: Colors.white, size: 24),
                            const SizedBox(height: 2),
                            Text(
                              '$animatedPercent%',
                              style: theme.textTheme.titleLarge?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    headline,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Score: $score / $total • $tierNote',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.white.withValues(alpha: 0.92),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Wrap(
                    spacing: AppSpacing.xs,
                    runSpacing: AppSpacing.xs,
                    alignment: WrapAlignment.center,
                    children: [
                      _HeroResultPill(label: '$score Correct'),
                      _HeroResultPill(label: '$missedCount Missed'),
                      _HeroResultPill(label: '$percent% Accuracy'),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
        const SizedBox(height: AppSpacing.lg),

        // Performance Summary by Topic
        const SectionHeader(title: 'Performance Summary'),
        const SizedBox(height: AppSpacing.xs),
        AppCard(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            children: [
              for (var i = 0; i < topicSummaries.length; i++) ...[
                _TopicSummaryRow(summary: topicSummaries[i]),
                if (i < topicSummaries.length - 1)
                  const SizedBox(height: AppSpacing.sm),
              ],
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),

        // Retry Options
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            AppButton(
              label: 'Retry Quiz',
              icon: Icons.refresh_rounded,
              onPressed: controller.reset,
            ),
            if (missedCount > 0)
              AppButton(
                label: 'Retry Missed ($missedCount)',
                icon: Icons.replay_rounded,
                variant: AppButtonVariant.secondary,
                onPressed: controller.retryMissed,
              ),
            if (controller.selectedTopic != null)
              AppButton(
                label: 'Try All Topics',
                variant: AppButtonVariant.outlined,
                onPressed: () => controller.selectTopic(null),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),

        // Detailed Answer & Explanation Review
        const SectionHeader(
          title: 'Answer Review & Explanations',
          subtitle: 'Compare your answers with the correct choices',
        ),
        const SizedBox(height: AppSpacing.xs),
        for (final q in controller.questions) ...[
          _QuestionReviewCard(
            question: q,
            selectedIndex: controller.selectedOptionFor(q.id),
          ),
          const SizedBox(height: AppSpacing.sm),
        ],
        const SizedBox(height: AppSpacing.lg),
      ],
    );
  }
}

class _HeroResultPill extends StatelessWidget {
  const _HeroResultPill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xxs + 2,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(AppRadii.pill),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: Colors.white,
            ),
      ),
    );
  }
}

class _TopicSummaryRow extends StatelessWidget {
  const _TopicSummaryRow({required this.summary});

  final QuizTopicSummary summary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(summary.topic.icon, size: 17, color: theme.colorScheme.primary),
            const SizedBox(width: AppSpacing.xs),
            Text(summary.topic.label, style: theme.textTheme.titleSmall),
            const Spacer(),
            Text(
              '${summary.correct}/${summary.total}',
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(AppRadii.pill),
          child: LinearProgressIndicator(
            value: summary.accuracy,
            minHeight: 6,
            backgroundColor: theme.colorScheme.primaryContainer,
          ),
        ),
      ],
    );
  }
}

class _QuestionReviewCard extends StatelessWidget {
  const _QuestionReviewCard({
    required this.question,
    required this.selectedIndex,
  });

  final QuizQuestion question;
  final int? selectedIndex;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isCorrect = selectedIndex == question.correctIndex;
    final selectedText = selectedIndex != null
        ? question.options[selectedIndex!]
        : 'Not answered';
    final correctText = question.options[question.correctIndex];

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                question.topic.label,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.xs,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: isCorrect
                      ? AppColors.successTintLight
                      : AppColors.errorTintLight,
                  borderRadius: BorderRadius.circular(AppRadii.pill),
                ),
                child: Text(
                  isCorrect ? 'Correct' : 'Missed',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: isCorrect ? AppColors.success : AppColors.error,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(question.prompt, style: theme.textTheme.titleSmall),
          if (!isCorrect) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              'Your answer: $selectedText',
              style: theme.textTheme.bodySmall?.copyWith(
                color: AppColors.error,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.check_circle_rounded,
                size: 16,
                color: AppColors.success,
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  'Correct answer: $correctText',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.success,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(question.explanation, style: theme.textTheme.bodySmall),
        ],
      ),
    );
  }
}
