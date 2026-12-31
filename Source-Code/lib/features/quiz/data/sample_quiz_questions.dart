import '../domain/models/quiz_question.dart';

/// Starter quiz questions reinforcing Formly's form-design principles.
abstract final class SampleQuizQuestions {
  static const List<QuizQuestion> all = [
    QuizQuestion(
      id: 'q1',
      prompt: 'Why does Formly place clear labels above input fields?',
      options: [
        'So labels remain visible even while typing',
        'To hide validation messages',
        'To make forms taller',
      ],
      correctIndex: 0,
      explanation:
          'Persistent top labels keep context visible after the hint disappears.',
    ),
    QuizQuestion(
      id: 'q2',
      prompt: 'What is the main benefit of inline validation?',
      options: [
        'It delays feedback until after server errors',
        'It helps users fix typos immediately before submitting',
        'It removes the need for required fields',
      ],
      correctIndex: 1,
      explanation:
          'Real-time inline checks catch formatting or length issues right away.',
    ),
    QuizQuestion(
      id: 'q3',
      prompt: 'How should passwords be handled in accessible forms?',
      options: [
        'Always force plain-text display',
        'Obscure by default with a show/hide visibility toggle',
        'Skip minimum length checks',
      ],
      correctIndex: 1,
      explanation:
          'A visibility toggle protects privacy while letting users verify typos.',
    ),
  ];
}
