import 'package:flutter/material.dart';

import '../domain/models/guide_item.dart';

/// Curated form guides across Government, Education, Employment, Banking,
/// Certificates, and Personal Documents.
abstract final class SampleGuides {
  static const List<GuideItem> all = [
    // Government
    GuideItem(
      id: 'g1',
      title: 'Passport & National ID Forms',
      summary:
          'How to match legal names, dates, and address fields without rejections.',
      steps: [
        'Enter your full legal name exactly as printed on your primary ID.',
        'Use DD/MM/YYYY or the exact date format shown in the field hint.',
        'Double-check permanent vs. current residential address fields.',
      ],
      category: GuideCategory.government,
      readMinutes: 4,
      icon: Icons.badge_rounded,
      keywords: ['passport', 'visa', 'national id', 'renewal', 'identity'],
      isFeatured: true,
      isPopular: true,
      isRecommended: true,
      popularityScore: 98,
      publishedOrder: 8,
    ),
    GuideItem(
      id: 'g2',
      title: 'Civic & Tax Filing Forms',
      summary:
          'Understand tax identifiers, declaration checkboxes, and supporting IDs.',
      steps: [
        'Verify your taxpayer or national ID number before starting.',
        'Review income or exemption sections carefully before signing.',
        'Keep digital copies of receipts ready for reference numbers.',
      ],
      category: GuideCategory.government,
      readMinutes: 5,
      icon: Icons.receipt_long_rounded,
      keywords: ['tax', 'pan', 'tin', 'filing', 'civic', 'declaration'],
      isLatest: true,
      popularityScore: 84,
      publishedOrder: 11,
    ),

    // Education
    GuideItem(
      id: 'g3',
      title: 'University & College Admissions',
      summary:
          'Organize academic history, GPA scales, and personal statement fields.',
      steps: [
        'Convert grades only if the form asks for a specific GPA scale.',
        'List institutions in reverse chronological order with exact dates.',
        'Proofread short-answer prompts in a draft before pasting.',
      ],
      category: GuideCategory.education,
      readMinutes: 4,
      icon: Icons.school_rounded,
      keywords: ['university', 'college', 'admission', 'gpa', 'enrollment'],
      isFeatured: true,
      isPopular: true,
      isRecommended: true,
      popularityScore: 94,
      publishedOrder: 7,
    ),
    GuideItem(
      id: 'g4',
      title: 'Scholarship & Aid Applications',
      summary:
          'Complete household income, referee details, and eligibility sections.',
      steps: [
        'Confirm referee email addresses and titles before submitting.',
        'Attach only the requested financial or enrollment documents.',
        'Submit ahead of deadlines to leave time for verification.',
      ],
      category: GuideCategory.education,
      readMinutes: 3,
      icon: Icons.auto_stories_rounded,
      keywords: ['scholarship', 'grant', 'financial aid', 'student', 'referee'],
      isLatest: true,
      popularityScore: 87,
      publishedOrder: 10,
    ),

    // Employment
    GuideItem(
      id: 'g5',
      title: 'Job Application & Onboarding',
      summary:
          'Fill work history, references, and emergency contact forms cleanly.',
      steps: [
        'Use consistent job titles and month/year ranges across your CV and form.',
        'Include an accurate work authorization and availability date.',
        'Review bank and tax details carefully during onboarding.',
      ],
      category: GuideCategory.employment,
      readMinutes: 4,
      icon: Icons.work_history_rounded,
      keywords: ['job', 'career', 'onboarding', 'resume', 'cv', 'hr'],
      isFeatured: true,
      isRecommended: true,
      popularityScore: 91,
      publishedOrder: 6,
    ),
    GuideItem(
      id: 'g6',
      title: 'Payroll & Tax Withholding',
      summary:
          'Understand allowance fields, routing numbers, and direct deposit setup.',
      steps: [
        'Verify your account and routing numbers directly from your bank statement.',
        'Check filing status options carefully before signing.',
        'Save a copy of the submitted confirmation for your records.',
      ],
      category: GuideCategory.employment,
      readMinutes: 3,
      icon: Icons.payments_rounded,
      keywords: ['payroll', 'salary', 'direct deposit', 'withholding', 'w4'],
      popularityScore: 79,
      publishedOrder: 4,
    ),

    // Banking
    GuideItem(
      id: 'g7',
      title: 'Bank Account & KYC Forms',
      summary:
          'Complete identity verification, source of funds, and nominee fields.',
      steps: [
        'Ensure your mobile number and email match your verified ID records.',
        'Fill nominee details accurately to avoid future claim delays.',
        'Review interest, fee, and statement delivery preferences.',
      ],
      category: GuideCategory.banking,
      readMinutes: 3,
      icon: Icons.account_balance_wallet_rounded,
      keywords: ['bank', 'kyc', 'account', 'nominee', 'savings', 'ifsc'],
      isFeatured: true,
      isPopular: true,
      isRecommended: true,
      popularityScore: 96,
      publishedOrder: 9,
    ),
    GuideItem(
      id: 'g8',
      title: 'Loan & Credit Applications',
      summary:
          'Understand income, existing liability, and repayment term fields.',
      steps: [
        'Report gross vs. net monthly income exactly as requested.',
        'List existing EMIs or credit commitments accurately.',
        'Check tenure and interest rate summaries before final consent.',
      ],
      category: GuideCategory.banking,
      readMinutes: 5,
      icon: Icons.credit_score_rounded,
      keywords: ['loan', 'credit', 'emi', 'mortgage', 'finance'],
      isLatest: true,
      popularityScore: 86,
      publishedOrder: 12,
    ),

    // Certificates
    GuideItem(
      id: 'g9',
      title: 'Birth & Residency Certificates',
      summary:
          'Avoid spelling mismatches in parent names, dates, and issuing offices.',
      steps: [
        'Cross-check parent names and place of birth against hospital records.',
        'Select the correct municipal or regional issuing authority.',
        'Verify postal delivery address if requesting a physical copy.',
      ],
      category: GuideCategory.certificates,
      readMinutes: 3,
      icon: Icons.workspace_premium_rounded,
      keywords: ['birth', 'residency', 'domicile', 'marriage', 'certificate'],
      isPopular: true,
      popularityScore: 90,
      publishedOrder: 5,
    ),
    GuideItem(
      id: 'g10',
      title: 'Official Transcripts & Attestation',
      summary:
          'Request sealed transcripts, apostille stamps, and verification codes.',
      steps: [
        'Specify whether you need a digital PDF or sealed physical envelope.',
        'Include your student or registration ID from the issuing year.',
        'Enter the recipient institution address verbatim.',
      ],
      category: GuideCategory.certificates,
      readMinutes: 4,
      icon: Icons.verified_rounded,
      keywords: ['transcript', 'attestation', 'apostille', 'notary', 'degree'],
      popularityScore: 82,
      publishedOrder: 3,
    ),

    // Personal Documents
    GuideItem(
      id: 'g11',
      title: 'Address Proof & Utility Setup',
      summary:
          'Keep leases, utility bills, and postal codes formatted consistently.',
      steps: [
        'Include apartment, floor, and landmark details in the right fields.',
        'Match postal/ZIP codes to your official utility statement.',
        'Update billing and correspondence addresses together when moving.',
      ],
      category: GuideCategory.personalDocuments,
      readMinutes: 2,
      icon: Icons.home_work_rounded,
      keywords: ['address', 'lease', 'utility', 'bill', 'zip', 'proof'],
      popularityScore: 78,
      publishedOrder: 2,
    ),
    GuideItem(
      id: 'g12',
      title: 'Medical & Emergency Forms',
      summary:
          'Organize allergies, insurance policy numbers, and emergency contacts.',
      steps: [
        'List primary and secondary emergency contacts with country codes.',
        'Note allergies and current medications clearly without abbreviations.',
        'Verify insurance group and member ID numbers before saving.',
      ],
      category: GuideCategory.personalDocuments,
      readMinutes: 3,
      icon: Icons.medical_information_rounded,
      keywords: ['medical', 'health', 'insurance', 'allergy', 'emergency'],
      isLatest: true,
      popularityScore: 85,
      publishedOrder: 1,
    ),
  ];
}
