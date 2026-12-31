# Formly (`formly_app`)

A clean, modular Flutter starter application designed with **feature-first architecture**, **reusable Material 3 widgets**, **built-in `ChangeNotifier` state management** (no external state-management packages required), and full **Android compatibility**.

## Architecture

The codebase separates concerns into clear layers so new features can be added without tangling existing code:

```text
lib/
├── main.dart                           # Entry point & edge-to-edge Android system UI setup
├── app/
│   ├── app.dart                        # Root MaterialApp, themes, and routing
│   ├── app_dependencies.dart           # Composition root (repositories & controllers)
│   └── router/
│       ├── app_routes.dart             # Named route constants
│       └── app_router.dart             # Centralized route generator
├── core/
│   ├── constants/                      # Spacing, radii, breakpoints, and copy strings
│   ├── errors/                         # Typed domain/data exceptions
│   ├── extensions/                     # BuildContext helpers (theme, snackbar, size)
│   ├── theme/                          # Material 3 colors, typography, light & dark themes
│   └── utils/                          # Pure reusable validators
├── shared/
│   └── widgets/                        # Reusable UI primitives (AppButton, AppCard, AppScaffold, etc.)
└── features/
    ├── home/                           # Bottom-navigation shell & overview dashboard
    ├── items/                          # Reference CRUD module (data / domain / presentation)
    └── settings/                       # Theme switcher & app metadata
```

### Dependency Rules
- `features/*` may depend on `core/*` and `shared/*`.
- `domain/` layers contain pure Dart models and repository interfaces (no Flutter UI imports).
- Swap `InMemoryItemRepository` in `lib/app/app_dependencies.dart` when adding persistence (SQLite, SharedPreferences, REST, etc.).

## Adding a New Feature

1. Create `lib/features/<feature_name>/` with `data/`, `domain/`, `presentation/`, and a barrel `<feature_name>.dart`.
2. Register dependencies in `lib/app/app_dependencies.dart`.
3. Add route constants in `lib/app/router/app_routes.dart` and route handling in `lib/app/router/app_router.dart`.
4. Add unit and widget tests under `test/features/<feature_name>/`.

## Getting Started

```powershell
cd formly_app
flutter pub get
flutter analyze
flutter test
```

### Run on Android / Web

```powershell
flutter run                    # Connected Android device or emulator
flutter build apk --release    # Release APK
flutter run -d chrome          # Quick web preview
```

## Android Compatibility

- Package / namespace: `com.formly.formly_app`
- App label: `Formly` (`android/app/src/main/AndroidManifest.xml`)
- Gradle Kotlin DSL with Java 17 / Kotlin JVM 17 target
- `compileSdk`, `minSdk`, and `targetSdk` delegated to Flutter SDK defaults
- Edge-to-edge rendering (`SystemUiMode.edgeToEdge`), `SafeArea`, and `windowSoftInputMode="adjustResize"` for keyboard-safe forms
