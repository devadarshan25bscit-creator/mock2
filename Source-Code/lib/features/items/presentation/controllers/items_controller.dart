import 'package:flutter/foundation.dart';

import '../../../../core/errors/app_exception.dart';
import '../../domain/models/sample_item.dart';
import '../../domain/repositories/item_repository.dart';

/// Manages item list state, search filtering, and CRUD actions.
class ItemsController extends ChangeNotifier {
  ItemsController(this._repository);

  final ItemRepository _repository;

  List<SampleItem> _items = const [];
  String _searchQuery = '';
  bool _isLoading = false;
  String? _errorMessage;

  List<SampleItem> get items => List<SampleItem>.unmodifiable(_items);
  String get searchQuery => _searchQuery;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  int get totalCount => _items.length;
  int get completedCount => _items.where((item) => item.isCompleted).length;
  int get activeCount => totalCount - completedCount;

  List<SampleItem> get filteredItems {
    final query = _searchQuery.trim().toLowerCase();
    if (query.isEmpty) return items;
    return _items.where((item) {
      return item.title.toLowerCase().contains(query) ||
          item.description.toLowerCase().contains(query);
    }).toList(growable: false);
  }

  Future<void> loadItems() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _items = await _repository.getAll();
    } on AppException catch (e) {
      _errorMessage = e.message;
    } catch (_) {
      _errorMessage = 'Failed to load items.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    notifyListeners();
  }

  Future<bool> addItem({
    required String title,
    String description = '',
  }) async {
    try {
      final created = await _repository.create(
        title: title,
        description: description,
      );
      _items = [created, ..._items];
      _errorMessage = null;
      notifyListeners();
      return true;
    } on AppException catch (e) {
      _errorMessage = e.message;
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateItem(SampleItem updated) async {
    try {
      final saved = await _repository.update(updated);
      _items = [
        for (final item in _items)
          if (item.id == saved.id) saved else item,
      ];
      _errorMessage = null;
      notifyListeners();
      return true;
    } on AppException catch (e) {
      _errorMessage = e.message;
      notifyListeners();
      return false;
    }
  }

  Future<bool> toggleCompleted(SampleItem item) {
    return updateItem(item.copyWith(isCompleted: !item.isCompleted));
  }

  Future<bool> deleteItem(String id) async {
    try {
      await _repository.delete(id);
      _items = _items.where((item) => item.id != id).toList(growable: false);
      _errorMessage = null;
      notifyListeners();
      return true;
    } on AppException catch (e) {
      _errorMessage = e.message;
      notifyListeners();
      return false;
    }
  }
}
