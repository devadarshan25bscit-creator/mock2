import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../data/guides_storage.dart';
import '../../data/sample_guides.dart';
import '../../domain/models/guide_item.dart';

enum GuideFilterTab {
  all('All'),
  popular('Popular'),
  latest('Latest'),
  recommended('Recommended');

  const GuideFilterTab(this.label);

  final String label;
}

enum GuideSortOption {
  recommended('Recommended'),
  popular('Most Popular'),
  latest('Latest'),
  quickest('Quickest Read');

  const GuideSortOption(this.label);

  final String label;
}

/// Manages instant guide search, suggestions, recent searches, category filters,
/// Explore filter/sort state, saved bookmarks, recently-viewed history,
/// interactive step progress, and document checklists with local persistence.
class GuidesController extends ChangeNotifier {
  GuidesController({
    List<GuideItem>? guides,
    GuidesStorage? storage,
    List<String>? initialRecentIds,
    Set<String>? initialSavedIds,
    List<String>? initialRecentSearches,
  })  : _guides = List<GuideItem>.unmodifiable(guides ?? SampleGuides.all),
        _storage = storage ?? InMemoryGuidesStorage() {
    final snapshot = _storage.load();
    _recentIds = List<String>.of(initialRecentIds ?? snapshot.recentIds);
    _savedIds = Set<String>.of(initialSavedIds ?? snapshot.savedIds);
    _recentSearches =
        List<String>.of(initialRecentSearches ?? snapshot.recentSearches);
    for (final entry in snapshot.completedStepsByGuide.entries) {
      _completedStepsByGuide[entry.key] = Set<int>.of(entry.value);
    }
    for (final entry in snapshot.documentStatusByGuide.entries) {
      _documentStatusByGuide[entry.key] =
          Map<int, DocumentStatus>.of(entry.value);
    }
  }

  static const List<String> defaultSuggestions = [
    'Passport',
    'Tax',
    'Scholarship',
    'KYC',
    'Loan',
    'Transcript',
    'Insurance',
  ];

  final List<GuideItem> _guides;
  final GuidesStorage _storage;
  late final int _totalStepsAvailable = _guides.fold<int>(
    0,
    (sum, guide) => sum + guide.steps.length,
  );
  late final List<String> _recentIds;
  late final Set<String> _savedIds;
  late final List<String> _recentSearches;
  final Map<String, Set<int>> _completedStepsByGuide = {};
  final Map<String, Map<int, DocumentStatus>> _documentStatusByGuide = {};

  String _searchQuery = '';
  GuideCategory? _selectedCategory;
  GuideFilterTab _filterTab = GuideFilterTab.all;
  GuideSortOption _sortOption = GuideSortOption.recommended;

  List<GuideItem>? _cachedFilteredGuides;
  List<GuideItem>? _cachedExploreGuides;
  List<GuideItem>? _cachedFeaturedGuides;
  List<GuideItem>? _cachedPopularGuides;
  List<GuideItem>? _cachedLatestGuides;
  List<GuideItem>? _cachedRecommendedGuides;
  List<GuideItem>? _cachedRecentGuides;

  void _invalidateQueryCache() {
    _cachedFilteredGuides = null;
    _cachedExploreGuides = null;
    _cachedFeaturedGuides = null;
    _cachedPopularGuides = null;
    _cachedLatestGuides = null;
    _cachedRecommendedGuides = null;
    _cachedRecentGuides = null;
  }

  String get searchQuery => _searchQuery;
  GuideCategory? get selectedCategory => _selectedCategory;
  GuideFilterTab get filterTab => _filterTab;
  GuideSortOption get sortOption => _sortOption;
  List<GuideItem> get allGuides => _guides;
  List<String> get recentSearches => List<String>.unmodifiable(_recentSearches);

  bool get hasActiveFilter =>
      _searchQuery.trim().isNotEmpty ||
      _selectedCategory != null ||
      _filterTab != GuideFilterTab.all ||
      _sortOption != GuideSortOption.recommended;

