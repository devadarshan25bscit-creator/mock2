# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [ab56a16] - 2026-12-31 12:00:44 IST

- **Progression**: `44103e9` --> `50ffac4` --> `ab56a16`
- **Old Commit Hash**: `44103e9`
- **New Commit Hash**: `ab56a16`
- **Timestamp (IST)**: `2026-12-31 12:00:44 IST`
- **Commit Message**: `build(android): configure adaptive app icon, permissions, R8 shrinking, and release signing`

### Progression Summary
Added Formly adaptive vector launcher icons (`ic_launcher_background.xml`, `ic_launcher_foreground.xml`, `mipmap-anydpi-v26/ic_launcher*.xml`) and updated `AndroidManifest.xml` with `INTERNET`, `POST_NOTIFICATIONS`, and `VIBRATE` permissions plus `usesCleartextTraffic="false"`.
Configured `build.gradle.kts` and `proguard-rules.pro` for `com.formly.formly_app` (`1.0.0+1`) release signing via `android/key.properties` and R8 code/resource shrinking.
Added `android/key.properties.example` and updated `.gitignore` to exclude `key.properties`, `local.properties`, `*.jks`, and `*.keystore`.
Built and verified the signed release APK (`build/app/outputs/flutter-apk/app-release.apk`, 50.8MB) via `flutter build apk --release` and `apksigner verify --print-certs`.

### Keylogger Report
Session log files exist under `setup/keylogger/Windows/logs/` (`2026-12-31__10-18-32.log`, `2026-12-31__11-04-15.log`).
Their contents were not read or accessed, in accordance with repository privacy guidelines.
The log files remain untracked and were excluded from both commits.

---

## [44103e9] - 2026-12-31 11:45:51 IST

- **Progression**: `33d5960` --> `32496c3` --> `44103e9`
- **Old Commit Hash**: `33d5960`
- **New Commit Hash**: `44103e9`
- **Timestamp (IST)**: `2026-12-31 11:45:51 IST`
- **Commit Message**: `chore(perf): optimize guide queries, remove unused cupertino_icons, and add route & storage smoke tests`

### Progression Summary
Removed the unused `cupertino_icons` dependency from `pubspec.yaml` and updated `pubspec.lock`.
Memoized `filteredGuides`, `exploreGuides`, `featuredGuides`, `popularGuides`, `latestGuides`, `recommendedGuides`, `recentlyViewedGuides`, and `totalStepsAvailable` in `GuidesController`.
Added `test/integration/app_smoke_test.dart` covering all secondary routes, unknown route fallback, and malformed JSON recovery across all `SharedPreferences` storage adapters.
Verified with `flutter analyze` (0 issues) and `flutter test` (52/52 passing).

### Keylogger Report
Session log files exist under `setup/keylogger/Windows/logs/` (`2026-12-31__10-18-32.log`, `2026-12-31__11-04-15.log`).
Their contents were not read or accessed, in accordance with repository privacy guidelines.
The log files remain untracked and were excluded from both commits.

---

## [33d5960] - 2026-12-31 11:44:13 IST

- **Progression**: `1b924f0` --> `1fd22f0` --> `33d5960`
- **Old Commit Hash**: `1b924f0`
- **New Commit Hash**: `33d5960`
- **Timestamp (IST)**: `2026-12-31 11:44:13 IST`
- **Commit Message**: `feat(theme): complete light/dark themes, contrast, scalable text, accessible controls, and responsive layouts`

### Progression Summary
Completed light and dark `ColorScheme` surface hierarchy and WCAG AA-readable contrast tokens in `AppColors`, plus `labelSmall` typography in `AppTypography`.
Configured `IconButton`, `Chip`, `Switch`, `Dialog`, `BottomSheet`, `ListTile`, `ProgressIndicator`, `Tooltip`, and `PopupMenu` themes with 48dp touch targets in `AppTheme`.
Added `AppBreakpoints` and `ResponsiveContent`, updated `AppScaffold`, clamped text scaling (`0.85x`–`2.0x`) in `FormlyApp`, and fixed `Row` wrapping under `1.8x` text scaling.
Added `app_theme_test.dart` verifying WCAG AA contrast, responsive breakpoints, and overflow-free dark mode rendering; verified `flutter analyze` (0 issues) and `flutter test` (50/50 passing).

