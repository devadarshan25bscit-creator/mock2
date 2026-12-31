import 'package:flutter/material.dart';

import '../../../../shared/widgets/app_icon_badge.dart';

/// Unlockable achievement badge rewarding learning progress.
class AchievementBadge {
  const AchievementBadge({
    required this.id,
    required this.title,
    required this.description,
    required this.encouragement,
    required this.icon,
    required this.tone,
    required this.points,
    required this.isUnlocked,
  });

  final String id;
  final String title;
  final String description;
  final String encouragement;
  final IconData icon;
  final AppIconBadgeTone tone;
  final int points;
  final bool isUnlocked;
}

/// Milestone tier unlocked as the learner earns XP across guides and quizzes.
class LearningMilestone {
  const LearningMilestone({
    required this.id,
    required this.title,
    required this.rewardLabel,
    required this.targetXp,
    required this.icon,
  });

  final String id;
  final String title;
  final String rewardLabel;
  final int targetXp;
  final IconData icon;
}