  bool isSaved(String guideId) => _savedIds.contains(guideId);

  List<GuideItem> get savedGuides =>
      _guides.where((g) => _savedIds.contains(g.id)).toList(growable: false);

  /// Guides where the user has marked checklist documents or completed steps.
  List<GuideItem> get guidesWithSavedChecklists {
    return _guides.where((g) {
      return completedStepCount(g.id) > 0 || hasAnyDocumentMarked(g.id);
    }).toList(growable: false);
  }

  /// Guides where all interactive steps have been completed.
  List<GuideItem> get completedGuides {
    return _guides.where((g) {
      return g.steps.isNotEmpty && completedStepCount(g.id) == g.steps.length;
    }).toList(growable: false);
  }

  int get totalStepsCompleted {
    var total = 0;
    for (final g in _guides) {
      total += completedStepCount(g.id);
    }
    return total;
  }

  int get totalStepsAvailable => _totalStepsAvailable;

  double get overallStepProgress {
    final available = totalStepsAvailable;
    if (available == 0) return 0;
    return totalStepsCompleted / available;
  }

  bool isStepCompleted(String guideId, int stepIndex) {
    return _completedStepsByGuide[guideId]?.contains(stepIndex) ?? false;
  }

  int completedStepCount(String guideId) {
    return _completedStepsByGuide[guideId]?.length ?? 0;
  }

  double progressForGuide(GuideItem guide) {
    if (guide.steps.isEmpty) return 0;
    return completedStepCount(guide.id) / guide.steps.length;
  }

  int? nextIncompleteStepIndex(GuideItem guide) {
    for (var i = 0; i < guide.steps.length; i++) {
      if (!isStepCompleted(guide.id, i)) return i;
    }
    return null;
  }

  void toggleStep(String guideId, int stepIndex) {
    final steps = _completedStepsByGuide.putIfAbsent(guideId, () => <int>{});
    if (!steps.add(stepIndex)) {
      steps.remove(stepIndex);
    }
    _persist();
    notifyListeners();
  }

  void completeNextStep(GuideItem guide) {
    final nextIndex = nextIncompleteStepIndex(guide);
    if (nextIndex == null) return;
    _completedStepsByGuide
        .putIfAbsent(guide.id, () => <int>{})
        .add(nextIndex);
    _persist();
    notifyListeners();
  }

  void resetGuideProgress(String guideId) {
    final steps = _completedStepsByGuide[guideId];
    if (steps == null || steps.isEmpty) return;
    steps.clear();
    _persist();
    notifyListeners();
  }

  DocumentStatus documentStatus(String guideId, int docIndex) {
    return _documentStatusByGuide[guideId]?[docIndex] ?? DocumentStatus.pending;
  }

  int countDocumentsWithStatus(GuideItem guide, DocumentStatus status) {
    var count = 0;
    for (var i = 0; i < guide.requiredDocuments.length; i++) {
      if (documentStatus(guide.id, i) == status) count++;
    }
    return count;
  }

  bool hasAnyDocumentMarked(String guideId) {
    final map = _documentStatusByGuide[guideId];
    if (map == null || map.isEmpty) return false;
    return map.values.any((s) => s != DocumentStatus.pending);
  }

  void setDocumentStatus(String guideId, int docIndex, DocumentStatus status) {
    final map = _documentStatusByGuide.putIfAbsent(
      guideId,
      () => <int, DocumentStatus>{},
    );
    final current = map[docIndex] ?? DocumentStatus.pending;
    map[docIndex] = current == status ? DocumentStatus.pending : status;
    _persist();
    notifyListeners();
  }

  void resetDocumentStatuses(String guideId) {
    final map = _documentStatusByGuide[guideId];
    if (map == null || map.isEmpty) return;
    map.clear();
    _persist();
    notifyListeners();
  }

