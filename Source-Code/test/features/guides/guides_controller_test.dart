import 'package:flutter_test/flutter_test.dart';
import 'package:formly_app/features/guides/guides.dart';

void main() {
  group('GuidesController', () {
    test('filters guides by search query and category', () {
      final controller = GuidesController();
      addTearDown(controller.dispose);

      expect(controller.featuredGuides.length, 3);
      expect(controller.popularGuides.length, 3);
      expect(controller.recentlyViewedGuides.length, 2);

      controller.setSearchQuery('validation');
      expect(controller.filteredGuides.length, 1);
      expect(
        controller.filteredGuides.first.title,
        'Error-Free Input Validation',
      );

      controller.clearFilters();
      controller.toggleCategory(GuideCategory.templates);
      expect(controller.filteredGuides.length, 1);
      expect(controller.filteredGuides.first.id, 'g3');
    });

    test('moves newly opened guide to top of recentlyViewedGuides', () {
      final controller = GuidesController();
      addTearDown(controller.dispose);

      final templateGuide =
          SampleGuides.all.firstWhere((g) => g.id == 'g3');
      controller.markViewed(templateGuide);

      expect(controller.recentlyViewedGuides.first.id, 'g3');
    });
  });
}
