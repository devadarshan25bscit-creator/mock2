import 'package:flutter/foundation.dart';

import '../../data/sample_guides.dart';
import '../../domain/models/guide_item.dart';

/// Manages instant guide search, suggestions, recent searches, category filters,
/// saved bookmarks, and recently-viewed history.
class GuidesController extends ChangeNotifier {
  GuidesController({
    List<GuideItem>? guides,
    List<String>? initialRecentIds,
    Set<String>? initialSavedIds,
    List<String>? initialRecentSearches,
  })  : _guides = List<GuideItem>.unmodifiable(guides ?? SampleGuides.all),
        _recentIds = List<String>.of(initialRecentIds ?? const ['g1', 'g7']),
        _savedIds = Set<String>.of(initialSavedIds ?? const {'g1'}),
        _recentSearches =
            List<String>.of(initialRecentSearches ?? const ['Passport', 'KYC']);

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
  final List<String> _recentIds;
  final Set<String> _savedIds;
  final List<String> _recentSearches;

  String _searchQuery = '';
  GuideCategory? _selectedCategory;

  String get searchQuery => _searchQuery;
  GuideCategory? get selectedCategory => _selectedCategory;
  List<GuideItem> get allGuides => _guides;
  List<String> get recentSearches => List<String>.unmodifiable(_recentSearches);

  bool get hasActiveFilter =>
      _searchQuery.trim().isNotEmpty || _selectedCategory != null;

  bool isSaved(String guideId) => _savedIds.contains(guideId);

  List<GuideItem> get savedGuides =>
      _guides.where((g) => _savedIds.contains(g.id)).toList(growable: false);

  /// Instant search matching form name, category, keywords, summary, and steps.
  List<GuideItem> get filteredGuides {
    final query = _searchQuery.trim().toLowerCase();
    return _guides.where((guide) {
      final matchesCategory =
          _selectedCategory == null || guide.category == _selectedCategory;
      if (!matchesCategory) return false;
      if (query.isEmpty) return true;

      return guide.title.toLowerCase().contains(query) ||
          guide.summary.toLowerCase().contains(query) ||
          guide.category.label.toLowerCase().contains(query) ||
          guide.keywords.any((k) => k.toLowerCase().contains(query)) ||
          guide.steps.any((s) => s.toLowerCase().contains(query));
    }).toList(growable: false);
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

  List<GuideItem> get featuredGuides =>
      filteredGuides.where((g) => g.isFeatured).toList(growable: false);

  List<GuideItem> get popularGuides =>
      filteredGuides.where((g) => g.isPopular).toList(growable: false);

  List<GuideItem> get recentlyViewedGuides {
    final byId = {for (final g in filteredGuides) g.id: g};
    return [
      for (final id in _recentIds)
        if (byId.containsKey(id)) byId[id]!,
    ];
  }

  int countForCategory(GuideCategory category) {
    return _guides.where((g) => g.category == category).length;
  }

  void setSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    notifyListeners();
  }

  void applySearch(String query) {
    final trimmed = query.trim();
    _searchQuery = trimmed;
    if (trimmed.isNotEmpty) {
      _recordRecentSearch(trimmed);
    }
    notifyListeners();
  }

  void addRecentSearch(String query) {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return;
    _recordRecentSearch(trimmed);
    notifyListeners();
  }

  void removeRecentSearch(String query) {
    if (_recentSearches.remove(query)) {
      notifyListeners();
    }
  }

  void clearRecentSearches() {
    if (_recentSearches.isEmpty) return;
    _recentSearches.clear();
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
    notifyListeners();
  }

  void clearFilters() {
    if (!hasActiveFilter) return;
    _searchQuery = '';
    _selectedCategory = null;
    notifyListeners();
  }

  void toggleSaved(GuideItem guide) {
    if (!_savedIds.add(guide.id)) {
      _savedIds.remove(guide.id);
    }
    notifyListeners();
  }

  void markViewed(GuideItem guide) {
    _recentIds.remove(guide.id);
    _recentIds.insert(0, guide.id);
    if (_recentIds.length > 5) {
      _recentIds.removeLast();
    }
    notifyListeners();
  }
}