  /// Instant search matching form name, category, keywords, summary, and steps.
  List<GuideItem> get filteredGuides {
    final cached = _cachedFilteredGuides;
    if (cached != null) return cached;

    final query = _searchQuery.trim().toLowerCase();
    final result = _guides.where((guide) {
      final matchesCategory =
          _selectedCategory == null || guide.category == _selectedCategory;
      if (!matchesCategory) return false;
      if (query.isEmpty) return true;

      return guide.title.toLowerCase().contains(query) ||
          guide.summary.toLowerCase().contains(query) ||
          guide.category.label.toLowerCase().contains(query) ||
          guide.keywords.any((k) => k.toLowerCase().contains(query)) ||
          guide.steps.any(
            (s) =>
                s.title.toLowerCase().contains(query) ||
                s.explanation.toLowerCase().contains(query),
          ) ||
          guide.fieldExamples.any(
            (f) =>
                f.fieldLabel.toLowerCase().contains(query) ||
                f.plainExplanation.toLowerCase().contains(query) ||
                f.illustrativeExample.toLowerCase().contains(query),
          );
    }).toList(growable: false);

    return _cachedFilteredGuides = List<GuideItem>.unmodifiable(result);
  }

  /// Guides filtered by [filterTab] and sorted by [sortOption] for Explore.
  List<GuideItem> get exploreGuides {
    final cached = _cachedExploreGuides;
    if (cached != null) return cached;

    final list = filteredGuides.where((guide) {
      return switch (_filterTab) {
        GuideFilterTab.all => true,
        GuideFilterTab.popular => guide.isPopular,
        GuideFilterTab.latest => guide.isLatest,
        GuideFilterTab.recommended => guide.isRecommended,
      };
    }).toList(growable: true);

    list.sort((a, b) {
      return switch (_sortOption) {
        GuideSortOption.recommended => () {
            final recCompare =
                (b.isRecommended ? 1 : 0).compareTo(a.isRecommended ? 1 : 0);
            if (recCompare != 0) return recCompare;
            return b.popularityScore.compareTo(a.popularityScore);
          }(),
        GuideSortOption.popular =>
          b.popularityScore.compareTo(a.popularityScore),
        GuideSortOption.latest => b.publishedOrder.compareTo(a.publishedOrder),
        GuideSortOption.quickest => a.readMinutes.compareTo(b.readMinutes),
      };
    });

    return _cachedExploreGuides = List<GuideItem>.unmodifiable(list);
  }

  /// Dynamic search suggestions based on the current query or popular terms.
  List<String> get searchSuggestions {
    final query = _searchQuery.trim().toLowerCase();
    if (query.isEmpty) {
      return defaultSuggestions
          .where(
            (term) => !_recentSearches.any(
              (recent) => recent.toLowerCase() == term.toLowerCase(),
            ),
          )
          .take(5)
          .toList(growable: false);
    }

    final matches = <String>{};
    for (final guide in _guides) {
      if (guide.category.label.toLowerCase().contains(query)) {
        matches.add(guide.category.label);
      }
      for (final keyword in guide.keywords) {
        if (keyword.toLowerCase().contains(query)) {
          matches.add(keyword);
        }
      }
      if (guide.title.toLowerCase().contains(query)) {
        matches.add(guide.title);
      }
      if (matches.length >= 5) break;
    }
    return matches.take(5).toList(growable: false);
  }

  List<GuideItem> get featuredGuides {
    return _cachedFeaturedGuides ??= List<GuideItem>.unmodifiable(
      filteredGuides.where((g) => g.isFeatured),
    );
  }

  List<GuideItem> get popularGuides {
    final cached = _cachedPopularGuides;
    if (cached != null) return cached;
    final list = filteredGuides.where((g) => g.isPopular).toList()
      ..sort((a, b) => b.popularityScore.compareTo(a.popularityScore));
    return _cachedPopularGuides = List<GuideItem>.unmodifiable(list);
  }

  List<GuideItem> get latestGuides {
    final cached = _cachedLatestGuides;
    if (cached != null) return cached;
    final list = filteredGuides.where((g) => g.isLatest).toList()
      ..sort((a, b) => b.publishedOrder.compareTo(a.publishedOrder));
    return _cachedLatestGuides = List<GuideItem>.unmodifiable(list);
  }

