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

/// Reference link to an official portal or form resource.
class GuideOfficialLink {
  const GuideOfficialLink({
    required this.label,
    required this.url,
  });

  final String label;
  final String url;
}

/// User-tracked readiness status for a required application document.
enum DocumentStatus {
  pending('Pending'),
  ready('Ready'),
  missing('Missing'),
  notApplicable('N/A');

  const DocumentStatus(this.label);

  final String label;
}

/// A single actionable step in an interactive application guide.
class GuideStep {
  const GuideStep({
    required this.title,
    required this.explanation,
    required this.actionHint,
  });

  final String title;
  final String explanation;
  final String actionHint;
}

/// Plain-language explanation and illustrative example for a confusing field.
class GuideFieldExample {
  const GuideFieldExample({
    required this.fieldLabel,
    required this.plainExplanation,
    required this.illustrativeExample,
    required this.avoidMistake,
  });

  final String fieldLabel;
  final String plainExplanation;
  final String illustrativeExample;
  final String avoidMistake;
}

/// Immutable form guide article displayed on the Formly dashboard, Explore, and Detail page.
class GuideItem {
  const GuideItem({
    required this.id,
    required this.title,
    required this.summary,
    required this.purpose,
    required this.eligibility,
    required this.requiredDocuments,
    required this.feeSummary,
    required this.deadlineNote,
    required this.officialLinks,
    required this.steps,
    required this.category,
    required this.readMinutes,
    required this.icon,
    this.fieldExamples = const [],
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
  final String purpose;
  final List<String> eligibility;
  final List<String> requiredDocuments;
  final String feeSummary;
  final String deadlineNote;
  final List<GuideOfficialLink> officialLinks;
  final List<GuideStep> steps;
  final List<GuideFieldExample> fieldExamples;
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