### Keylogger Report
Session log files exist under `setup/keylogger/Windows/logs/` (`2026-12-31__10-18-32.log`, `2026-12-31__11-04-15.log`).
Their contents were not read or accessed, in accordance with repository privacy guidelines.
The log files remain untracked and were excluded from both commits.

---

## [1b924f0] - 2026-12-31 11:42:15 IST

- **Progression**: `87f1d04` --> `24ef1ea` --> `1b924f0`
- **Old Commit Hash**: `87f1d04`
- **New Commit Hash**: `1b924f0`
- **Timestamp (IST)**: `2026-12-31 11:42:15 IST`
- **Commit Message**: `feat(profile): add profile management with editable details, language, theme, notifications, and layout`

### Progression Summary
Added `AppLanguage`, `AppLayoutMode`, `UserProfileDetails`, `ProfileStorage`, `SharedPreferencesProfileStorage`, and `ProfileController` with `SharedPreferences` persistence for profile details, language, layout density, and `ThemeMode`.
Added `EditProfileSheet` to edit Full Name, Email, Phone, Location, and Bio with validation and `AuthController` profile sync.
Upgraded `SettingsScreen` into a full Profile Management layout with a Profile Header Card, `Language & Layout` controls, `ThemeMode` selector, inline `Notification Settings` toggles, and adaptive spacing.
Added unit tests (`profile_controller_test.dart`) and widget tests (`widget_test.dart`), verified with `flutter analyze` (0 issues) and `flutter test` (47/47 passing).

### Keylogger Report
Session log files exist under `setup/keylogger/Windows/logs/` (`2026-12-31__10-18-32.log`, `2026-12-31__11-04-15.log`).
Their contents were not read or accessed, in accordance with repository privacy guidelines.
The log files remain untracked and were excluded from both commits.

---

## [87f1d04] - 2026-12-31 11:39:08 IST

- **Progression**: `a3c503c` --> `8d60bb5` --> `87f1d04`
- **Old Commit Hash**: `a3c503c`
- **New Commit Hash**: `87f1d04`
- **Timestamp (IST)**: `2026-12-31 11:39:08 IST`
- **Commit Message**: `feat(rewards): add learning streaks, achievement badges, milestones, and completion rewards`

### Progression Summary
Added the `rewards` feature module (`AchievementBadge`, `LearningMilestone`, `RewardsStorage`, `SharedPreferencesRewardsStorage`, and `RewardsController`) to track learning streaks, XP, 6 achievement badges, and 3 claimable milestones.
Integrated `RewardsController` into `AppDependencies`, `AppRouter`, `HomeScreen`, `SettingsScreen`, and `PersonalDashboardSection` with streak/XP pills, encouraging messages, badge cards, and milestone reward claims.
Added unit tests (`rewards_controller_test.dart`) and updated widget navigation tests (`widget_test.dart`).
Verified with `flutter analyze` (0 issues) and `flutter test` (44/44 passing).

### Keylogger Report
Session log files exist under `setup/keylogger/Windows/logs/` (`2026-12-31__10-18-32.log`, `2026-12-31__11-04-15.log`).
Their contents were not read or accessed, in accordance with repository privacy guidelines.
The log files remain untracked and were excluded from both commits.

---

## [a3c503c] - 2026-12-31 11:50:41 IST

- **Progression**: `4734a1b` --> `a3c503c`
- **Old Commit Hash**: `4734a1b`
- **New Commit Hash**: `a3c503c`
- **Timestamp (IST)**: `2026-12-31 11:50:41 IST`
- **Commit Message**: `feat(assistant): add conversational Formly Assistant grounded in verified guides`

