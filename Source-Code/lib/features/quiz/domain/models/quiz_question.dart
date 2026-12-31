import 'package:flutter/material.dart';

enum QuizTopic {
  forms('Forms', Icons.edit_note_rounded),
  eligibility('Eligibility', Icons.verified_user_rounded),
  documents('Documents', Icons.description_rounded),
  procedures('Procedures', Icons.format_list_numbered_rounded);

  const QuizTopic(this.label, this.icon);

  final String label;
  final IconData icon;
}

/// Immutable multiple-choice question for Formly's interactive quizzes.
class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.topic,
    required this.prompt,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String id;
  final QuizTopic topic;
  final String prompt;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}
