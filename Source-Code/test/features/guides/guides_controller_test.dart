import 'package:flutter_test/flutter_test.dart';
import 'package:formly_app/features/guides/guides.dart';

void main() {
  group('GuidesController', () {
    test('provides 6 categories and filters by name, category, and keyword',
        () {
      final controller = GuidesController();
      addTearDown(controller.dispose);

      expect(GuideCategory.values.length, 6);
      expect(controller.allGuides.length, 12);

      // Match by keyword ('apostille')
      controller.setSearchQuery('apostille');
      expect(controller.filteredGuides.length, 1);
      expect(
        controller.filteredGuides.first.title,
        'Official Transcripts & Attestation',
      );

      // Match by category name ('Banking')
      controller.setSearchQuery('Banking');
      expect(controller.filteredGuides.length, 2);

      // Match by category filter
      controller.clearFilters();
      controller.toggleCategory(GuideCategory.certificates);
      expect(controller.filteredGuides.length, 2);
    });

    test('computes dynamic search suggestions and manages recent searches', () {
      final controller = GuidesController();
      addTearDown(controller.dispose);

      expect(controller.recentSearches, containsAll(['Passport', 'KYC']));
      expect(controller.searchSuggestions, isNotEmpty);

      controller.setSearchQuery('apost');
      expect(controller.searchSuggestions, contains('apostille'));

      controller.applySearch('Visa');
      expect(controller.recentSearches.first, 'Visa');

      controller.removeRecentSearch('Visa');
      expect(controller.recentSearches, isNot(contains('Visa')));

      controller.clearRecentSearches();
      expect(controller.recentSearches, isEmpty);
    });

    test('moves newly opened guide to top of recentlyViewedGuides', () {
      final controller = GuidesController();
      addTearDown(controller.dispose);

      final certGuide =
          SampleGuides.all.firstWhere((g) => g.id == 'g10');
      controller.markViewed(certGuide);

      expect(controller.recentlyViewedGuides.first.id, 'g10');
    });

    test('filters Explore by Popular, Latest, Recommended and sorts results',
        () {
      final controller = GuidesController();
      addTearDown(controller.dispose);

      controller.setFilterTab(GuideFilterTab.latest);
      expect(controller.exploreGuides.every((g) => g.isLatest), isTrue);

      controller.setFilterTab(GuideFilterTab.popular);
      expect(controller.exploreGuides.every((g) => g.isPopular), isTrue);

      controller.setFilterTab(GuideFilterTab.recommended);
      expect(controller.exploreGuides.every((g) => g.isRecommended), isTrue);

      controller.setFilterTab(GuideFilterTab.all);
      controller.setSortOption(GuideSortOption.quickest);
      expect(controller.exploreGuides.first.readMinutes, 2);

      controller.setSortOption(GuideSortOption.popular);
      expect(controller.exploreGuides.first.id, 'g1');
    });

    test('tracks interactive step progress, next action, and reset', () {
      final controller = GuidesController();
      addTearDown(controller.dispose);

      final guide = SampleGuides.all.first;
      expect(controller.completedStepCount(guide.id), 0);
      expect(controller.progressForGuide(guide), 0.0);
      expect(controller.nextIncompleteStepIndex(guide), 0);

      controller.completeNextStep(guide);
      expect(controller.completedStepCount(guide.id), 1);
      expect(controller.nextIncompleteStepIndex(guide), 1);

      controller.completeNextStep(guide);
      controller.completeNextStep(guide);
      expect(controller.completedStepCount(guide.id), 3);
      expect(controller.progressForGuide(guide), 1.0);
      expect(controller.nextIncompleteStepIndex(guide), isNull);
      expect(controller.completedGuides.map((g) => g.id), contains(guide.id));
      expect(controller.totalStepsCompleted, 3);
      expect(controller.overallStepProgress, greaterThan(0));

      controller.resetGuideProgress(guide.id);
      expect(controller.completedStepCount(guide.id), 0);
      expect(controller.nextIncompleteStepIndex(guide), 0);
    });

    test('tracks document readiness as ready, missing, or notApplicable', () {
      final controller = GuidesController();
      addTearDown(controller.dispose);

      final guide = SampleGuides.all.first;
      expect(controller.documentStatus(guide.id, 0), DocumentStatus.pending);

      controller.setDocumentStatus(guide.id, 0, DocumentStatus.ready);
      controller.setDocumentStatus(guide.id, 1, DocumentStatus.missing);
      controller.setDocumentStatus(guide.id, 2, DocumentStatus.notApplicable);

      expect(
        controller.countDocumentsWithStatus(guide, DocumentStatus.ready),
        1,
      );
      expect(
        controller.countDocumentsWithStatus(guide, DocumentStatus.missing),
        1,
      );
      expect(
        controller.countDocumentsWithStatus(
          guide,
          DocumentStatus.notApplicable,
        ),
        1,
      );

      // Tapping same status again resets to pending
      controller.setDocumentStatus(guide.id, 0, DocumentStatus.ready);
      expect(controller.documentStatus(guide.id, 0), DocumentStatus.pending);

      controller.resetDocumentStatuses(guide.id);
      expect(controller.hasAnyDocumentMarked(guide.id), isFalse);
    });

    test('includes plain-language field examples and searches them', () {
      final controller = GuidesController();
      addTearDown(controller.dispose);

      expect(
        SampleGuides.all.every((g) => g.fieldExamples.isNotEmpty),
        isTrue,
      );

      controller.setSearchQuery('Beneficiary');
      expect(controller.filteredGuides.length, 1);
      expect(controller.filteredGuides.first.id, 'g7');
    });
  });
}