### Progression Summary
Added the `assistant` feature module (`AssistantMessage`, `FormlyAssistantEngine`, `AssistantController`, `AssistantScreen`) grounded in Formly's verified guide content.
Implemented intent-aware Q&A for field explanations, required documents, fees/deadlines, and eligibility, with starter & follow-up suggested questions and clickable Verified Guide Sources.
Wired `AppRoutes.assistant` into `AppRouter`, `AppDependencies`, and `HomeScreen` (`Ask Formly` FAB + `Ask Assistant` quick action).
Verified with `flutter analyze` (0 issues) and `flutter test` (43/43 passing).

### Keylogger Report
A session log file exists at `setup/keylogger/Windows/logs/2026-12-31__10-18-32.log`.
Its contents were not read or accessed, in accordance with repository privacy guidelines.
The log file remains untracked and was excluded from both commits.

---

## [4050bdd] - 2026-12-31 11:46:30 IST

- **Progression**: `6264eab` --> `4050bdd`
- **Old Commit Hash**: `6264eab`
- **New Commit Hash**: `4050bdd`
- **Timestamp (IST)**: `2026-12-31 11:46:30 IST`
- **Commit Message**: `feat(profile): add personal dashboard for guides, quiz scores, saved forms, and progress`

### Progression Summary
Added `completedGuides`, `totalStepsCompleted`, `totalStepsAvailable`, and `overallStepProgress` to `GuidesController`, plus `quizzesCompleted`, `lastScore`, `lastTotal`, and `bestPercent` to `QuizController`.
Built `PersonalDashboardSection` with a weighted Learning Progress hero card, 2x2 metrics grid (Completed Guides, Quiz Best Score, Saved Forms, Quizzes Taken), and quick-access guide lists.
Wired `PersonalDashboardSection` into `SettingsScreen` (Profile tab) and added a `My Progress` quick-action chip on `HomeScreen`.
Verified with `flutter analyze` (0 issues) and `flutter test` (40/40 passing).

### Keylogger Report
A session log file exists at `setup/keylogger/Windows/logs/2026-12-31__10-18-32.log`.
Its contents were not read or accessed, in accordance with repository privacy guidelines.
The log file remains untracked and was excluded from both commits.

---

## [2278d0a] - 2026-12-31 11:41:45 IST

- **Progression**: `295d1a4` --> `2278d0a`
- **Old Commit Hash**: `295d1a4`
- **New Commit Hash**: `2278d0a`
- **Timestamp (IST)**: `2026-12-31 11:41:45 IST`
- **Commit Message**: `feat(quiz): add animated results, performance summaries, and retry options`

### Progression Summary
Added `QuizTopicSummary`, `topicSummaries`, `missedQuestions`, `accuracy`, and `retryMissed()` to `QuizController`.
Upgraded `_QuizResultView` in `QuizScreen` with a `TweenAnimationBuilder` circular score animation, performance tier badges, per-topic accuracy bars, and Retry Quiz / Retry Missed / Try All Topics actions.
Added `_QuestionReviewCard` showing Correct/Missed pills, user answer vs. correct answer, and full explanations.
Verified with `flutter analyze` (0 issues) and `flutter test` (40/40 passing).

### Keylogger Report
A session log file exists at `setup/keylogger/Windows/logs/2026-12-31__10-18-32.log`.
Its contents were not read or accessed, in accordance with repository privacy guidelines.
The log file remains untracked and was excluded from both commits.

---

## [c584489] - 2026-12-31 11:35:22 IST

- **Progression**: `76190c3` --> `c584489`
- **Old Commit Hash**: `76190c3`
- **New Commit Hash**: `c584489`
- **Timestamp (IST)**: `2026-12-31 11:35:22 IST`
- **Commit Message**: `feat(quiz): add 12 MCQs across Forms, Eligibility, Documents, and Procedures`

### Progression Summary
Added `QuizTopic` (`Forms`, `Eligibility`, `Documents`, `Procedures`) and expanded `SampleQuizQuestions.all` to 12 multiple-choice questions (3 per topic) with explanations.
Updated `QuizController` with `selectTopic`, `checkCurrentAnswer`, and `isCurrentChecked` for instant answer verification.
Upgraded `QuizScreen` with topic filter chips, a Check Answer button, green/red option feedback, inline explanation banners, and topic-labelled review cards.
Verified with `flutter analyze` (0 issues) and `flutter test` (39/39 passing).

