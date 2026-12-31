import 'package:flutter/material.dart';

import '../domain/models/guide_item.dart';

/// Curated starter guides helping users master Formly workflows.
abstract final class SampleGuides {
  static const List<GuideItem> all = [
    GuideItem(
      id: 'g1',
      title: 'Understanding Form Structure',
      summary:
          'Learn how labels, helper hints, and inline checks work together.',
      steps: [
        'Start with clear, concise field labels placed above every input.',
        'Use helper hints to show expected formats before you start typing.',
        'Review inline validation messages in real time to fix typos early.',
      ],
      category: GuideCategory.gettingStarted,
      readMinutes: 3,
      icon: Icons.edit_note_rounded,
      isFeatured: true,
      isPopular: true,
    ),
    GuideItem(
      id: 'g2',
      title: 'Error-Free Input Validation',
      summary:
          'Compose required, length, and email rules for reliable submissions.',
      steps: [
        'Combine Validators.required and Validators.minLength for key text fields.',
        'Keep error messages specific so users know exactly what to adjust.',
        'Disable duplicate submits while async saves are in progress.',
      ],
      category: GuideCategory.validation,
      readMinutes: 4,
      icon: Icons.fact_check_rounded,
      isFeatured: true,
      isPopular: true,
    ),
    GuideItem(
      id: 'g3',
      title: 'Reusable Form Templates',
      summary:
          'Build consistent multi-screen workflows with shared UI primitives.',
      steps: [
        'Compose AppScaffold, AppCard, and AppTextField for uniform spacing.',
        'Keep domain models immutable and separate from presentation widgets.',
        'Reuse SectionHeader and AppButton across every feature module.',
      ],
      category: GuideCategory.templates,
      readMinutes: 5,
      icon: Icons.view_quilt_rounded,
      isFeatured: true,
    ),
    GuideItem(
      id: 'g4',
      title: 'Local Privacy & Guest Mode',
      summary:
          'How Formly keeps your workspace fast, offline-ready, and private.',
      steps: [
        'Guest sessions keep all activity local to your device.',
        'Switch between Light, Dark, and System themes anytime in Settings.',
        'Connect persistent storage via ItemRepository when ready to sync.',
      ],
      category: GuideCategory.privacy,
      readMinutes: 2,
      icon: Icons.lock_person_rounded,
      isPopular: true,
    ),
  ];
}
