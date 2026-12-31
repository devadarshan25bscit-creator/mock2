/// Centralized user-facing text constants.
///
/// Replace or back this class with `flutter_localizations` / ARB files
/// when adding multi-language support.
abstract final class AppStrings {
  // Brand & Auth
  static const String appTagline = 'Structured workflows, built to scale.';
  static const String skip = 'Skip';
  static const String next = 'Next';
  static const String getStarted = 'Get Started';
  static const String replayOnboarding = 'Replay Onboarding';
  static const String signInTitle = 'Welcome back';
  static const String signInSubtitle =
      'Sign in to access your Formly workspace.';
  static const String registerTitle = 'Create account';
  static const String registerSubtitle =
      'Set up your Formly workspace in seconds.';
  static const String guestTitle = 'Guest Access';
  static const String guestSubtitle =
      'Explore Formly instantly with no account required.';
  static const String fullNameLabel = 'Full name';
  static const String fullNameHint = 'Alex Morgan';
  static const String emailLabel = 'Email address';
  static const String emailHint = 'you@company.com';
  static const String passwordLabel = 'Password';
  static const String passwordHint = 'Minimum 6 characters';
  static const String confirmPasswordLabel = 'Confirm password';
  static const String confirmPasswordHint = 'Re-enter your password';
  static const String guestNameLabel = 'Display name (optional)';
  static const String guestNameHint = 'Guest';
  static const String signIn = 'Sign In';
  static const String createAccount = 'Create Account';
  static const String continueAsGuest = 'Continue as Guest';
  static const String enterGuestWorkspace = 'Enter Guest Workspace';
  static const String noAccountPrompt = 'New to Formly?';
  static const String hasAccountPrompt = 'Already have an account?';
  static const String signOut = 'Sign Out';
  static const String accountSection = 'Account';
  static const String guestAccount = 'Guest workspace';
  static const String trustNote =
      'Private by design — your session stays local on this device.';

  // Navigation
  static const String navHome = 'Home';
  static const String navExplore = 'Explore';
  static const String navSaved = 'Saved';
  static const String navQuiz = 'Quiz';
  static const String navProfile = 'Profile';
  static const String navItems = 'Items';
  static const String navSettings = 'Settings';
  static const String exploreTitle = 'Explore';
  static const String savedTitle = 'Saved';
  static const String quizTitle = 'Quiz';
  static const String profileTitle = 'Profile';

  // Home
  static const String welcomeTitle = 'Welcome to Formly';
  static const String welcomeSubtitle =
      'A clean, modular Flutter starter built for scale and Android compatibility.';
  static const String quickOverview = 'Quick Overview';
  static const String totalItems = 'Total Items';
  static const String completedItems = 'Completed';
  static const String activeItems = 'Active';
  static const String architectureHighlights = 'Architecture Highlights';
  static const String quickActions = 'Quick Actions';
  static const String viewItems = 'Browse Items';
  static const String createItem = 'New Item';

  // Items
  static const String itemsTitle = 'Items';
  static const String searchHint = 'Search items...';
  static const String noItemsTitle = 'No items yet';
  static const String noItemsSubtitle =
      'Tap the button below to create your first item.';
  static const String noSearchResultsTitle = 'No matching items';
  static const String noSearchResultsSubtitle =
      'Try adjusting your search query or clearing the filter.';
  static const String createItemTitle = 'Create Item';
  static const String editItemTitle = 'Edit Item';
  static const String titleLabel = 'Title';
  static const String titleHint = 'Enter a concise title';
  static const String descriptionLabel = 'Description';
  static const String descriptionHint = 'Add optional notes or details';
  static const String save = 'Save';
  static const String cancel = 'Cancel';
  static const String delete = 'Delete';
  static const String itemCreated = 'Item created';
  static const String itemUpdated = 'Item updated';
  static const String itemDeleted = 'Item deleted';
  static const String clearSearch = 'Clear';

  // Settings
  static const String settingsTitle = 'Settings';
  static const String appearanceSection = 'Appearance';
  static const String themeModeLabel = 'Theme Mode';
  static const String themeSystem = 'System';
  static const String themeLight = 'Light';
  static const String themeDark = 'Dark';
  static const String aboutSection = 'About';
  static const String versionLabel = 'Version';
  static const String platformLabel = 'Platform';
  static const String architectureLabel = 'Architecture';
  static const String architectureValue = 'Feature-first + ChangeNotifier';

  // Errors
  static const String genericError = 'Something went wrong. Please try again.';
  static const String routeNotFound = 'Page not found';
  static const String retry = 'Retry';
}
