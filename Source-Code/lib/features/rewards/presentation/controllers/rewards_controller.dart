import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../shared/widgets/app_icon_badge.dart';
import '../../../guides/guides.dart';
import '../../../quiz/quiz.dart';
import '../../data/rewards_storage.dart';
import '../../domain/models/reward_models.dart';

/// Computes learning streaks, achievement badges, milestones, and
/// completion rewards from guide & quiz progress.
class RewardsController extends ChangeNotifier {
  RewardsController({
    required this._guidesController,
    required this._quizController,
    RewardsStorage? storage,
  }) : _storage = storage ?? InMemoryRewardsStorage() {
    final snapshot = _storage.load();
    _streakDays = snapshot.streakDays;
    _lastActiveDayKey = snapshot.lastActiveDayKey;
    _claimedMilestoneIds = Set<String>.of(snapshot.claimedMilestoneIds);

    _guidesController.addListener(_onProgressChanged);
    _quizController.addListener(_onProgressChanged);
  }

  static const List<LearningMilestone> milestones = [
    LearningMilestone(
      id: 'm_starter',
      title: 'Formly Starter',
      rewardLabel: 'Bronze Ribbon',
      targetXp: 25,
      icon: Icons.workspace_premium_rounded,
    ),
    LearningMilestone(
      id: 'm_navigator',
      title: 'Formly Navigator',
      rewardLabel: 'Silver Crest',
      targetXp: 65,
      icon: Icons.military_tech_rounded,
    ),
    LearningMilestone(
      id: 'm_master',
      title: 'Formly Master',
      rewardLabel: 'Gold Seal',
      targetXp: 120,
      icon: Icons.emoji_events_rounded,
    ),
  ];

  final GuidesController _guidesController;
  final QuizController _quizController;
  final RewardsStorage _storage;

  late int _streakDays;
  String? _lastActiveDayKey;
  late final Set<String> _claimedMilestoneIds;

  int get streakDays => _streakDays;

  @override
  void dispose() {
    _guidesController.removeListener(_onProgressChanged);
    _quizController.removeListener(_onProgressChanged);
    super.dispose();
  }

  void _onProgressChanged() {
    recordActivity();
    notifyListeners();
  }

  List<AchievementBadge> get badges {
    final stepsDone = _guidesController.totalStepsCompleted;
    final completedGuides = _guidesController.completedGuides.length;
    final savedCount = _guidesController.savedGuides.length;
    final quizzesDone = _quizController.quizzesCompleted;
    final quizBest = _quizController.bestPercent;

    var readyDocs = 0;
    for (final guide in _guidesController.allGuides) {
      readyDocs += _guidesController.countDocumentsWithStatus(
        guide,
        DocumentStatus.ready,
      );
    }

    return [
      AchievementBadge(
        id: 'first_step',
        title: 'First Step',
        description: 'Complete your first guide step',
        encouragement: 'Every big form starts with one clear step!',
        icon: Icons.directions_walk_rounded,
        tone: AppIconBadgeTone.primary,
        points: 10,
        isUnlocked: stepsDone >= 1,
      ),
      AchievementBadge(
        id: 'checklist_pro',
        title: 'Checklist Pro',
        description: 'Mark 3 documents as Ready',
        encouragement: 'Staying organized saves hours at submission time.',
        icon: Icons.fact_check_rounded,
        tone: AppIconBadgeTone.info,
        points: 20,
        isUnlocked: readyDocs >= 3,
      ),
      AchievementBadge(
        id: 'guide_finisher',
        title: 'Guide Finisher',
        description: 'Complete all steps in 1 guide',
        encouragement: 'Nice work finishing a full application guide!',
        icon: Icons.task_alt_rounded,
        tone: AppIconBadgeTone.success,
        points: 35,
        isUnlocked: completedGuides >= 1,
      ),
      AchievementBadge(
        id: 'organized_saver',
        title: 'Organized Saver',
        description: 'Bookmark 2 or more guides',
        encouragement: 'Your personal reference library is taking shape.',
        icon: Icons.bookmark_added_rounded,
        tone: AppIconBadgeTone.secondary,
        points: 15,
        isUnlocked: savedCount >= 2,
      ),
      AchievementBadge(
        id: 'quiz_explorer',
        title: 'Quiz Explorer',
        description: 'Finish your first Formly quiz',
        encouragement: 'Testing your knowledge locks in what you learned!',
        icon: Icons.quiz_rounded,
        tone: AppIconBadgeTone.primary,
        points: 25,
        isUnlocked: quizzesDone >= 1,
      ),
      AchievementBadge(
        id: 'formly_master',
        title: 'Formly Master',
        description: 'Score 80% or higher on a quiz',
        encouragement: 'Outstanding accuracy — you know your forms!',
        icon: Icons.emoji_events_rounded,
        tone: AppIconBadgeTone.warning,
        points: 50,
        isUnlocked: quizBest >= 80,
      ),
    ];
  }

  int get unlockedBadgeCount => badges.where((b) => b.isUnlocked).length;

  int get totalXp {
    final badgeXp = badges
        .where((b) => b.isUnlocked)
        .fold<int>(0, (sum, b) => sum + b.points);
    final stepXp = _guidesController.totalStepsCompleted * 5;
    final quizXp = _quizController.quizzesCompleted * 10;
    return badgeXp + stepXp + quizXp;
  }

  bool isMilestoneReached(LearningMilestone milestone) =>
      totalXp >= milestone.targetXp;

  bool isMilestoneClaimed(String milestoneId) =>
      _claimedMilestoneIds.contains(milestoneId);

  LearningMilestone? get nextMilestone {
    for (final m in milestones) {
      if (!isMilestoneReached(m)) return m;
    }
    return null;
  }

  String get encouragingMessage {
    final next = nextMilestone;
    if (next == null) {
      return 'Amazing! You unlocked every Formly milestone — keep your streak going!';
    }
    final remaining = next.targetXp - totalXp;
    return 'You’re doing great! Earn $remaining more XP to unlock ${next.title} (${next.rewardLabel}).';
  }

  void claimMilestone(String milestoneId) {
    final target = milestones.where((m) => m.id == milestoneId).firstOrNull;
    if (target == null || !isMilestoneReached(target)) return;
    if (_claimedMilestoneIds.add(milestoneId)) {
      _persist();
      notifyListeners();
    }
  }

  void recordActivity([DateTime? now]) {
    final date = now ?? DateTime.now();
    final todayKey = _dayKey(date);
    if (_lastActiveDayKey == todayKey) return;

    if (_lastActiveDayKey != null) {
      final yesterdayKey = _dayKey(date.subtract(const Duration(days: 1)));
      if (_lastActiveDayKey == yesterdayKey) {
        _streakDays++;
      } else {
        _streakDays = 1;
      }
    }
    _lastActiveDayKey = todayKey;
    _persist();
  }

  String _dayKey(DateTime dt) =>
      '${dt.year.toString().padLeft(4, '0')}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}';

  void _persist() {
    unawaited(
      _storage.save(
        RewardsSnapshot(
          streakDays: _streakDays,
          lastActiveDayKey: _lastActiveDayKey,
          claimedMilestoneIds: Set<String>.of(_claimedMilestoneIds),
        ),
      ),
    );
  }
}
