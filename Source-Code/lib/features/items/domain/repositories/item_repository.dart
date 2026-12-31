import '../models/sample_item.dart';

/// Contract for item persistence.
///
/// Swap the implementation (e.g., REST API, SQLite, SharedPreferences)
/// without changing domain or presentation code.
abstract interface class ItemRepository {
  Future<List<SampleItem>> getAll();
  Future<SampleItem> create({
    required String title,
    String description = '',
  });
  Future<SampleItem> update(SampleItem item);
  Future<void> delete(String id);
}
