import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../domain/models/reminder_models.dart';

class RemindersSnapshot {
  const RemindersSnapshot({
    this.reminders = const [],
    this.preferences = const NotificationPreferences(),
  });

  final List<ReminderItem> reminders;
  final NotificationPreferences preferences;

  Map<String, dynamic> toJson() {
    return {
      'reminders': [for (final r in reminders) r.toJson()],
      'preferences': preferences.toJson(),
    };
  }

  factory RemindersSnapshot.fromJson(Map<String, dynamic> json) {
    final rawList = json['reminders'];
    final rawPrefs = json['preferences'];

    final reminders = <ReminderItem>[];
    if (rawList is List) {
      for (final item in rawList) {
        if (item is Map<String, dynamic>) {
          reminders.add(ReminderItem.fromJson(item));
        }
      }
    }

    final preferences = rawPrefs is Map<String, dynamic>
        ? NotificationPreferences.fromJson(rawPrefs)
        : const NotificationPreferences();

    return RemindersSnapshot(
      reminders: reminders,
      preferences: preferences,
    );
  }
}

abstract interface class RemindersStorage {
  RemindersSnapshot load();
  Future<void> save(RemindersSnapshot snapshot);
}

class InMemoryRemindersStorage implements RemindersStorage {
  InMemoryRemindersStorage([RemindersSnapshot? initial])
      : _snapshot = initial ?? const RemindersSnapshot();

  RemindersSnapshot _snapshot;

  @override
  RemindersSnapshot load() => _snapshot;

  @override
  Future<void> save(RemindersSnapshot snapshot) async {
    _snapshot = snapshot;
  }
}

class SharedPreferencesRemindersStorage implements RemindersStorage {
  SharedPreferencesRemindersStorage(this._preferences);

  static const String storageKey = 'formly_reminders_state_v1';

  final SharedPreferences _preferences;

  @override
  RemindersSnapshot load() {
    final raw = _preferences.getString(storageKey);
    if (raw == null || raw.isEmpty) {
      return const RemindersSnapshot();
    }
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        return RemindersSnapshot.fromJson(decoded);
      }
    } catch (_) {
      // Fall back to defaults if stored JSON is invalid.
    }
    return const RemindersSnapshot();
  }

  @override
  Future<void> save(RemindersSnapshot snapshot) async {
    await _preferences.setString(storageKey, jsonEncode(snapshot.toJson()));
  }
}
