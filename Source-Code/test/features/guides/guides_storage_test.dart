import 'package:flutter_test/flutter_test.dart';
import 'package:formly_app/features/guides/guides.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('SharedPreferencesGuidesStorage', () {
    test('persists bookmarks, checklists, recent guides, and searches locally',
        () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final storage = SharedPreferencesGuidesStorage(prefs);

      final controller1 = GuidesController(storage: storage);
      final bankGuide = SampleGuides.all.firstWhere((g) => g.id == 'g7');
      controller1.toggleSaved(bankGuide);
      controller1.markViewed(bankGuide);
      controller1.completeNextStep(bankGuide);
      controller1.setDocumentStatus('g7', 0, DocumentStatus.ready);
      controller1.setDocumentStatus('g7', 1, DocumentStatus.missing);
      controller1.applySearch('Visa');
      controller1.dispose();

      // Re-create controller from the same SharedPreferences instance.
      final controller2 = GuidesController(storage: storage);
      addTearDown(controller2.dispose);

      expect(controller2.isSaved('g7'), isTrue);
      expect(controller2.recentlyViewedGuides.first.id, 'g7');
      expect(controller2.completedStepCount('g7'), 1);
      expect(controller2.documentStatus('g7', 0), DocumentStatus.ready);
      expect(controller2.documentStatus('g7', 1), DocumentStatus.missing);
      expect(controller2.recentSearches.first, 'Visa');
      expect(
        controller2.guidesWithSavedChecklists.map((g) => g.id),
        contains('g7'),
      );
    });
  });
}
