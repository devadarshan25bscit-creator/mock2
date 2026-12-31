import '../domain/models/quiz_question.dart';

/// Multiple-choice quiz bank covering Forms, Eligibility, Documents,
/// and Application Procedures.
abstract final class SampleQuizQuestions {
  static const List<QuizQuestion> all = [
    // Forms
    QuizQuestion(
      id: 'q1',
      topic: QuizTopic.forms,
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
      topic: QuizTopic.forms,
      prompt: 'On a passport form, what does "Surname" refer to?',
      options: [
        'Your middle name only',
        'Your family or last name',
        'Your preferred nickname',
      ],
      correctIndex: 1,
      explanation:
          'Given Name(s) are your first and middle names; Surname is your family/last name.',
    ),
    QuizQuestion(
      id: 'q3',
      topic: QuizTopic.forms,
      prompt: 'What is the difference between Gross and Net monthly income?',
      options: [
        'Gross is before deductions; Net is take-home pay',
        'Net is always higher than Gross',
        'They are identical on loan forms',
      ],
      correctIndex: 0,
      explanation:
          'Gross income is total pay before taxes/deductions; Net is what hits your bank.',
    ),

    // Eligibility
    QuizQuestion(
      id: 'q4',
      topic: QuizTopic.eligibility,
      prompt: 'Who must provide consent on a minor’s passport application?',
      options: [
        'Any neighbor or friend',
        'A parent or legal guardian',
        'No consent is needed',
      ],
      correctIndex: 1,
      explanation:
          'Applicants under the legal age of majority require parent or legal guardian consent.',
    ),
    QuizQuestion(
      id: 'q5',
      topic: QuizTopic.eligibility,
      prompt: 'Who is an appropriate Academic Referee for a scholarship form?',
      options: [
        'A close family member',
        'A teacher, professor, or academic advisor',
        'A random social media contact',
      ],
      correctIndex: 1,
      explanation:
          'Referees should be educators or advisors who can objectively verify your work.',
    ),
    QuizQuestion(
      id: 'q6',
      topic: QuizTopic.eligibility,
      prompt: 'What is required for standard bank KYC eligibility?',
      options: [
        'Valid government photo ID and verifiable address',
        'Only a first name',
        'An expired library card',
      ],
      correctIndex: 0,
      explanation:
          'KYC regulations require a valid government-issued photo ID and address proof.',
    ),

    // Documents
    QuizQuestion(
      id: 'q7',
      topic: QuizTopic.documents,
      prompt: 'What does an "Apostille" stamp on a certificate prove?',
      options: [
        'That the document is discounted',
        'That the document is authentic for international use',
        'That the document has expired',
      ],
      correctIndex: 1,
      explanation:
          'An apostille authenticates official documents for use in Hague Convention countries.',
    ),
    QuizQuestion(
      id: 'q8',
      topic: QuizTopic.documents,
      prompt: 'Which code identifies your bank branch for payroll direct deposit?',
      options: [
        'Your 16-digit debit card number',
        'Your bank Routing Number or IFSC Code',
        'Your CVV security code',
      ],
      correctIndex: 1,
      explanation:
          'Routing/IFSC codes identify your bank branch; never enter card numbers or CVVs.',
    ),
    QuizQuestion(
      id: 'q9',
      topic: QuizTopic.documents,
      prompt: 'On an insurance card, what does "Group Number" identify?',
      options: [
        'Your employer or plan sponsor',
        'Your blood type',
        'Your home postal code',
      ],
      correctIndex: 0,
      explanation:
          'Member ID identifies you personally, while Group Number identifies your plan sponsor.',
    ),

    // Application Procedures
    QuizQuestion(
      id: 'q10',
      topic: QuizTopic.procedures,
      prompt: 'How far in advance should you apply for a standard passport?',
      options: [
        'The night before your flight',
        'At least 8–12 weeks before planned travel',
        'Only after arriving at the airport',
      ],
      correctIndex: 1,
      explanation:
          'Applying 8–12 weeks ahead avoids rush fees and last-minute travel disruptions.',
    ),
    QuizQuestion(
      id: 'q11',
      topic: QuizTopic.procedures,
      prompt: 'What should you do when you receive a sealed official transcript?',
      options: [
        'Open it immediately to photocopy it',
        'Keep the seal intact for the receiving institution',
        'Throw away the envelope',
      ],
      correctIndex: 1,
      explanation:
          'Opening a sealed transcript invalidates its official verification status.',
    ),
    QuizQuestion(
      id: 'q12',
      topic: QuizTopic.procedures,
      prompt: 'What is the safest habit right after submitting an online form?',
      options: [
        'Close the browser without saving anything',
        'Download or archive the timestamped confirmation receipt',
        'Submit the same form five more times',
      ],
      correctIndex: 1,
      explanation:
          'Saving your confirmation ID and PDF receipt makes follow-up and proof easy.',
    ),
  ];
}
