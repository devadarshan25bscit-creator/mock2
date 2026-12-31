import 'package:flutter/material.dart';

import '../../../../core/theme/theme.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../domain/models/quiz_question.dart';
import '../controllers/quiz_controller.dart';

/// Interactive multiple-choice quiz covering Forms, Eligibility, Documents,
/// and Application Procedures with topic filters and instant explanations.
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
                    selected: quizController.selectedTopic == null,
                    onSelected: (_) => quizController.selectTopic(null),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  for (final topic in QuizTopic.values) ...[
                    ChoiceChip(
                      avatar: Icon(topic.icon, size: 16),
                      label: Text(topic.label),
                      selected: quizController.selectedTopic == topic,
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

    return ListView(
      children: [
        AppCard(
          gradient: AppColors.primaryGradient,
          elevated: true,
          borderRadius: AppRadii.heroCard,
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            children: [
              const Icon(
                Icons.emoji_events_rounded,
                color: Colors.white,
                size: 44,
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Quiz Complete!',
                style: theme.textTheme.headlineMedium?.copyWith(
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'You scored $score out of $total',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: Colors.white.withValues(alpha: 0.92),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        for (final q in controller.questions) ...[
          AppCard(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  q.topic.label,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(q.prompt, style: theme.textTheme.titleSmall),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  q.explanation,
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
        ],
        const SizedBox(height: AppSpacing.sm),
        AppButton(
          label: 'Retake Quiz',
          icon: Icons.refresh_rounded,
          isExpanded: true,
          onPressed: controller.reset,
        ),
      ],
    );
  }
}
