import 'package:flutter/material.dart';

enum ReminderKind {
  deadline('Deadline', Icons.event_available_rounded),
  checklist('Incomplete Checklist', Icons.checklist_rounded),
  savedTask('Saved Task', Icons.bookmark_rounded);

  const ReminderKind(this.label, this.icon);

  final String label;
  final IconData icon;
}

/// Optional user-configured reminder for deadlines, checklists, or saved tasks.
class ReminderItem {
  const ReminderItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.kind,
    required this.dueAt,
    this.guideId,
    this.isCompleted = false,
  });

  final String id;
  final String title;
  final String subtitle;
  final ReminderKind kind;
  final DateTime dueAt;
  final String? guideId;
  final bool isCompleted;

  ReminderItem copyWith({
    String? id,
    String? title,
    String? subtitle,
    ReminderKind? kind,
    DateTime? dueAt,
    String? guideId,
    bool? isCompleted,
  }) {
    return ReminderItem(
      id: id ?? this.id,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      kind: kind ?? this.kind,
      dueAt: dueAt ?? this.dueAt,
      guideId: guideId ?? this.guideId,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'subtitle': subtitle,
      'kind': kind.name,
      'dueAt': dueAt.toIso8601String(),
      'guideId': guideId,
      'isCompleted': isCompleted,
    };
  }

  factory ReminderItem.fromJson(Map<String, dynamic> json) {
    final kindName = json['kind'] as String?;
    final dueRaw = json['dueAt'] as String?;

    return ReminderItem(
      id: (json['id'] as String?) ?? '',
      title: (json['title'] as String?) ?? '',
      subtitle: (json['subtitle'] as String?) ?? '',
      kind: ReminderKind.values.firstWhere(
        (k) => k.name == kindName,
        orElse: () => ReminderKind.deadline,
      ),
      dueAt: DateTime.tryParse(dueRaw ?? '') ?? DateTime.now(),
      guideId: json['guideId'] as String?,
      isCompleted: (json['isCompleted'] as bool?) ?? false,
    );
  }
}

/// User preferences controlling optional deadline, checklist, and task alerts.
class NotificationPreferences {
  const NotificationPreferences({
    this.notificationsEnabled = true,
    this.deadlineReminders = true,
    this.checklistReminders = true,
    this.savedTaskReminders = true,
    this.leadTimeHours = 24,
  });

  final bool notificationsEnabled;
  final bool deadlineReminders;
  final bool checklistReminders;
  final bool savedTaskReminders;
  final int leadTimeHours;

  bool isKindEnabled(ReminderKind kind) {
    if (!notificationsEnabled) return false;
    return switch (kind) {
      ReminderKind.deadline => deadlineReminders,
      ReminderKind.checklist => checklistReminders,
      ReminderKind.savedTask => savedTaskReminders,
    };
  }

  NotificationPreferences copyWith({
    bool? notificationsEnabled,
    bool? deadlineReminders,
    bool? checklistReminders,
    bool? savedTaskReminders,
    int? leadTimeHours,
  }) {
    return NotificationPreferences(
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      deadlineReminders: deadlineReminders ?? this.deadlineReminders,
      checklistReminders: checklistReminders ?? this.checklistReminders,
      savedTaskReminders: savedTaskReminders ?? this.savedTaskReminders,
      leadTimeHours: leadTimeHours ?? this.leadTimeHours,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'notificationsEnabled': notificationsEnabled,
      'deadlineReminders': deadlineReminders,
      'checklistReminders': checklistReminders,
      'savedTaskReminders': savedTaskReminders,
      'leadTimeHours': leadTimeHours,
    };
  }

  factory NotificationPreferences.fromJson(Map<String, dynamic> json) {
    return NotificationPreferences(
      notificationsEnabled: (json['notificationsEnabled'] as bool?) ?? true,
      deadlineReminders: (json['deadlineReminders'] as bool?) ?? true,
      checklistReminders: (json['checklistReminders'] as bool?) ?? true,
      savedTaskReminders: (json['savedTaskReminders'] as bool?) ?? true,
      leadTimeHours: (json['leadTimeHours'] as int?) ?? 24,
    );
  }
}
