import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../data/reminders_storage.dart';
import '../../domain/models/reminder_models.dart';

/// Manages optional reminders and notification preferences with local persistence.
class RemindersController extends ChangeNotifier {
  RemindersController({
    RemindersStorage? storage,
  }) : _storage = storage ?? InMemoryRemindersStorage() {
    final snapshot = _storage.load();
    _reminders = List<ReminderItem>.of(snapshot.reminders);
    _preferences = snapshot.preferences;
  }

  final RemindersStorage _storage;
  late final List<ReminderItem> _reminders;
  late NotificationPreferences _preferences;
  int _nextId = 100;

  List<ReminderItem> get reminders => List<ReminderItem>.unmodifiable(_reminders);
  NotificationPreferences get preferences => _preferences;

  List<ReminderItem> get activeReminders => _reminders
      .where((r) => !r.isCompleted && _preferences.isKindEnabled(r.kind))
      .toList(growable: false);

  int get activeCount => activeReminders.length;

  void addReminder({
    required String title,
    required ReminderKind kind,
    required DateTime dueAt,
    String subtitle = '',
    String? guideId,
  }) {
    final trimmed = title.trim();
    if (trimmed.isEmpty) return;

    _reminders.insert(
      0,
      ReminderItem(
        id: 'rem_${_nextId++}_${DateTime.now().microsecondsSinceEpoch}',
        title: trimmed,
        subtitle: subtitle.trim(),
        kind: kind,
        dueAt: dueAt,
        guideId: guideId,
      ),
    );
    _persist();
    notifyListeners();
  }

  void toggleCompleted(String id) {
    final index = _reminders.indexWhere((r) => r.id == id);
    if (index == -1) return;
    final current = _reminders[index];
    _reminders[index] = current.copyWith(isCompleted: !current.isCompleted);
    _persist();
    notifyListeners();
  }

  void deleteReminder(String id) {
    _reminders.removeWhere((r) => r.id == id);
    _persist();
    notifyListeners();
  }

  void setNotificationsEnabled(bool enabled) {
    if (_preferences.notificationsEnabled == enabled) return;
    _preferences = _preferences.copyWith(notificationsEnabled: enabled);
    _persist();
    notifyListeners();
  }

  void setDeadlineReminders(bool enabled) {
    if (_preferences.deadlineReminders == enabled) return;
    _preferences = _preferences.copyWith(deadlineReminders: enabled);
    _persist();
    notifyListeners();
  }

  void setChecklistReminders(bool enabled) {
    if (_preferences.checklistReminders == enabled) return;
    _preferences = _preferences.copyWith(checklistReminders: enabled);
    _persist();
    notifyListeners();
  }

  void setSavedTaskReminders(bool enabled) {
    if (_preferences.savedTaskReminders == enabled) return;
    _preferences = _preferences.copyWith(savedTaskReminders: enabled);
    _persist();
    notifyListeners();
  }

  void setLeadTimeHours(int hours) {
    if (_preferences.leadTimeHours == hours) return;
    _preferences = _preferences.copyWith(leadTimeHours: hours);
    _persist();
    notifyListeners();
  }

  void _persist() {
    unawaited(
      _storage.save(
        RemindersSnapshot(
          reminders: List<ReminderItem>.of(_reminders),
          preferences: _preferences,
        ),
      ),
    );
  }
}
