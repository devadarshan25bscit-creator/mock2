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
        GuideStep(
          title: 'Match your legal name',
          explanation:
              'Enter your full legal name exactly as printed on your primary ID, including middle names.',
          actionHint: 'Keep your birth certificate or national ID beside you.',
        ),
        GuideStep(
          title: 'Format dates accurately',
          explanation:
              'Use DD/MM/YYYY or the exact date format shown in the field hint to avoid parsing errors.',
          actionHint: 'Double-check day vs. month order before moving on.',
        ),
        GuideStep(
          title: 'Verify address & photo specs',
          explanation:
              'Confirm permanent vs. current residential address fields and attach a compliant photo.',
          actionHint: 'Use a plain light background with no shadows.',
        ),
      ],
      fieldExamples: [
        GuideFieldExample(
          fieldLabel: 'Given Name(s) vs. Surname',
          plainExplanation:
              'Given Name means your first and middle names. Surname means your family or last name.',
          illustrativeExample: 'Given Name: Maya Elena  |  Surname: Patel',
          avoidMistake: 'Do not use nicknames or initials only.',
        ),
        GuideFieldExample(
          fieldLabel: 'Permanent vs. Present Address',
          plainExplanation:
              'Permanent is your long-term home address; Present is where you currently live and receive mail.',
          illustrativeExample:
              'Present: Apt 4B, 120 Oak St, Austin, TX 78701',
          avoidMistake: 'Do not leave out apartment or unit numbers.',
        ),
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
        GuideStep(
          title: 'Confirm your taxpayer ID',
          explanation:
              'Verify your taxpayer or national ID number before entering income figures.',
          actionHint: 'Match the ID against last year’s filing summary.',
        ),
        GuideStep(
          title: 'Enter income & deductions',
          explanation:
              'Review wage statements and eligible exemption sections carefully.',
          actionHint: 'Keep digital copies of receipts ready for reference.',
        ),
        GuideStep(
          title: 'Sign & save confirmation',
          explanation:
              'Check declaration boxes and download your timestamped acknowledgment.',
          actionHint: 'Store the PDF in a dedicated tax-year folder.',
        ),
      ],
      fieldExamples: [
        GuideFieldExample(
          fieldLabel: 'Assessment Year vs. Financial Year',
          plainExplanation:
              'Financial Year is when you earned the money; Assessment Year is the following year when you file taxes for it.',
          illustrativeExample: 'Income earned in 2025–26 → Assessment Year 2026–27',
          avoidMistake: 'Selecting the wrong year delays tax refunds.',
        ),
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
        GuideStep(
          title: 'Check GPA scale rules',
          explanation:
              'Convert grades only if the form explicitly asks for a 4.0 or 10.0 scale.',
          actionHint: 'Leave original percentages if conversion is optional.',
        ),
        GuideStep(
          title: 'List academic history',
          explanation:
              'Enter schools in reverse chronological order with exact start and end dates.',
          actionHint: 'Use your official transcript for institution names.',
        ),
        GuideStep(
          title: 'Draft & review essays',
          explanation:
              'Proofread short-answer prompts in a separate editor before pasting.',
          actionHint: 'Check word-count limits after pasting.',
        ),
      ],
      fieldExamples: [
        GuideFieldExample(
          fieldLabel: 'Cumulative GPA & Scale',
          plainExplanation:
              'Your overall average grade along with the maximum possible score on your school’s grading system.',
          illustrativeExample: 'GPA: 3.75 / 4.00  (or 88.5 / 100%)',
          avoidMistake: 'Do not guess a converted GPA unless instructed.',
        ),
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
        GuideStep(
          title: 'Verify referee contacts',
          explanation:
              'Confirm referee email addresses and official titles before submitting.',
          actionHint: 'Notify referees at least 2 weeks in advance.',
        ),
        GuideStep(
          title: 'Attach income & enrollment proofs',
          explanation:
              'Upload only the requested financial or enrollment documents in PDF format.',
          actionHint: 'Ensure file sizes are under the portal limit.',
        ),
        GuideStep(
          title: 'Submit before priority cutoff',
          explanation:
              'Complete submission ahead of deadlines to allow time for verification.',
          actionHint: 'Save the confirmation ID for follow-up.',
        ),
      ],
      fieldExamples: [
        GuideFieldExample(
          fieldLabel: 'Academic Referee',
          plainExplanation:
              'A teacher, professor, or advisor who knows your work and can confirm your achievements.',
          illustrativeExample:
              'Dr. Samuel Chen — Associate Professor (s.chen@univ.edu)',
          avoidMistake: 'Do not list friends or family members as referees.',
        ),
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
        GuideStep(
          title: 'Align CV & form dates',
          explanation:
              'Use consistent job titles and month/year ranges across your CV and form.',
          actionHint: 'Avoid unexplained gaps in employment dates.',
        ),
        GuideStep(
          title: 'Confirm work authorization',
          explanation:
              'Select the accurate authorization status and start availability date.',
          actionHint: 'Keep your work permit or ID ready for HR verification.',
        ),
        GuideStep(
          title: 'Review emergency & payroll info',
          explanation:
              'Double-check phone numbers, bank details, and tax fields before signing.',
          actionHint: 'Verify country codes on emergency contacts.',
        ),
      ],
      fieldExamples: [
        GuideFieldExample(
          fieldLabel: 'Notice Period / Availability',
          plainExplanation:
              'How many days or weeks you need after accepting an offer before you can start working.',
          illustrativeExample: '2 weeks notice  (Available from: 15 Feb 2027)',
          avoidMistake: 'Do not promise "Immediate" if you still have to resign.',
        ),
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
        GuideStep(
          title: 'Verify bank routing & account',
          explanation:
              'Copy account and routing/IFSC numbers directly from your bank statement.',
          actionHint: 'Never type routing numbers from memory.',
        ),
        GuideStep(
          title: 'Select filing status',
          explanation:
              'Choose single, married, or head-of-household options accurately.',
          actionHint: 'Use the official estimator if you have multiple jobs.',
        ),
        GuideStep(
          title: 'Archive your confirmation',
          explanation:
              'Save a copy of the submitted payroll form for your personal records.',
          actionHint: 'Verify your first payslip matches your selections.',
        ),
      ],
      fieldExamples: [
        GuideFieldExample(
          fieldLabel: 'Routing Number / IFSC Code',
          plainExplanation:
              'A unique bank branch code that tells payroll which bank to send your salary to.',
          illustrativeExample: 'Routing: 021000021  |  IFSC: HDFC0001234',
          avoidMistake: 'Do not enter your 16-digit debit card number here.',
        ),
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
        GuideStep(
          title: 'Match mobile & email to ID',
          explanation:
              'Ensure your phone number and email match your verified identity records.',
          actionHint: 'OTP verification will be sent to this mobile number.',
        ),
        GuideStep(
          title: 'Add nominee details',
          explanation:
              'Enter your nominee’s full legal name, relationship, and date of birth.',
          actionHint: 'Adding a nominee prevents future claim delays.',
        ),
        GuideStep(
          title: 'Set statement & alert preferences',
          explanation:
              'Review interest, fee schedules, and e-statement delivery options.',
          actionHint: 'Enable SMS/email transaction alerts for safety.',
        ),
      ],
      fieldExamples: [
        GuideFieldExample(
          fieldLabel: 'Nominee / Beneficiary',
          plainExplanation:
              'The trusted person who can legally claim the funds in your account if anything happens to you.',
          illustrativeExample: 'Name: Anita Rao  |  Relationship: Mother',
          avoidMistake: 'Leaving this blank can lock funds during claims.',
        ),
        GuideFieldExample(
          fieldLabel: 'Source of Funds',
          plainExplanation:
              'Where the money going into the account comes from (e.g., salary, business, or family support).',
          illustrativeExample: 'Salaried employment — Monthly income',
          avoidMistake: 'Choose the closest honest category; avoid "Other" if Salary fits.',
        ),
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
        GuideStep(
          title: 'Check gross vs. net income',
          explanation:
              'Report gross or net monthly income exactly as requested by the lender.',
          actionHint: 'Match figures with your last 3 pay stubs.',
        ),
        GuideStep(
          title: 'List existing obligations',
          explanation:
              'Disclose active EMIs or credit commitments accurately.',
          actionHint: 'Incomplete disclosures can delay underwriting.',
        ),
        GuideStep(
          title: 'Review APR & tenure terms',
          explanation:
              'Verify total interest, tenure, and prepayment rules before giving consent.',
          actionHint: 'Compare total repayment cost, not just monthly EMI.',
        ),
      ],
      fieldExamples: [
        GuideFieldExample(
          fieldLabel: 'Gross vs. Net Monthly Income',
          plainExplanation:
              'Gross is your total salary before deductions; Net is the actual take-home amount deposited in your bank.',
          illustrativeExample: 'Gross: \$4,500/mo  |  Net (Take-home): \$3,600/mo',
          avoidMistake: 'Entering gross income in a net-income field overstates eligibility.',
        ),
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
        GuideStep(
          title: 'Verify parent & birth details',
          explanation:
              'Cross-check parent names and place of birth against hospital records.',
          actionHint: 'Avoid abbreviations in parent names.',
        ),
        GuideStep(
          title: 'Select issuing authority',
          explanation:
              'Choose the municipal or regional office where the record was registered.',
          actionHint: 'Confirm jurisdiction by postal code.',
        ),
        GuideStep(
          title: 'Confirm delivery address',
          explanation:
              'Verify postal delivery details if requesting a stamped physical copy.',
          actionHint: 'Order 2 copies if applying for multiple agencies.',
        ),
      ],
      fieldExamples: [
        GuideFieldExample(
          fieldLabel: 'Issuing Jurisdiction',
          plainExplanation:
              'The city, county, or municipality office where the birth or address was officially recorded.',
          illustrativeExample: 'City Registrar — King County, WA',
          avoidMistake: 'Do not enter your current city if the birth occurred elsewhere.',
        ),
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
          url:
              'https://travel.state.gov/content/travel/en/records-and-authentications.html',
        ),
      ],
      steps: [
        GuideStep(
          title: 'Choose digital or sealed format',
          explanation:
              'Specify whether the recipient requires an encrypted PDF or sealed envelope.',
          actionHint: 'Check recipient university instructions first.',
        ),
        GuideStep(
          title: 'Enter registration ID',
          explanation:
              'Include your exact student ID or roll number from your graduating year.',
          actionHint: 'Look at your provisional certificate for the code.',
        ),
        GuideStep(
          title: 'Provide recipient address',
          explanation:
              'Enter the destination institution department and address verbatim.',
          actionHint: 'Include an attention/reference line if provided.',
        ),
      ],
      fieldExamples: [
        GuideFieldExample(
          fieldLabel: 'Apostille / Attestation',
          plainExplanation:
              'An official government stamp proving your certificate is genuine for use in another country.',
          illustrativeExample: 'Purpose: Overseas university admission (Hague Apostille)',
          avoidMistake: 'Do not open a sealed transcript envelope yourself.',
        ),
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
        GuideStep(
          title: 'Split unit & street lines',
          explanation:
              'Place apartment, floor, and landmark details in their dedicated fields.',
          actionHint: 'Keep street number and name on Address Line 1.',
        ),
        GuideStep(
          title: 'Match postal/ZIP code',
          explanation:
              'Ensure the postal code matches your official lease or utility bill.',
          actionHint: 'Avoid trailing spaces in code fields.',
        ),
        GuideStep(
          title: 'Sync billing & mail forwarding',
          explanation:
              'Update billing and correspondence addresses together when moving.',
          actionHint: 'Enable mail forwarding for at least 6 months.',
        ),
      ],
      fieldExamples: [
        GuideFieldExample(
          fieldLabel: 'Address Line 1 vs. Address Line 2',
          plainExplanation:
              'Line 1 is the building number and street name; Line 2 is your apartment, suite, or floor.',
          illustrativeExample: 'Line 1: 420 Maple Ave  |  Line 2: Apt 3C',
          avoidMistake: 'Do not put the city or ZIP code inside Address Line 2.',
        ),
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
        GuideStep(
          title: 'Add emergency contacts',
          explanation:
              'List primary and secondary contacts with full names and country codes.',
          actionHint: 'Pick contacts who are reachable during work hours.',
        ),
        GuideStep(
          title: 'List allergies & medications',
          explanation:
              'Write drug or food allergies clearly without shorthand abbreviations.',
          actionHint: 'Include dosage for daily prescriptions.',
        ),
        GuideStep(
          title: 'Verify insurance member ID',
          explanation:
              'Confirm policy, group, and member ID numbers directly from your card.',
          actionHint: 'Photograph both sides of your insurance card.',
        ),
      ],
      fieldExamples: [
        GuideFieldExample(
          fieldLabel: 'Member ID vs. Group Number',
          plainExplanation:
              'Member ID identifies you personally on the plan; Group Number identifies your employer or plan sponsor.',
          illustrativeExample: 'Member ID: XYZ987654  |  Group #: GRP-4420',
          avoidMistake: 'Do not swap the two numbers from your insurance card.',
        ),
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
