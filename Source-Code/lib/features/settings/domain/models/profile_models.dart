/// Supported interface and guide explanation languages in Formly.
enum AppLanguage {
  english('English', 'English', 'en'),
  hindi('Hindi', 'हिन्दी', 'hi'),
  spanish('Spanish', 'Español', 'es'),
  french('French', 'Français', 'fr'),
  tamil('Tamil', 'தமிழ்', 'ta');

  const AppLanguage(this.label, this.nativeLabel, this.code);

  final String label;
  final String nativeLabel;
  final String code;

  static AppLanguage fromCode(String? code) {
    return AppLanguage.values.firstWhere(
      (lang) => lang.code == code,
      orElse: () => AppLanguage.english,
    );
  }
}

/// Supported visual density / layout preferences for the workspace.
enum AppLayoutMode {
  comfortable('Comfortable', 'Spacious cards & breathing room'),
  compact('Compact', 'Dense layout showing more at once');

  const AppLayoutMode(this.label, this.description);

  final String label;
  final String description;

  static AppLayoutMode fromName(String? value) {
    return AppLayoutMode.values.firstWhere(
      (mode) => mode.name == value,
      orElse: () => AppLayoutMode.comfortable,
    );
  }
}

/// Editable user profile details and personal preferences.
class UserProfileDetails {
  const UserProfileDetails({
    this.displayName = '',
    this.email = '',
    this.phone = '',
    this.location = '',
    this.bio = '',
    this.language = AppLanguage.english,
    this.layoutMode = AppLayoutMode.comfortable,
  });

  final String displayName;
  final String email;
  final String phone;
  final String location;
  final String bio;
  final AppLanguage language;
  final AppLayoutMode layoutMode;

  UserProfileDetails copyWith({
    String? displayName,
    String? email,
    String? phone,
    String? location,
    String? bio,
    AppLanguage? language,
    AppLayoutMode? layoutMode,
  }) {
    return UserProfileDetails(
      displayName: displayName ?? this.displayName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      location: location ?? this.location,
      bio: bio ?? this.bio,
      language: language ?? this.language,
      layoutMode: layoutMode ?? this.layoutMode,
    );
  }

  Map<String, Object?> toJson() => {
        'displayName': displayName,
        'email': email,
        'phone': phone,
        'location': location,
        'bio': bio,
        'language': language.code,
        'layoutMode': layoutMode.name,
      };

  factory UserProfileDetails.fromJson(Map<String, dynamic> json) {
    return UserProfileDetails(
      displayName: (json['displayName'] as String?) ?? '',
      email: (json['email'] as String?) ?? '',
      phone: (json['phone'] as String?) ?? '',
      location: (json['location'] as String?) ?? '',
      bio: (json['bio'] as String?) ?? '',
      language: AppLanguage.fromCode(json['language'] as String?),
      layoutMode: AppLayoutMode.fromName(json['layoutMode'] as String?),
    );
  }
}