  List<GuideItem> get recommendedGuides {
    final cached = _cachedRecommendedGuides;
    if (cached != null) return cached;
    final list = filteredGuides.where((g) => g.isRecommended).toList()
      ..sort((a, b) => b.popularityScore.compareTo(a.popularityScore));
    return _cachedRecommendedGuides = List<GuideItem>.unmodifiable(list);
  }

  List<GuideItem> get recentlyViewedGuides {
    final cached = _cachedRecentGuides;
    if (cached != null) return cached;
    final byId = {for (final g in filteredGuides) g.id: g};
    return _cachedRecentGuides = List<GuideItem>.unmodifiable([
      for (final id in _recentIds)
        if (byId.containsKey(id)) byId[id]!,
    ]);
  }

  int countForCategory(GuideCategory category) {
    return _guides.where((g) => g.category == category).length;
  }

  void setSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    _invalidateQueryCache();
    notifyListeners();
  }

  void setFilterTab(GuideFilterTab tab) {
    if (_filterTab == tab) return;
    _filterTab = tab;
    _cachedExploreGuides = null;
    notifyListeners();
  }

  void setSortOption(GuideSortOption option) {
    if (_sortOption == option) return;
    _sortOption = option;
    _cachedExploreGuides = null;
    notifyListeners();
  }

  void applySearch(String query) {
    final trimmed = query.trim();
    _searchQuery = trimmed;
    _invalidateQueryCache();
    if (trimmed.isNotEmpty) {
      _recordRecentSearch(trimmed);
      _persist();
    }
    notifyListeners();
  }

  void addRecentSearch(String query) {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return;
    _recordRecentSearch(trimmed);
    _persist();
    notifyListeners();
  }

  void removeRecentSearch(String query) {
    if (_recentSearches.remove(query)) {
      _persist();
      notifyListeners();
    }
  }

  void clearRecentSearches() {
    if (_recentSearches.isEmpty) return;
    _recentSearches.clear();
    _persist();
    notifyListeners();
  }

  void _recordRecentSearch(String term) {
    _recentSearches.removeWhere(
      (existing) => existing.toLowerCase() == term.toLowerCase(),
    );
    _recentSearches.insert(0, term);
    if (_recentSearches.length > 6) {
      _recentSearches.removeLast();
    }
  }

  void toggleCategory(GuideCategory category) {
    _selectedCategory = _selectedCategory == category ? null : category;
    _invalidateQueryCache();
    notifyListeners();
  }

  void clearFilters() {
    if (!hasActiveFilter) return;
    _searchQuery = '';
    _selectedCategory = null;
    _filterTab = GuideFilterTab.all;
    _sortOption = GuideSortOption.recommended;
    _invalidateQueryCache();
    notifyListeners();
  }

  void toggleSaved(GuideItem guide) {
    if (!_savedIds.add(guide.id)) {
      _savedIds.remove(guide.id);
    }
    _persist();
    notifyListeners();
  }

  void markViewed(GuideItem guide) {
    _recentIds.remove(guide.id);
    _recentIds.insert(0, guide.id);
    if (_recentIds.length > 5) {
      _recentIds.removeLast();
    }
    _cachedRecentGuides = null;
    _persist();
    notifyListeners();
  }

  void _persist() {
    unawaited(
      _storage.save(
        GuidesSnapshot(
          savedIds: Set<String>.of(_savedIds),
          recentIds: List<String>.of(_recentIds),
          recentSearches: List<String>.of(_recentSearches),
          completedStepsByGuide: {
            for (final entry in _completedStepsByGuide.entries)
              entry.key: Set<int>.of(entry.value),
          },
          documentStatusByGuide: {
            for (final entry in _documentStatusByGuide.entries)
              entry.key: Map<int, DocumentStatus>.of(entry.value),
          },
        ),
      ),
    );
  }
}