### Keylogger Report
A session log file exists at `setup/keylogger/Windows/logs/2026-12-31__10-18-32.log`.
Its contents were not read or accessed, in accordance with repository privacy guidelines.
The log file remains untracked and was excluded from both commits.

---

## [9577271] - 2026-12-31 11:31:48 IST

- **Progression**: `681010f` --> `9577271`
- **Old Commit Hash**: `681010f`
- **New Commit Hash**: `9577271`
- **Timestamp (IST)**: `2026-12-31 11:31:48 IST`
- **Commit Message**: `feat(reminders): add optional reminders and notification preferences`

### Progression Summary
Added the `reminders` feature module (`ReminderItem`, `NotificationPreferences`, `RemindersStorage`, `RemindersController`, and `RemindersScreen`) with local `SharedPreferences` persistence.
Included notification preference toggles (master switch, Deadline Reminders, Incomplete Checklists, Saved Application Tasks, and 24h/48h/72h lead time) plus Quick Add chips and custom reminder creation.
Wired `AppRoutes.reminders` into `AppRouter`, `AppDependencies`, `main.dart`, `HomeScreen` Quick Actions, and `SettingsScreen`.
Verified with `flutter analyze` (0 issues) and `flutter test` (38/38 passing).

### Keylogger Report
A session log file exists at `setup/keylogger/Windows/logs/2026-12-31__10-18-32.log`.
Its contents were not read or accessed, in accordance with repository privacy guidelines.
The log file remains untracked and was excluded from both commits.

---

## [717759e] - 2026-12-31 11:27:42 IST

- **Progression**: `0411605` --> `717759e`
- **Old Commit Hash**: `0411605`
- **New Commit Hash**: `717759e`
- **Timestamp (IST)**: `2026-12-31 11:27:42 IST`
- **Commit Message**: `feat(storage): persist bookmarks, checklists, recent guides, and searches locally`

### Progression Summary
Added `shared_preferences` and created `GuidesStorage`, `GuidesSnapshot`, `SharedPreferencesGuidesStorage`, and `InMemoryGuidesStorage` in `guides_storage.dart`.
Updated `GuidesController`, `AppDependencies`, and `main.dart` to persist bookmarks, interactive step progress, document readiness checklists, recently viewed guides, and recent searches locally.
Enhanced `SavedGuidesScreen` to display Bookmarked Guides, Saved Checklists, and Recently Viewed sections with live progress counts.
Verified with `flutter analyze` (0 issues) and `flutter test` (36/36 passing, including `guides_storage_test.dart`).

### Keylogger Report
A session log file exists at `setup/keylogger/Windows/logs/2026-12-31__10-18-32.log`.
Its contents were not read or accessed, in accordance with repository privacy guidelines.
The log file remains untracked and was excluded from both commits.

---

## [57c914f] - 2026-12-31 11:24:34 IST

- **Progression**: `50b7494` --> `57c914f`
- **Old Commit Hash**: `50b7494`
- **New Commit Hash**: `57c914f`
- **Timestamp (IST)**: `2026-12-31 11:24:34 IST`
- **Commit Message**: `feat(guides): add plain-language field explanations and illustrative examples`

### Progression Summary
Added `GuideFieldExample` (`fieldLabel`, `plainExplanation`, `illustrativeExample`, `avoidMistake`) to `GuideItem` and populated sample form explanations across all 12 guides in `SampleGuides.all`.
Updated `GuidesController.filteredGuides` so instant search also matches field example labels, explanations, and examples.
Added the Sample Form & Confusing Fields section (`_FieldExampleCard`) to `GuideDetailScreen` with clearly labelled `EXAMPLE` boxes and `Avoid` tips.
Verified with `flutter analyze` (0 issues) and `flutter test` (35/35 passing).

### Keylogger Report
A session log file exists at `setup/keylogger/Windows/logs/2026-12-31__10-18-32.log`.
Its contents were not read or accessed, in accordance with repository privacy guidelines.
The log file remains untracked and was excluded from both commits.

