import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../domain/models/guide_item.dart';

/// Serializable snapshot of a user's guide bookmarks, checklists,
/// recently viewed guides, and recent search terms.
class GuidesSnapshot {
  const GuidesSnapshot({
    this.savedIds = const {'g1'},
    this.recentIds = const ['g1', 'g7'],
    this.recentSearches = const ['Passport', 'KYC'],
    this.completedStepsByGuide = const {},
    this.documentStatusByGuide = const {},
  });

  final Set<String> savedIds;
  final List<String> recentIds;
  final List<String> recentSearches;
  final Map<String, Set<int>> completedStepsByGuide;
  final Map<String, Map<int, DocumentStatus>> documentStatusByGuide;

  Map<String, dynamic> toJson() {
    return {
      'savedIds': savedIds.toList(growable: false),
      'recentIds': recentIds,
      'recentSearches': recentSearches,
      'completedStepsByGuide': {
        for (final entry in completedStepsByGuide.entries)
          entry.key: entry.value.toList(growable: false),
      },
      'documentStatusByGuide': {
        for (final entry in documentStatusByGuide.entries)
          entry.key: {
            for (final doc in entry.value.entries)
              doc.key.toString(): doc.value.name,
          },
      },
    };
  }

  factory GuidesSnapshot.fromJson(Map<String, dynamic> json) {
    final savedRaw = json['savedIds'];
    final recentRaw = json['recentIds'];
    final searchesRaw = json['recentSearches'];
    final stepsRaw = json['completedStepsByGuide'];
    final docsRaw = json['documentStatusByGuide'];

    final savedIds = savedRaw is List
        ? savedRaw.whereType<String>().toSet()
        : const {'g1'};
    final recentIds = recentRaw is List
        ? recentRaw.whereType<String>().toList(growable: false)
        : const ['g1', 'g7'];
    final recentSearches = searchesRaw is List
        ? searchesRaw.whereType<String>().toList(growable: false)
        : const ['Passport', 'KYC'];

    final completedSteps = <String, Set<int>>{};
    if (stepsRaw is Map) {
      for (final entry in stepsRaw.entries) {
        final key = entry.key;
        final value = entry.value;
        if (key is String && value is List) {
          completedSteps[key] = value.whereType<int>().toSet();
        }
      }
    }

    final documentStatuses = <String, Map<int, DocumentStatus>>{};
    if (docsRaw is Map) {
      for (final entry in docsRaw.entries) {
        final guideId = entry.key;
        final docMap = entry.value;
        if (guideId is String && docMap is Map) {
          final parsed = <int, DocumentStatus>{};
          for (final docEntry in docMap.entries) {
            final index = int.tryParse(docEntry.key.toString());
            final statusName = docEntry.value;
            if (index != null && statusName is String) {
              parsed[index] = DocumentStatus.values.firstWhere(
                (s) => s.name == statusName,
                orElse: () => DocumentStatus.pending,
              );
            }
          }
          if (parsed.isNotEmpty) {
            documentStatuses[guideId] = parsed;
          }
        }
      }
    }

    return GuidesSnapshot(
      savedIds: savedIds,
      recentIds: recentIds,
      recentSearches: recentSearches,
      completedStepsByGuide: completedSteps,
      documentStatusByGuide: documentStatuses,
    );
  }
}

/// Persistence contract for [GuidesSnapshot].
abstract interface class GuidesStorage {
  GuidesSnapshot load();
  Future<void> save(GuidesSnapshot snapshot);
}

/// In-memory [GuidesStorage] ideal for unit and widget tests.
class InMemoryGuidesStorage implements GuidesStorage {
  InMemoryGuidesStorage([GuidesSnapshot? initial])
      : _snapshot = initial ?? const GuidesSnapshot();

  GuidesSnapshot _snapshot;

  @override
  GuidesSnapshot load() => _snapshot;

  @override
  Future<void> save(GuidesSnapshot snapshot) async {
    _snapshot = snapshot;
  }
}

/// Local device persistence backed by [SharedPreferences].
class SharedPreferencesGuidesStorage implements GuidesStorage {
  SharedPreferencesGuidesStorage(this._preferences);

  static const String storageKey = 'formly_guides_state_v1';

  final SharedPreferences _preferences;

  @override
  GuidesSnapshot load() {
    final raw = _preferences.getString(storageKey);
    if (raw == null || raw.isEmpty) {
      return const GuidesSnapshot();
    }
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        return GuidesSnapshot.fromJson(decoded);
      }
    } catch (_) {
      // Fall back to defaults if stored JSON is corrupted.
    }
    return const GuidesSnapshot();
  }

  @override
  Future<void> save(GuidesSnapshot snapshot) async {
    await _preferences.setString(storageKey, jsonEncode(snapshot.toJson()));
  }
}
