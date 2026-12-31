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
      purpose:
          'Used to apply for, renew, or update an official passport or national identity card for domestic and international verification.',
      eligibility: [
        'Citizens or legal residents meeting national identity criteria',
        'Minors require parent or legal guardian consent',
      ],
      requiredDocuments: [
        'Proof of citizenship or birth certificate',
        'Government-issued photo ID',
        'Recent passport-sized color photograph',
        'Current residential address proof',
      ],
      feeSummary: 'Standard: \$130 • Renewal: \$100 • Expedited: +\$60',
      deadlineNote: 'Apply at least 8–12 weeks before planned travel.',
      officialLinks: [
        GuideOfficialLink(
          label: 'National Passport Portal',
          url: 'https://travel.state.gov/passport',
        ),
        GuideOfficialLink(
          label: 'Document Checklist Guide',
          url: 'https://www.usa.gov/passport',
        ),
      ],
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
      purpose:
          'Reports annual income, deductions, and civic declarations to stay compliant with tax authorities.',
      eligibility: [
        'Individuals earning above the statutory filing threshold',
        'Self-employed professionals and registered businesses',
      ],
      requiredDocuments: [
        'Taxpayer identification number (TIN / PAN / SSN)',
        'Annual wage or income statements',
        'Bank interest and deduction receipts',
      ],
      feeSummary: 'E-filing: Free • Certified preparer fees vary',
      deadlineNote: 'Standard annual filing deadline: April 15 (or regional date).',
      officialLinks: [
        GuideOfficialLink(
          label: 'Official Tax Filing Portal',
          url: 'https://www.irs.gov/filing',
        ),
      ],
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
      purpose:
          'Standardizes academic records, test scores, and personal essays for undergraduate or graduate admission.',
      eligibility: [
        'High school graduates or transfer applicants meeting GPA prerequisites',
        'International students meeting language proficiency requirements',
      ],
      requiredDocuments: [
        'Official academic transcripts',
        'Standardized test score reports (if required)',
        'Personal statement / Statement of Purpose',
        'Letters of recommendation',
      ],
      feeSummary: 'Application fee: \$50–\$90 per institution (waivers available)',
      deadlineNote: 'Early action: Nov 1 • Regular decision: Jan 1–15.',
      officialLinks: [
        GuideOfficialLink(
          label: 'Common Application Portal',
          url: 'https://www.commonapp.org',
        ),
      ],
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
      purpose:
          'Evaluates financial need and academic merit to award tuition grants, stipends, or fee waivers.',
      eligibility: [
        'Enrolled or admitted students in accredited programs',
        'Applicants meeting merit or household income criteria',
      ],
      requiredDocuments: [
        'Proof of enrollment or admission offer',
        'Household income or tax summary',
        'Academic referee contact details',
      ],
      feeSummary: 'Free to apply (never pay to submit a scholarship form)',
      deadlineNote: 'Priority aid rounds close 4–8 weeks before semester start.',
      officialLinks: [
        GuideOfficialLink(
          label: 'Federal Student Aid Portal',
          url: 'https://studentaid.gov',
        ),
      ],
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
      purpose:
          'Collects verified employment history, work authorization, and onboarding details for new hires.',
      eligibility: [
        'Candidates authorized to work in the hiring jurisdiction',
        'Applicants meeting role-specific background check requirements',
      ],
      requiredDocuments: [
        'Updated resume / CV',
        'Work authorization or national ID',
        'Previous employer reference contacts',
      ],
      feeSummary: 'Free (employer covers background verification)',
      deadlineNote: 'Complete onboarding forms within 3 business days of offer.',
      officialLinks: [
        GuideOfficialLink(
          label: 'Employment Eligibility Guide',
          url: 'https://www.uscis.gov/i-9',
        ),
      ],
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
      purpose:
          'Configures salary direct deposit and accurate payroll tax withholding from day one.',
      eligibility: [
        'Full-time, part-time, and salaried employees on company payroll',
      ],
      requiredDocuments: [
        'Active bank account & routing/IFSC number',
        'Voided check or bank statement header',
        'Taxpayer ID',
      ],
      feeSummary: 'Free',
      deadlineNote: 'Submit before your first payroll cut-off date.',
      officialLinks: [
        GuideOfficialLink(
          label: 'Tax Withholding Estimator',
          url: 'https://www.irs.gov/individuals/tax-withholding-estimator',
        ),
      ],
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
      purpose:
          'Verifies customer identity (Know Your Customer) to open or update personal savings and checking accounts.',
      eligibility: [
        'Adults 18+ (or minors with a joint parent/guardian account)',
        'Valid government photo ID and verifiable address',
      ],
      requiredDocuments: [
        'Government-issued photo ID',
        'Proof of residential address (utility bill or lease)',
        'Taxpayer ID / PAN',
        'Nominee full name and relationship',
      ],
      feeSummary: 'Account opening: Free • Minimum balance varies by tier',
      deadlineNote: 'KYC verification typically completes within 24–72 hours.',
      officialLinks: [
        GuideOfficialLink(
          label: 'Consumer Banking Guide',
          url: 'https://www.consumerfinance.gov/consumer-tools/bank-accounts',
        ),
      ],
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
      purpose:
          'Assesses creditworthiness, monthly repayment capacity, and loan terms for personal, auto, or education financing.',
      eligibility: [
        'Applicants with steady verifiable income or an eligible co-signer',
        'Meets lender minimum credit score and age criteria',
      ],
      requiredDocuments: [
        'Last 3 months of pay stubs or income proof',
        'Last 6 months of bank statements',
        'Government ID and address proof',
      ],
      feeSummary: 'Processing fee: 0%–2% of sanctioned amount',
      deadlineNote: 'Pre-approval offers typically remain valid for 30 days.',
      officialLinks: [
        GuideOfficialLink(
          label: 'Loan Comparison Checklist',
          url: 'https://www.consumerfinance.gov/owning-a-home',
        ),
      ],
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
      purpose:
          'Requests certified vital records or residency/domicile proof for school, passport, or legal filings.',
      eligibility: [
        'Named individual, parent, or authorized legal representative',
      ],
      requiredDocuments: [
        'Hospital birth record or prior certificate copy',
        'Applicant photo ID',
        'Proof of residency (for domicile certificates)',
      ],
      feeSummary: 'Certified copy: \$15–\$35 per certificate',
      deadlineNote: 'Allow 10–15 business days for municipal processing & mail.',
      officialLinks: [
        GuideOfficialLink(
          label: 'Vital Records Directory',
          url: 'https://www.cdc.gov/nchs/w2w/index.htm',
        ),
      ],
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
      purpose:
          'Authenticates academic degrees or official documents for employers, licensing boards, or foreign embassies.',
      eligibility: [
        'Current students, alumni, or document holders with valid registration IDs',
      ],
      requiredDocuments: [
        'Original degree or provisional certificate',
        'Student registration / roll number',
        'Recipient institution address',
      ],
      feeSummary: 'Transcript: \$10–\$25 • Apostille: \$20–\$50 per document',
      deadlineNote: 'Request 3–4 weeks prior to visa or admission deadlines.',
      officialLinks: [
        GuideOfficialLink(
          label: 'Apostille Authentication Guide',
          url: 'https://travel.state.gov/content/travel/en/records-and-authentications.html',
        ),
      ],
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
      purpose:
          'Establishes valid residential address documentation when setting up utilities or updating official records.',
      eligibility: [
        'Tenants, homeowners, or authorized household members',
      ],
      requiredDocuments: [
        'Signed lease agreement or property deed',
        'Recent utility statement (within 90 days)',
        'Government photo ID',
      ],
      feeSummary: 'Free (provider activation deposits may apply)',
      deadlineNote: 'Schedule utility transfers 5–7 days before move-in.',
      officialLinks: [
        GuideOfficialLink(
          label: 'Change of Address Portal',
          url: 'https://moversguide.usps.com',
        ),
      ],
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
      purpose:
          'Provides clinics, schools, or employers with accurate health coverage, allergies, and emergency contact details.',
      eligibility: [
        'Patients, students, or employees completing intake or annual forms',
      ],
      requiredDocuments: [
        'Health insurance card (member & group ID)',
        'Current medication & allergy list',
        'Primary & secondary emergency contact numbers',
      ],
      feeSummary: 'Free',
      deadlineNote: 'Update annually or immediately after insurance changes.',
      officialLinks: [
        GuideOfficialLink(
          label: 'Patient Health Record Guide',
          url: 'https://www.healthit.gov',
        ),
      ],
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