---

## [a2cab4a] - 2026-12-31 11:19:27 IST

- **Progression**: `eda1c4c` --> `a2cab4a`
- **Old Commit Hash**: `eda1c4c`
- **New Commit Hash**: `a2cab4a`
- **Timestamp (IST)**: `2026-12-31 11:19:27 IST`
- **Commit Message**: `feat(guides): add interactive document checklist with Ready, Missing, and N/A`

### Progression Summary
Added `DocumentStatus` (`pending`, `ready`, `missing`, `notApplicable`) to `GuideItem` and per-guide document tracking methods to `GuidesController`.
Replaced the static Required Documents list in `GuideDetailScreen` with `_InteractiveDocumentChecklist` featuring live `Ready`, `Missing`, and `N/A` summary pills, Reset action, and per-document status choice pills.
Added unit and widget tests for document status toggling, counting, and resetting.
Verified with `flutter analyze` (0 issues) and `flutter test` (34/34 passing).

### Keylogger Report
A session log file exists at `setup/keylogger/Windows/logs/2026-12-31__10-18-32.log`.
Its contents were not read or accessed, in accordance with repository privacy guidelines.
The log file remains untracked and was excluded from both commits.

---

## [e3576b9] - 2026-12-31 11:16:40 IST

- **Progression**: `fdd14c4` --> `e3576b9`
- **Old Commit Hash**: `fdd14c4`
- **New Commit Hash**: `e3576b9`
- **Timestamp (IST)**: `2026-12-31 11:16:40 IST`
- **Commit Message**: `feat(guides): add interactive step-by-step progress, next actions, and explanations`

### Progression Summary
Added `GuideStep` (`title`, `explanation`, `actionHint`) to `GuideItem` and populated structured interactive steps across all 12 guides in `SampleGuides.all`.
Added per-guide step progress tracking (`toggleStep`, `completeNextStep`, `resetGuideProgress`, `progressForGuide`, `nextIncompleteStepIndex`) to `GuidesController`.
Upgraded `GuideDetailScreen` with an Application Progress card, linear progress bar, Next Action callout, interactive step cards, and completion reset.
Verified with `flutter analyze` (0 issues) and `flutter test` (33/33 passing).

### Keylogger Report
A session log file exists at `setup/keylogger/Windows/logs/2026-12-31__10-18-32.log`.
Its contents were not read or accessed, in accordance with repository privacy guidelines.
The log file remains untracked and was excluded from both commits.

---

## [4ac3a8c] - 2026-12-31 11:10:40 IST

- **Progression**: `2524731` --> `4ac3a8c`
- **Old Commit Hash**: `2524731`
- **New Commit Hash**: `4ac3a8c`
- **Timestamp (IST)**: `2026-12-31 11:10:40 IST`
- **Commit Message**: `feat(guides): add detailed guide pages with purpose, eligibility, documents, fees, links, and deadlines`

### Progression Summary
Extended `GuideItem` and `SampleGuides.all` with `purpose`, `eligibility`, `requiredDocuments`, `feeSummary`, `deadlineNote`, and `officialLinks` (`GuideOfficialLink`) for all 12 guides.
Built full-page `GuideDetailScreen` presenting Form Purpose, Fees, Deadlines, Eligibility, Required Documents, numbered Application Instructions, Official Links with clipboard copy, and AppBar bookmarking.
Wired `AppRoutes.guideDetail` into `AppRouter`, `HomeScreen`, `ExploreScreen`, and `SavedGuidesScreen`.
Verified with `flutter analyze` (0 issues) and `flutter test` (32/32 passing).

### Keylogger Report
A session log file exists at `setup/keylogger/Windows/logs/2026-12-31__10-18-32.log`.
Its contents were not read or accessed, in accordance with repository privacy guidelines.
The log file remains untracked and was excluded from both commits.

---

## [e47675c] - 2026-12-31 11:08:05 IST

