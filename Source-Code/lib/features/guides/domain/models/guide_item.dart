import 'package:flutter/material.dart';

import '../../../../shared/widgets/app_icon_badge.dart';

enum GuideCategory {
  government(
    'Government',
    Icons.account_balance_rounded,
    AppIconBadgeTone.primary,
  ),
  education(
    'Education',
    Icons.school_rounded,
    AppIconBadgeTone.secondary,
  ),
  employment(
    'Employment',
    Icons.work_rounded,
    AppIconBadgeTone.info,
  ),
  banking(
    'Banking',
    Icons.account_balance_wallet_rounded,
    AppIconBadgeTone.success,
  ),
  certificates(
    'Certificates',
    Icons.workspace_premium_rounded,
    AppIconBadgeTone.warning,
  ),
  personalDocuments(
    'Personal Documents',
    Icons.folder_shared_rounded,
    AppIconBadgeTone.primary,
  );

  const GuideCategory(this.label, this.icon, this.tone);

  final String label;
  final IconData icon;
  final AppIconBadgeTone tone;
}

/// Immutable form guide article displayed on the Formly dashboard and Explore.
class GuideItem {
  const GuideItem({
    required this.id,
    required this.title,
    required this.summary,
    required this.steps,
    required this.category,
    required this.readMinutes,
    required this.icon,
    this.keywords = const [],
    this.isFeatured = false,
    this.isPopular = false,
    this.isLatest = false,
    this.isRecommended = false,
    this.popularityScore = 80,
    this.publishedOrder = 1,
  });

  final String id;
  final String title;
  final String summary;
  final List<String> steps;
  final GuideCategory category;
  final int readMinutes;
  final IconData icon;
  final List<String> keywords;
  final bool isFeatured;
  final bool isPopular;
  final bool isLatest;
  final bool isRecommended;
  final int popularityScore;
  final int publishedOrder;
}
