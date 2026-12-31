import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class RewardsSnapshot {
  const RewardsSnapshot({
    this.streakDays = 1,
    this.lastActiveDayKey,
    this.claimedMilestoneIds = const {},
  });

  final int streakDays;
  final String? lastActiveDayKey;
  final Set<String> claimedMilestoneIds;

  Map<String, dynamic> toJson() {
    return {
      'streakDays': streakDays,
      'lastActiveDayKey': lastActiveDayKey,
      'claimedMilestoneIds': claimedMilestoneIds.toList(growable: false),
    };
  }

  factory RewardsSnapshot.fromJson(Map<String, dynamic> json) {
    final claimedRaw = json['claimedMilestoneIds'];
    return RewardsSnapshot(
      streakDays: (json['streakDays'] as int?) ?? 1,
      lastActiveDayKey: json['lastActiveDayKey'] as String?,
      claimedMilestoneIds: claimedRaw is List
          ? claimedRaw.whereType<String>().toSet()
          : const {},
    );
  }
}

abstract interface class RewardsStorage {
  RewardsSnapshot load();
  Future<void> save(RewardsSnapshot snapshot);
}

class InMemoryRewardsStorage implements RewardsStorage {
  InMemoryRewardsStorage([RewardsSnapshot? initial])
      : _snapshot = initial ?? const RewardsSnapshot();

  RewardsSnapshot _snapshot;

  @override
  RewardsSnapshot load() => _snapshot;

  @override
  Future<void> save(RewardsSnapshot snapshot) async {
    _snapshot = snapshot;
  }
}

class SharedPreferencesRewardsStorage implements RewardsStorage {
  SharedPreferencesRewardsStorage(this._preferences);

  static const String storageKey = 'formly_rewards_state_v1';

  final SharedPreferences _preferences;

  @override
  RewardsSnapshot load() {
    final raw = _preferences.getString(storageKey);
    if (raw == null || raw.isEmpty) {
      return const RewardsSnapshot();
    }
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        return RewardsSnapshot.fromJson(decoded);
      }
    } catch (_) {
      // Fall back to defaults if stored JSON is invalid.
    }
    return const RewardsSnapshot();
  }

  @override
  Future<void> save(RewardsSnapshot snapshot) async {
    await _preferences.setString(storageKey, jsonEncode(snapshot.toJson()));
  }
}