- **Progression**: `05f58d2` --> `e47675c`
- **Old Commit Hash**: `05f58d2`
- **New Commit Hash**: `e47675c`
- **Timestamp (IST)**: `2026-12-31 11:08:05 IST`
- **Commit Message**: `feat(explore): add Popular, Latest, Recommended sections, filters, and sorting`

### Progression Summary
Added `isLatest`, `isRecommended`, `popularityScore`, and `publishedOrder` metadata to `GuideItem` and `SampleGuides.all`.
Added `GuideFilterTab` (`All`, `Popular`, `Latest`, `Recommended`) and `GuideSortOption` (`Recommended`, `Most Popular`, `Latest`, `Quickest Read`) to `GuidesController`.
Upgraded `ExploreScreen` with a Recommended carousel, Popular and Latest sections, category chips, filter tabs, sort menu, and clean card layouts.
Verified with `flutter analyze` (0 issues) and `flutter test` (32/32 passing).

### Keylogger Report
A session log file exists at `setup/keylogger/Windows/logs/2026-12-31__10-18-32.log`.
Its contents were not read or accessed, in accordance with repository privacy guidelines.
The log file remains untracked and was excluded from both commits.

---

## [45276b5] - 2026-12-31 11:04:38 IST

- **Progression**: `72eb806` --> `45276b5`
- **Old Commit Hash**: `72eb806`
- **New Commit Hash**: `45276b5`
- **Timestamp (IST)**: `2026-12-31 11:04:38 IST`
- **Commit Message**: `feat(search): add instant search, suggestions, recent searches, and empty states`

### Progression Summary
Added `keywords` to `GuideItem` and populated `SampleGuides.all` so `GuidesController` filters in real time across form titles, summaries, categories, keywords, and steps.
Built reusable `GuideSearchPanel` and `GuideEmptySearchState` widgets with removable recent search chips, dynamic search suggestions, and quick-pick recovery chips.
Integrated `GuideSearchPanel` and `GuideEmptySearchState` into both `HomeScreen` and `ExploreScreen`.
Verified with `flutter analyze` (0 issues) and `flutter test` (30/30 passing).

### Keylogger Report
A session log file exists at `setup/keylogger/Windows/logs/2026-12-31__10-18-32.log`.
Its contents were not read or accessed, in accordance with repository privacy guidelines.
The log file remains untracked and was excluded from both commits.

---

## [e11422c] - 2026-12-31 11:00:25 IST

- **Progression**: `c0da366` --> `e11422c`
- **Old Commit Hash**: `c0da366`
- **New Commit Hash**: `e11422c`
- **Timestamp (IST)**: `2026-12-31 11:00:25 IST`
- **Commit Message**: `feat(guides): add 6 categorized form guides with toned cards and icons`

### Progression Summary
Expanded `GuideCategory` to 6 real-world categories (`Government`, `Education`, `Employment`, `Banking`, `Certificates`, `Personal Documents`) with distinct `AppIconBadgeTone` accents and rounded icons.
Populated `SampleGuides.all` with 12 practical form guides (2 per category) covering IDs, admissions, onboarding, KYC, certificates, and personal records.
Updated `HomeScreen` to render a responsive 2/3-column category grid and updated `ExploreScreen` to use category-toned icon badges.
Verified with `flutter analyze` (0 issues) and `flutter test` (28/28 passing).

### Keylogger Report
A session log file exists at `setup/keylogger/Windows/logs/2026-12-31__10-18-32.log`.
Its contents were not read or accessed, in accordance with repository privacy guidelines.
The log file remains untracked and was excluded from both commits.

---

## [da413e5] - 2026-12-31 10:57:42 IST

- **Progression**: `6f44c6d` --> `da413e5`
- **Old Commit Hash**: `6f44c6d`
- **New Commit Hash**: `da413e5`
- **Timestamp (IST)**: `2026-12-31 10:57:42 IST`
- **Commit Message**: `feat(nav): add smooth 5-tab bottom navigation with Explore, Saved, Quiz, and Profile`

