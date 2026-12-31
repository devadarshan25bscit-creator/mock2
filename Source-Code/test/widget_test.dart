import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:formly_app/app/app.dart';
import 'package:formly_app/app/app_dependencies.dart';
import 'package:formly_app/app/router/app_routes.dart';
import 'package:formly_app/core/constants/app_strings.dart';
import 'package:formly_app/features/auth/auth.dart';
import 'package:formly_app/features/home/home.dart';
import 'package:formly_app/features/onboarding/onboarding.dart';
import 'package:formly_app/features/settings/settings.dart';

void main() {
  testWidgets('splash transitions to onboarding on first launch', (tester) async {
    final dependencies = AppDependencies();
    addTearDown(dependencies.dispose);

    await tester.pumpWidget(FormlyApp(dependencies: dependencies));
    expect(find.text('Formly'), findsOneWidget);
    expect(find.text(AppStrings.appTagline), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1500));
    await tester.pumpAndSettle();

    expect(find.text('Structured forms, simplified'), findsOneWidget);
    expect(find.text(AppStrings.skip), findsOneWidget);
    expect(find.text(AppStrings.next), findsOneWidget);
  });

  testWidgets('splash transitions directly to login when onboarding completed',
      (tester) async {
    final dependencies = AppDependencies(
      onboardingController: OnboardingController(initiallyCompleted: true),
    );
    addTearDown(dependencies.dispose);

    await tester.pumpWidget(FormlyApp(dependencies: dependencies));
    await tester.pump(const Duration(milliseconds: 1500));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.signInTitle), findsOneWidget);
    expect(find.text(AppStrings.trustNote), findsOneWidget);
  });

  testWidgets('onboarding advances through 3 screens with Next and Get Started',
      (tester) async {
    final dependencies = AppDependencies();
    addTearDown(dependencies.dispose);

    await tester.pumpWidget(
      FormlyApp(
        dependencies: dependencies,
        initialRoute: AppRoutes.onboarding,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Structured forms, simplified'), findsOneWidget);
    await tester.tap(find.text(AppStrings.next));
    await tester.pumpAndSettle();

    expect(find.text('Faster & error-free workflows'), findsOneWidget);
    await tester.tap(find.text(AppStrings.next));
    await tester.pumpAndSettle();

    expect(find.text('Every field makes sense'), findsOneWidget);
    expect(find.text(AppStrings.skip), findsNothing);
    await tester.tap(find.text(AppStrings.getStarted));
    await tester.pumpAndSettle();

    expect(dependencies.onboardingController.hasCompleted, isTrue);
    expect(find.text(AppStrings.signInTitle), findsOneWidget);
  });

  testWidgets('onboarding Skip jumps directly to login', (tester) async {
    final dependencies = AppDependencies();
    addTearDown(dependencies.dispose);

    await tester.pumpWidget(
      FormlyApp(
        dependencies: dependencies,
        initialRoute: AppRoutes.onboarding,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text(AppStrings.skip));
    await tester.pumpAndSettle();

    expect(dependencies.onboardingController.hasCompleted, isTrue);
    expect(find.text(AppStrings.signInTitle), findsOneWidget);
  });

  testWidgets('validates login form and signs in to home', (tester) async {
    final dependencies = AppDependencies();
    addTearDown(dependencies.dispose);

    await tester.pumpWidget(
      FormlyApp(
        dependencies: dependencies,
        initialRoute: AppRoutes.login,
      ),
    );
    await tester.pumpAndSettle();

    final signInButton = find.text(AppStrings.signIn);
    await tester.ensureVisible(signInButton);
    await tester.tap(signInButton);
    await tester.pumpAndSettle();

    expect(find.text('Email is required.'), findsOneWidget);
    expect(find.text('Password is required.'), findsOneWidget);

    await tester.enterText(
      find.byType(TextFormField).first,
      'alex@formly.dev',
    );
    await tester.enterText(
      find.byType(TextFormField).last,
      'secure123',
    );
    await tester.ensureVisible(signInButton);
    await tester.tap(signInButton);
    await tester.pumpAndSettle();

    expect(find.text('FORMLY WORKSPACE'), findsOneWidget);
    expect(dependencies.authController.userEmail, 'alex@formly.dev');
  });

  testWidgets('guest access screen enters workspace and signs out from Settings',
      (tester) async {
    final dependencies = AppDependencies();
    addTearDown(dependencies.dispose);

    await tester.pumpWidget(
      FormlyApp(
        dependencies: dependencies,
        initialRoute: AppRoutes.login,
      ),
    );
    await tester.pumpAndSettle();

    final guestButton = find.text(AppStrings.continueAsGuest);
    await tester.ensureVisible(guestButton);
    await tester.pumpAndSettle();
    await tester.tap(guestButton);
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.guestTitle), findsWidgets);

    await tester.enterText(find.byType(TextFormField).first, 'Taylor');
    final enterGuestButton = find.text(AppStrings.enterGuestWorkspace);
    await tester.ensureVisible(enterGuestButton);
    await tester.pumpAndSettle();
    await tester.tap(enterGuestButton);
    await tester.pumpAndSettle();

    expect(find.text('FORMLY WORKSPACE'), findsOneWidget);

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text(AppStrings.navProfile),
      ),
    );
    await tester.pumpAndSettle();

    final profileScroll = find.descendant(
      of: find.byKey(const PageStorageKey('profile_scroll')),
      matching: find.byType(Scrollable),
    );
    await tester.scrollUntilVisible(
      find.text(AppStrings.signOut),
      200,
      scrollable: profileScroll.first,
    );
    expect(find.text('Taylor'), findsWidgets);
    await tester.ensureVisible(find.text(AppStrings.signOut));
    await tester.pumpAndSettle();
    await tester.tap(find.text(AppStrings.signOut));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.signInTitle), findsOneWidget);
  });

  testWidgets('registration validates fields and creates account',
      (tester) async {
    final dependencies = AppDependencies();
    addTearDown(dependencies.dispose);

    await tester.pumpWidget(
      FormlyApp(
        dependencies: dependencies,
        initialRoute: AppRoutes.login,
      ),
    );
    await tester.pumpAndSettle();

    final createAccountLink = find.text(AppStrings.createAccount);
    await tester.ensureVisible(createAccountLink);
    await tester.pumpAndSettle();
    await tester.tap(createAccountLink);
    await tester.pumpAndSettle();

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Alex Morgan');
    await tester.enterText(fields.at(1), 'alex@formly.dev');
    await tester.enterText(fields.at(2), 'secret123');
    await tester.enterText(fields.at(3), 'mismatch');

    final submitButton = find.text(AppStrings.createAccount);
    await tester.ensureVisible(submitButton);
    await tester.pumpAndSettle();
    await tester.tap(submitButton);
    await tester.pumpAndSettle();

    expect(find.text('Passwords do not match.'), findsOneWidget);

    await tester.enterText(fields.at(3), 'secret123');
    await tester.ensureVisible(submitButton);
    await tester.pumpAndSettle();
    await tester.tap(submitButton);
    await tester.pumpAndSettle();

    expect(find.text('FORMLY WORKSPACE'), findsOneWidget);
    expect(dependencies.authController.displayName, 'Alex Morgan');
    expect(dependencies.authController.userEmail, 'alex@formly.dev');
  });

  testWidgets('navigates across Home, Explore, Saved, Quiz, and Profile tabs',
      (tester) async {
    final dependencies = AppDependencies(
      authController: AuthController(
        initiallyAuthenticated: true,
        initialEmail: 'alex@formly.dev',
      ),
    );
    addTearDown(dependencies.dispose);

    await tester.pumpWidget(
      FormlyApp(
        dependencies: dependencies,
        initialRoute: AppRoutes.home,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('FORMLY WORKSPACE'), findsOneWidget);
    final quickActionsFinder = find.descendant(
      of: find.byKey(const PageStorageKey('dashboard_scroll')),
      matching: find.text(AppStrings.quickActions),
    );
    await tester.scrollUntilVisible(
      quickActionsFinder,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(quickActionsFinder, findsOneWidget);

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text(AppStrings.navExplore),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Passport & National ID Forms'), findsWidgets);

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text(AppStrings.navSaved),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Bookmarked Guides'), findsOneWidget);
    expect(find.text('Passport & National ID Forms'), findsWidgets);

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text(AppStrings.navQuiz),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Question 1 of 12'), findsOneWidget);

    // Filter by Eligibility topic, select & check an answer, and verify state persists.
    await tester.tap(find.text('Eligibility'));
    await tester.pumpAndSettle();
    expect(find.text('Question 1 of 3'), findsOneWidget);

    await tester.tap(find.text('A parent or legal guardian'));
    await tester.pumpAndSettle();
    final checkButton = find.text('Check Answer');
    await tester.scrollUntilVisible(
      checkButton,
      200,
      scrollable: find.descendant(
        of: find.byKey(const PageStorageKey('quiz_scroll')),
        matching: find.byType(Scrollable),
      ).first,
    );
    await tester.ensureVisible(checkButton);
    await tester.pumpAndSettle();
    await tester.tap(checkButton);
    await tester.pumpAndSettle();
    expect(
      find.textContaining('require parent or legal guardian consent'),
      findsOneWidget,
    );

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text(AppStrings.navProfile),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Personal Dashboard'), findsOneWidget);
    expect(find.text('Learning Progress'), findsOneWidget);
    expect(find.text('1-Day Streak'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Achievement Badges'),
      200,
      scrollable: find
          .descendant(
            of: find.byKey(const PageStorageKey('profile_scroll')),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    expect(find.text('Achievement Badges'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text(AppStrings.themeModeLabel),
      200,
      scrollable: find
          .descendant(
            of: find.byKey(const PageStorageKey('profile_scroll')),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    expect(find.text(AppStrings.themeModeLabel), findsOneWidget);

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text(AppStrings.navQuiz),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.check_circle_rounded), findsWidgets);
  });

  testWidgets('validates and creates a new item via form screen', (tester) async {
    final dependencies = AppDependencies(
      authController: AuthController(initiallyAuthenticated: true),
    );
    addTearDown(dependencies.dispose);

    await tester.pumpWidget(
      FormlyApp(
        dependencies: dependencies,
        initialRoute: AppRoutes.home,
      ),
    );
    await tester.pumpAndSettle();

    final createButton = find.descendant(
      of: find.byKey(const PageStorageKey('dashboard_scroll')),
      matching: find.text(AppStrings.createItem),
    );
    await tester.scrollUntilVisible(
      createButton,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(createButton);
    await tester.pumpAndSettle();
    await tester.tap(createButton);
    await tester.pumpAndSettle();

    final saveButton = find.text(AppStrings.save);
    await tester.ensureVisible(saveButton);
    await tester.pumpAndSettle();
    await tester.tap(saveButton);
    await tester.pumpAndSettle();
    expect(find.text('Title is required.'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).first, 'Build MVP');
    await tester.enterText(
      find.byType(TextFormField).last,
      'Create the first user workflow',
    );
    await tester.tap(saveButton);
    await tester.pumpAndSettle();

    final viewItemsButton = find.text(AppStrings.viewItems);
    await tester.ensureVisible(viewItemsButton);
    await tester.pumpAndSettle();
    await tester.tap(viewItemsButton);
    await tester.pumpAndSettle();
    expect(find.text('Build MVP'), findsOneWidget);
  });

  testWidgets('dashboard filters guides by search and opens detailed guide page',
      (tester) async {
    final dependencies = AppDependencies(
      authController: AuthController(
        initiallyAuthenticated: true,
        initialDisplayName: 'Alex',
      ),
    );
    addTearDown(dependencies.dispose);

    await tester.pumpWidget(
      FormlyApp(
        dependencies: dependencies,
        initialRoute: AppRoutes.home,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('Alex'), findsWidgets);

    await tester.enterText(find.byType(TextFormField).first, 'KYC');
    await tester.pumpAndSettle();

    final guideFinder = find.descendant(
      of: find.byType(FeaturedGuideCard),
      matching: find.text('Bank Account & KYC Forms'),
    );
    await tester.scrollUntilVisible(
      guideFinder,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(guideFinder.first);
    await tester.pumpAndSettle();
    await tester.tap(guideFinder.first);
    await tester.pumpAndSettle();

    expect(find.text('Application Progress'), findsOneWidget);
    expect(find.text('0 of 3 steps completed'), findsOneWidget);
    expect(find.text('Complete Step 1'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Complete Step 1'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Complete Step 1'));
    await tester.pumpAndSettle();

    expect(find.text('1 of 3 steps completed'), findsOneWidget);
    expect(find.text('Complete Step 2'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Sample Form & Confusing Fields'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Sample Form & Confusing Fields'), findsOneWidget);
    expect(find.text('Nominee / Beneficiary'), findsOneWidget);
    expect(find.text('EXAMPLE'), findsWidgets);

    await tester.scrollUntilVisible(
      find.text('Form Purpose'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Form Purpose'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Required Documents'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('0 Ready'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Ready').first,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(find.text('Ready').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ready').first);
    await tester.pumpAndSettle();
    expect(find.text('1 Ready'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Official Links'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Official Links'), findsOneWidget);
  });

  testWidgets('dashboard search shows useful empty state and recovery chip',
      (tester) async {
    final dependencies = AppDependencies(
      authController: AuthController(initiallyAuthenticated: true),
    );
    addTearDown(dependencies.dispose);

    await tester.pumpWidget(
      FormlyApp(
        dependencies: dependencies,
        initialRoute: AppRoutes.home,
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).first, 'zzzzzz');
    await tester.pumpAndSettle();

    final emptyFinder = find.descendant(
      of: find.byKey(const PageStorageKey('dashboard_scroll')),
      matching: find.text('No matches for "zzzzzz"'),
    );
    await tester.scrollUntilVisible(
      emptyFinder,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    expect(emptyFinder, findsOneWidget);

    final tryChip = find.descendant(
      of: find.byKey(const PageStorageKey('dashboard_scroll')),
      matching: find.text('Try "Passport"'),
    );
    await tester.ensureVisible(tryChip);
    await tester.pumpAndSettle();
    await tester.tap(tryChip);
    await tester.pumpAndSettle();

    expect(dependencies.guidesController.searchQuery, 'Passport');
    expect(dependencies.guidesController.recentSearches.first, 'Passport');
  });

  testWidgets('explore shows Recommended, Popular, Latest and filters by tab',
      (tester) async {
    final dependencies = AppDependencies(
      authController: AuthController(initiallyAuthenticated: true),
    );
    addTearDown(dependencies.dispose);

    await tester.pumpWidget(
      FormlyApp(
        dependencies: dependencies,
        initialRoute: AppRoutes.home,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text(AppStrings.navExplore),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Recommended'), findsWidgets);
    expect(find.text('Popular'), findsWidgets);
    expect(find.text('Latest'), findsWidgets);

    final latestChip = find.descendant(
      of: find.byType(ChoiceChip),
      matching: find.text('Latest'),
    );
    await tester.tap(latestChip);
    await tester.pumpAndSettle();

    expect(find.text('4 guides'), findsOneWidget);
    final loanGuide = find.text('Loan & Credit Applications');
    await tester.scrollUntilVisible(
      loanGuide,
      200,
      scrollable: find.descendant(
        of: find.byKey(const PageStorageKey('explore_guides_list')),
        matching: find.byType(Scrollable),
      ).first,
    );
    expect(loanGuide, findsOneWidget);
  });

  testWidgets('switches theme mode from Settings', (tester) async {
    final dependencies = AppDependencies(
      authController: AuthController(initiallyAuthenticated: true),
    );
    addTearDown(dependencies.dispose);

    await tester.pumpWidget(
      FormlyApp(
        dependencies: dependencies,
        initialRoute: AppRoutes.home,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text(AppStrings.navProfile),
      ),
    );
    await tester.pumpAndSettle();

    final darkButton = find.text(AppStrings.themeDark);
    await tester.scrollUntilVisible(
      darkButton,
      200,
      scrollable: find
          .descendant(
            of: find.byKey(const PageStorageKey('profile_scroll')),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await tester.tap(darkButton);
    await tester.pumpAndSettle();

    expect(dependencies.themeController.themeMode, ThemeMode.dark);
  });

  testWidgets('opens Reminders & Preferences and manages notification prefs',
      (tester) async {
    final dependencies = AppDependencies(
      authController: AuthController(initiallyAuthenticated: true),
    );
    addTearDown(dependencies.dispose);

    await tester.pumpWidget(
      FormlyApp(
        dependencies: dependencies,
        initialRoute: AppRoutes.reminders,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Notification Preferences'), findsOneWidget);
    expect(find.text('Deadline Reminders'), findsOneWidget);
    expect(find.text('Incomplete Checklists'), findsOneWidget);
    expect(find.text('Saved Application Tasks'), findsOneWidget);

    await tester.tap(find.text('48h'));
    await tester.pumpAndSettle();
    expect(dependencies.remindersController.preferences.leadTimeHours, 48);

    final quickChip = find.textContaining('Review Passport');
    await tester.scrollUntilVisible(
      quickChip,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(quickChip.first);
    await tester.pumpAndSettle();
    await tester.tap(quickChip.first);
    await tester.pumpAndSettle();

    expect(dependencies.remindersController.activeCount, 1);
  });

  testWidgets('completes topic quiz and shows animated summary & retry options',
      (tester) async {
    final dependencies = AppDependencies(
      authController: AuthController(initiallyAuthenticated: true),
    );
    addTearDown(dependencies.dispose);

    await tester.pumpWidget(
      FormlyApp(
        dependencies: dependencies,
        initialRoute: AppRoutes.home,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text(AppStrings.navQuiz),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(
      find.descendant(
        of: find.byType(ChoiceChip),
        matching: find.text('Forms'),
      ),
    );
    await tester.pumpAndSettle();

    final quizScrollable = find.descendant(
      of: find.byKey(const PageStorageKey('quiz_scroll')),
      matching: find.byType(Scrollable),
    );

    // Q1: correct (option 0)
    await tester.tap(find.text('So labels remain visible even while typing'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Next Question'),
      200,
      scrollable: quizScrollable.first,
    );
    await tester.tap(find.text('Next Question'));
    await tester.pumpAndSettle();

    // Q2: correct (option 1)
    await tester.scrollUntilVisible(
      find.text('Your family or last name'),
      -200,
      scrollable: quizScrollable.first,
    );
    await tester.tap(find.text('Your family or last name'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Next Question'),
      200,
      scrollable: quizScrollable.first,
    );
    await tester.tap(find.text('Next Question'));
    await tester.pumpAndSettle();

    // Q3: wrong (option 1)
    await tester.scrollUntilVisible(
      find.text('Net is always higher than Gross'),
      -200,
      scrollable: quizScrollable.first,
    );
    await tester.tap(find.text('Net is always higher than Gross'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Finish Quiz'),
      200,
      scrollable: quizScrollable.first,
    );
    await tester.tap(find.text('Finish Quiz'));
    await tester.pumpAndSettle();

    expect(find.text('67%'), findsWidgets);
    expect(find.text('2 Correct'), findsOneWidget);
    expect(find.text('1 Missed'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Performance Summary'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('Performance Summary'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Retry Missed (1)'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.ensureVisible(find.text('Retry Missed (1)'));
    await tester.pumpAndSettle();
    expect(find.text('Retry Quiz'), findsOneWidget);
    expect(find.text('Retry Missed (1)'), findsOneWidget);

    await tester.tap(find.text('Retry Missed (1)'));
    await tester.pumpAndSettle();
    expect(find.text('Question 1 of 1'), findsOneWidget);
  });

  testWidgets('Formly Assistant answers suggested questions with verified guide',
      (tester) async {
    final dependencies = AppDependencies(
      authController: AuthController(initiallyAuthenticated: true),
    );
    addTearDown(dependencies.dispose);

    await tester.pumpWidget(
      FormlyApp(
        dependencies: dependencies,
        initialRoute: AppRoutes.assistant,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Formly Assistant'), findsWidgets);

    final suggestion = find.text('What documents do I need for a passport?');
    await tester.ensureVisible(suggestion);
    await tester.pumpAndSettle();
    await tester.tap(suggestion);
    await tester.pumpAndSettle();

    expect(find.text('Verified Guide Sources'), findsOneWidget);
    expect(find.text('Passport & National ID Forms'), findsOneWidget);
  });

  testWidgets(
      'Profile Management supports editing details, language, layout, theme, and notifications',
      (tester) async {
    final dependencies = AppDependencies(
      authController: AuthController(
        initiallyAuthenticated: true,
        initialEmail: 'alex@example.com',
        initialDisplayName: 'Alex',
      ),
    );
    addTearDown(dependencies.dispose);

    await tester.pumpWidget(
      FormlyApp(
        dependencies: dependencies,
        initialRoute: AppRoutes.home,
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text(AppStrings.navProfile),
      ),
    );
    await tester.pumpAndSettle();

    // Edit profile details via modal sheet.
    await tester.tap(find.byKey(const ValueKey('edit_profile_button')));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const ValueKey('edit_profile_name_field')),
      'Alex Rivera',
    );
    await tester.enterText(
      find.byKey(const ValueKey('edit_profile_location_field')),
      'Mumbai',
    );
    await tester.tap(find.byKey(const ValueKey('edit_profile_save_button')));
    await tester.pumpAndSettle();

    expect(find.text('Alex Rivera'), findsWidgets);
    expect(find.text('Mumbai'), findsOneWidget);

    final profileScroll = find
        .descendant(
          of: find.byKey(const PageStorageKey('profile_scroll')),
          matching: find.byType(Scrollable),
        )
        .first;

    // Switch layout mode to Compact.
    await tester.scrollUntilVisible(
      find.text('Compact'),
      200,
      scrollable: profileScroll,
    );
    await tester.ensureVisible(find.text('Compact'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Compact'));
    await tester.pumpAndSettle();
    expect(dependencies.profileController.isCompactLayout, isTrue);

    // Switch language to Hindi.
    await tester.ensureVisible(find.byKey(const ValueKey('language_dropdown')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('language_dropdown')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Hindi (हिन्दी)').last);
    await tester.pumpAndSettle();
    expect(dependencies.profileController.language, AppLanguage.hindi);

    // Toggle notification settings inline.
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('profile_notifications_switch')),
      200,
      scrollable: profileScroll,
    );
    await tester.ensureVisible(
      find.byKey(const ValueKey('profile_notifications_switch')),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('profile_notifications_switch')));
    await tester.pumpAndSettle();
    expect(
      dependencies.remindersController.preferences.notificationsEnabled,
      isFalse,
    );
  });
}
