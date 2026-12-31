import 'package:flutter_test/flutter_test.dart';
import 'package:formly_app/features/guides/guides.dart';

void main() {
  group('GuidesController', () {
    test('provides 6 categories and filters guides by search and category', () {
      final controller = GuidesController();
      addTearDown(controller.dispose);

      expect(GuideCategory.values.length, 6);
      expect(controller.allGuides.length, 12);
      expect(controller.featuredGuides.length, 4);
      expect(controller.popularGuides.length, 4);
      expect(controller.recentlyViewedGuides.length, 2);

      controller.setSearchQuery('KYC');
      expect(controller.filteredGuides.length, 1);
      expect(
        controller.filteredGuides.first.title,
        'Bank Account & KYC Forms',
      );

      controller.clearFilters();
      controller.toggleCategory(GuideCategory.certificates);
      expect(controller.filteredGuides.length, 2);
      expect(
        controller.filteredGuides.every(
          (g) => g.category == GuideCategory.certificates,
        ),
        isTrue,
      );
    });

    test('moves newly opened guide to top of recentlyViewedGuides', () {
      final controller = GuidesController();
      addTearDown(controller.dispose);

      final certGuide =
          SampleGuides.all.firstWhere((g) => g.id == 'g10');
      controller.markViewed(certGuide);

      expect(controller.recentlyViewedGuides.first.id, 'g10');
    });
  });
}