### Progression Summary
Upgraded `HomeScreen` with a smooth 5-tab `NavigationBar` (`Home`, `Explore`, `Saved`, `Quiz`, `Profile`) and `_SmoothTabStack` to preserve scroll, search, and quiz state across tab switches.
Added `ExploreScreen` and `SavedGuidesScreen` with guide bookmarking in `GuidesController`, and routed `AppRoutes.items` for quick-action access.
Added the `quiz` feature module (`QuizQuestion`, `SampleQuizQuestions`, `QuizController`, `QuizScreen`) with progress tracking and explanations.
Verified with `flutter analyze` (0 issues) and `flutter test` (28/28 passing).

### Keylogger Report
A session log file exists at `setup/keylogger/Windows/logs/2026-12-31__10-18-32.log`.
Its contents were not read or accessed, in accordance with repository privacy guidelines.
The log file remains untracked and was excluded from both commits.

---

## [36796e9] - 2026-12-31 10:52:36 IST

- **Progression**: `a941419` --> `36796e9`
- **Old Commit Hash**: `a941419`
- **New Commit Hash**: `36796e9`
- **Timestamp (IST)**: `2026-12-31 10:52:36 IST`
- **Commit Message**: `feat(dashboard): add greeting, search, categories, guides, and quick actions`

### Progression Summary
Added the `guides` feature module (`GuideItem`, `SampleGuides`, `GuidesController`, and `GuideDetailSheet`) with search, category filtering, and recently-viewed tracking.
Built `DashboardGreetingCard` (personalized time-of-day salutation + live item stats) and `FeaturedGuideCard`, `CategoryFilterCard`, `GuideListTileCard`, and `QuickActionChipCard`.
Updated `HomeScreen` to combine the greeting hero, search bar, quick actions, categories, featured carousel, popular list, and recently viewed guides.
Verified with `flutter analyze` (0 issues) and `flutter test` (27/27 passing).

### Keylogger Report
A session log file exists at `setup/keylogger/Windows/logs/2026-12-31__10-18-32.log`.
Its contents were not read or accessed, in accordance with repository privacy guidelines.
The log file remains untracked and was excluded from both commits.

---

## [7b3d7a2] - 2026-12-31 10:47:51 IST

- **Progression**: `09d4900` --> `7b3d7a2`
- **Old Commit Hash**: `09d4900`
- **New Commit Hash**: `7b3d7a2`
- **Timestamp (IST)**: `2026-12-31 10:47:51 IST`
- **Commit Message**: `feat(auth): add registration, guest access, error banners, and smooth transitions`

### Progression Summary
Added `RegisterScreen` with full name, email, password, confirm-password matching, and dual password visibility toggles, plus `GuestAccessScreen` with optional display name personalization.
Added `AuthErrorBanner` and enhanced `AuthController` with `register`, `errorMessage`, `clearError`, and `displayName` support, surfaced in `SettingsScreen`.
Upgraded `AppRouter` with smooth fade-and-slide `PageRouteBuilder` transitions across Splash, Onboarding, Login, Register, Guest Access, and Home.
Verified with `flutter analyze` (0 issues) and `flutter test` (24/24 passing).

### Keylogger Report
A session log file exists at `setup/keylogger/Windows/logs/2026-12-31__10-18-32.log`.
Its contents were not read or accessed, in accordance with repository privacy guidelines.
The log file remains untracked and was excluded from both commits.

---

## [5a9c5de] - 2026-12-31 10:44:39 IST

- **Progression**: `2a18370` --> `5a9c5de`
- **Old Commit Hash**: `2a18370`
- **New Commit Hash**: `5a9c5de`
- **Timestamp (IST)**: `2026-12-31 10:44:39 IST`
- **Commit Message**: `feat(onboarding): add 3-screen onboarding with illustrations, Skip, and Next`

### Progression Summary
Added the 3-screen `OnboardingScreen` explaining Formly, its workflow benefits, and how guided fields help users understand forms.
Built custom Blue, White, and Indigo illustrations (`OnboardingIllustration`), animated dot indicators, `Skip`, `Next`, and `Get Started` controls, and `OnboardingController`.
Wired first-launch routing from `SplashScreen` through `AppRoutes.onboarding` into `LoginScreen`.
Verified with `flutter analyze` (0 issues) and `flutter test` (21/21 passing).

