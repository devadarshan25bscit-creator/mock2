import '../../guides/domain/models/guide_item.dart';

/// Deterministic response grounded strictly in Formly's verified guides.
class AssistantReply {
  const AssistantReply({
    required this.text,
    required this.sourceGuides,
    required this.followUps,
  });

  final String text;
  final List<GuideItem> sourceGuides;
  final List<String> followUps;
}

/// Answers user questions using verified [GuideItem] content, field examples,
/// fees, deadlines, eligibility, required documents, and application steps.
class FormlyAssistantEngine {
  const FormlyAssistantEngine(this._guides);

  final List<GuideItem> _guides;

  static const List<String> starterQuestions = [
    'What documents do I need for a passport?',
    'What is the difference between Gross and Net income?',
    'What are passport fees and deadlines?',
    'What does Nominee / Beneficiary mean?',
    'What is an Apostille stamp?',
    'Who can be an Academic Referee?',
  ];

  static const Set<String> _stopWords = {
    'what',
    'is',
    'the',
    'a',
    'an',
    'for',
    'and',
    'or',
    'to',
    'of',
    'in',
    'on',
    'do',
    'i',
    'need',
    'how',
    'are',
    'can',
    'be',
    'does',
    'mean',
    'between',
    'with',
    'my',
    'about',
    'should',
    'when',
    'who',
    'form',
    'forms',
  };

  AssistantReply answer(String rawQuestion) {
    final query = rawQuestion.trim().toLowerCase();
    if (query.isEmpty) {
      return const AssistantReply(
        text:
            'Ask me anything about form requirements, eligibility, fees, deadlines, or confusing fields.',
        sourceGuides: [],
        followUps: starterQuestions,
      );
    }

    final tokens = query
        .replaceAll(RegExp(r'[^a-z0-9\s]'), ' ')
        .split(RegExp(r'\s+'))
        .where((t) => t.length >= 2 && !_stopWords.contains(t))
        .toList(growable: false);

    final scored = <(GuideItem, int)>[];
    for (final guide in _guides) {
      var score = 0;
      final title = guide.title.toLowerCase();
      final category = guide.category.label.toLowerCase();
      final summary = guide.summary.toLowerCase();
      final purpose = guide.purpose.toLowerCase();

      for (final token in tokens) {
        if (title.contains(token)) score += 6;
        if (category.contains(token)) score += 4;
        if (guide.keywords.any((k) => k.toLowerCase().contains(token))) {
          score += 5;
        }
        if (guide.fieldExamples.any(
          (f) =>
              f.fieldLabel.toLowerCase().contains(token) ||
              f.plainExplanation.toLowerCase().contains(token),
        )) {
          score += 5;
        }
        if (summary.contains(token) || purpose.contains(token)) score += 2;
        if (guide.requiredDocuments.any((d) => d.toLowerCase().contains(token))) {
          score += 3;
        }
      }
      if (score > 0) {
        scored.add((guide, score));
      }
    }

    scored.sort((a, b) => b.$2.compareTo(a.$2));

    if (scored.isEmpty) {
      return AssistantReply(
        text:
            'I couldn’t find a specific verified guide matching "$rawQuestion". '
            'I can help with Government, Education, Employment, Banking, Certificates, '
            'and Personal Document forms — try one of the suggested questions below.',
        sourceGuides: const [],
        followUps: starterQuestions.take(3).toList(growable: false),
      );
    }

    final topGuide = scored.first.$1;
    final sources = scored.take(2).map((e) => e.$1).toList(growable: false);
    final responseText = _composeGroundedAnswer(query, tokens, topGuide);

    final followUps = <String>[
      if (!query.contains('document'))
        'What documents are required for ${topGuide.title}?',
      if (!query.contains('fee') && !query.contains('deadline'))
        'What are the fees and deadlines for ${topGuide.title}?',
      if (topGuide.fieldExamples.isNotEmpty)
        'Explain ${topGuide.fieldExamples.first.fieldLabel}',
    ].take(3).toList(growable: false);

    return AssistantReply(
      text: responseText,
      sourceGuides: sources,
      followUps: followUps,
    );
  }

  String _composeGroundedAnswer(
    String query,
    List<String> tokens,
    GuideItem guide,
  ) {
    // 1. Check if a specific confusing field example matches closely.
    for (final example in guide.fieldExamples) {
      final labelLower = example.fieldLabel.toLowerCase();
      final matchedField = tokens.any((t) => labelLower.contains(t));
      if (matchedField ||
          query.contains('difference') ||
          query.contains('mean') ||
          query.contains('explain')) {
        if (matchedField || guide.fieldExamples.length == 1) {
          return '${example.fieldLabel}:\n'
              '${example.plainExplanation}\n\n'
              'Example: ${example.illustrativeExample}\n'
              'Avoid: ${example.avoidMistake}';
        }
      }
    }

    // 2. Documents intent
    if (query.contains('document') ||
        query.contains('bring') ||
        query.contains('attach') ||
        query.contains('checklist')) {
      final docs = guide.requiredDocuments.map((d) => '• $d').join('\n');
      return 'For ${guide.title}, you will typically need:\n$docs';
    }

    // 3. Fees / Deadlines intent
    if (query.contains('fee') ||
        query.contains('cost') ||
        query.contains('price') ||
        query.contains('deadline') ||
        query.contains('early') ||
        query.contains('when')) {
      return '${guide.title}:\n'
          '• Fees: ${guide.feeSummary}\n'
          '• Deadlines: ${guide.deadlineNote}';
    }

    // 4. Eligibility intent
    if (query.contains('eligib') || query.contains('who') || query.contains('qualify')) {
      final elig = guide.eligibility.map((e) => '• $e').join('\n');
      return 'Eligibility for ${guide.title}:\n$elig';
    }

    // 5. General overview grounded in verified guide
    final firstDocs = guide.requiredDocuments.take(3).join(', ');
    return '${guide.title} (${guide.category.label}):\n'
        '${guide.purpose}\n\n'
        '• Key documents: $firstDocs\n'
        '• Fees: ${guide.feeSummary}\n'
        '• Deadline: ${guide.deadlineNote}';
  }
}
