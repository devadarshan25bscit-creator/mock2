import 'package:flutter_test/flutter_test.dart';
import 'package:formly_app/features/items/items.dart';

void main() {
  group('ItemsController', () {
    late InMemoryItemRepository repository;
    late ItemsController controller;

    setUp(() {
      repository = InMemoryItemRepository(seed: [
        SampleItem(
          id: '1',
          title: 'Write documentation',
          description: 'Explain modular folder structure',
          createdAt: DateTime(2026, 1, 1),
        ),
        SampleItem(
          id: '2',
          title: 'Ship Android build',
          description: 'Verify Gradle configuration',
          isCompleted: true,
          createdAt: DateTime(2026, 1, 2),
        ),
      ]);
      controller = ItemsController(repository);
    });

    tearDown(() => controller.dispose());

    test('loads items and computes summary counts', () async {
      await controller.loadItems();

      expect(controller.totalCount, 2);
      expect(controller.activeCount, 1);
      expect(controller.completedCount, 1);
      expect(controller.errorMessage, isNull);
    });

    test('adds, toggles, searches, and deletes an item', () async {
      await controller.loadItems();

      final added = await controller.addItem(
        title: 'Add persistence',
        description: 'Swap repository implementation',
      );
      expect(added, isTrue);
      expect(controller.totalCount, 3);

      controller.setSearchQuery('persistence');
      expect(controller.filteredItems.length, 1);
      expect(controller.filteredItems.first.title, 'Add persistence');

      controller.setSearchQuery('');
      final created = controller.items.first;
      await controller.toggleCompleted(created);
      expect(controller.items.first.isCompleted, isTrue);

      final deleted = await controller.deleteItem(created.id);
      expect(deleted, isTrue);
      expect(controller.totalCount, 2);
    });

    test('rejects blank title via repository validation', () async {
      await controller.loadItems();

      final added = await controller.addItem(title: '   ');
      expect(added, isFalse);
      expect(controller.errorMessage, isNotNull);
    });
  });
}