### Keylogger Report
A session log file exists at `setup/keylogger/Windows/logs/2026-12-31__10-18-32.log`.
Its contents were not read or accessed, in accordance with repository privacy guidelines.
The log file remains untracked and was excluded from both commits.

---

## [4769b48] - 2026-12-31 10:41:38 IST

- **Progression**: `49aa01b` --> `4769b48`
- **Old Commit Hash**: `49aa01b`
- **New Commit Hash**: `4769b48`
- **Timestamp (IST)**: `2026-12-31 10:41:38 IST`
- **Commit Message**: `feat(auth): add Formly branding, splash screen, and login flow`

### Progression Summary
Added the custom `FormlyLogo` geometric emblem and `FormlyBrandHeader` lockup, and wired the brand mark into the Home AppBar.
Built `SplashScreen`, `LoginScreen`, and `AuthController` with email/password validation, password visibility toggle, guest access, trust cue, and Settings sign-out.
Updated Android light and night `launch_background.xml` drawables to match the `#F8FAFC` and `#0B1120` theme surfaces, and added `onGenerateInitialRoutes` in `FormlyApp`.
Verified with `flutter analyze` (0 issues) and `flutter test` (17/17 passing).

### Keylogger Report
A session log file exists at `setup/keylogger/Windows/logs/2026-12-31__10-18-32.log`.
Its contents were not read or accessed, in accordance with repository privacy guidelines.
The log file remains untracked and was excluded from both commits.

---

## [d3e92a4] - 2026-12-31 10:36:26 IST

- **Progression**: `0a47011` --> `d3e92a4`
- **Old Commit Hash**: `0a47011`
- **New Commit Hash**: `d3e92a4`
- **Timestamp (IST)**: `2026-12-31 10:36:26 IST`
- **Commit Message**: `feat(theme): add blue, white, and indigo design system`

### Progression Summary
Added dedicated Blue, White, and Indigo design tokens (`app_colors.dart`, `app_spacing.dart`, `app_radii.dart`, `app_shadows.dart`, and `app_typography.dart`) with accessible light and dark schemes.
Upgraded Material 3 `AppTheme`, `AppCard`, `EmptyStateView`, and `SectionHeader`, and added `AppIconBadge` for soft-tinted rounded icon containers.
Applied the updated visual system, gradient hero card, and rounded Material icons across Home, Items, and Settings screens.
Verified with `flutter analyze` (0 issues) and `flutter test` (12/12 passing).

### Keylogger Report
A session log file exists at `setup/keylogger/Windows/logs/2026-12-31__10-18-32.log`.
Its contents were not read or accessed, in accordance with repository privacy guidelines.
The log file remains untracked and was excluded from both commits.

---

## [a3aff44] - 2026-12-31 10:31:28 IST

- **Progression**: `a95a8d8` --> `a3aff44`
- **Old Commit Hash**: `a95a8d8`
- **New Commit Hash**: `a3aff44`
- **Timestamp (IST)**: `2026-12-31 10:31:28 IST`
- **Commit Message**: `feat: setup clean modular Flutter project formly_app`

### Progression Summary
Replaced the starter project in `Source-Code/` with the clean, modular Flutter project `formly_app` (`com.formly.formly_app`).
Organized `lib/` into `app/`, `core/`, `shared/widgets/`, and feature-first modules (`home`, `items`, `settings`) using built-in `ChangeNotifier`.
Added Android compatibility updates (app label `Formly`, edge-to-edge UI, `SafeArea`, keyboard-safe forms, Java 17 / Kotlin JVM 17) and strict analyzer rules.
Included unit and widget tests covering validators, controllers, navigation, item creation, and theme switching (12/12 passing, `flutter analyze` clean).

### Keylogger Report
A session log file exists at `setup/keylogger/Windows/logs/2026-12-31__10-18-32.log`.
Its contents were not read or accessed, in accordance with repository privacy guidelines.
The log file remains untracked and was excluded from both commits.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
