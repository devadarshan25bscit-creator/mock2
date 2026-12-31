import '../../../../core/errors/app_exception.dart';
import '../domain/models/sample_item.dart';
import '../domain/repositories/item_repository.dart';

/// Default in-memory [ItemRepository] seeded with starter entries.
///
/// Replace this in `AppDependencies` when connecting local storage or an API.
class InMemoryItemRepository implements ItemRepository {
  InMemoryItemRepository({List<SampleItem>? seed})
      : _items = List<SampleItem>.of(seed ?? _defaultSeed());

  final List<SampleItem> _items;
  int _nextId = 100;

  static List<SampleItem> _defaultSeed() {
    final now = DateTime.now();
    return [
      SampleItem(
        id: '1',
        title: 'Explore modular folders',
        description: 'Review lib/core, lib/shared, and lib/features structure.',
        isCompleted: true,
        createdAt: now.subtract(const Duration(hours: 3)),
      ),
      SampleItem(
        id: '2',
        title: 'Customize app theme tokens',
        description: 'Update AppColors.primarySeed to match your brand.',
        createdAt: now.subtract(const Duration(hours: 1)),
      ),
      SampleItem(
        id: '3',
        title: 'Connect real data source',
        description: 'Implement ItemRepository with SQLite, Hive, or HTTP.',
        createdAt: now,
      ),
    ];
  }

  @override
  Future<List<SampleItem>> getAll() async {
    return List<SampleItem>.unmodifiable(_items);
  }

  @override
  Future<SampleItem> create({
    required String title,
    String description = '',
  }) async {
    final trimmedTitle = title.trim();
    if (trimmedTitle.isEmpty) {
      throw const ValidationException('Item title cannot be empty.');
    }

    final item = SampleItem(
      id: (_nextId++).toString(),
      title: trimmedTitle,
      description: description.trim(),
      createdAt: DateTime.now(),
    );
    _items.insert(0, item);
    return item;
  }

  @override
  Future<SampleItem> update(SampleItem item) async {
    final index = _items.indexWhere((existing) => existing.id == item.id);
    if (index == -1) {
      throw NotFoundException('Item with id "${item.id}" not found.');
    }
    _items[index] = item;
    return item;
  }

  @override
  Future<void> delete(String id) async {
    final index = _items.indexWhere((existing) => existing.id == id);
    if (index == -1) {
      throw NotFoundException('Item with id "$id" not found.');
    }
    _items.removeAt(index);
  }
}
