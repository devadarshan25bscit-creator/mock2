import 'package:flutter/foundation.dart';

import '../../data/sample_guides.dart';
import '../../domain/models/guide_item.dart';

/// Manages guide search, category filtering, saved bookmarks, and recent history.
class GuidesController extends ChangeNotifier {
  GuidesController({
    List<GuideItem>? guides,
    List<String>? initialRecentIds,
    Set<String>? initialSavedIds,
  })  : _guides = List<GuideItem>.unmodifiable(guides ?? SampleGuides.all),
        _recentIds = List<String>.of(initialRecentIds ?? const ['g1', 'g7']),
        _savedIds = Set<String>.of(initialSavedIds ?? const {'g1'});

  final List<GuideItem> _guides;
  final List<String> _recentIds;
  final Set<String> _savedIds;

  String _searchQuery = '';
  GuideCategory? _selectedCategory;

  String get searchQuery => _searchQuery;
  GuideCategory? get selectedCategory => _selectedCategory;

  List<GuideItem> get allGuides => _guides;

  bool get hasActiveFilter =>
      _searchQuery.trim().isNotEmpty || _selectedCategory != null;

  bool isSaved(String guideId) => _savedIds.contains(guideId);

  List<GuideItem> get savedGuides =>
      _guides.where((g) => _savedIds.contains(g.id)).toList(growable: false);

  List<GuideItem> get filteredGuides {
    final query = _searchQuery.trim().toLowerCase();
    return _guides.where((guide) {
      final matchesCategory =
          _selectedCategory == null || guide.category == _selectedCategory;
      final matchesQuery = query.isEmpty ||
          guide.title.toLowerCase().contains(query) ||
          guide.summary.toLowerCase().contains(query) ||
          guide.category.label.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList(growable: false);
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
