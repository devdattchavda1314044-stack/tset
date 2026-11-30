import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/shots/data/reels_data.dart';
import 'package:main_user_app/Shop/shots/data/stories_data.dart';
import 'package:main_user_app/Shop/shots/filter/controllers/shots_filter_controller.dart';
import 'package:main_user_app/Shop/shots/filter/models/shots_filter_model.dart';
import 'package:main_user_app/Shop/shots/filter/widgets/shots_filter_bottom_sheet.dart';
import 'package:main_user_app/Shop/shots/filter/widgets/shots_filter_category_list.dart';
import 'package:main_user_app/Shop/shots/models/reel_model.dart';
import 'package:main_user_app/Shop/shots/models/story_model.dart';
import 'package:main_user_app/Shop/shots/shots_screen.dart';
import 'package:main_user_app/Shop/shots/stories/story_filter_item.dart';
import 'package:main_user_app/Shop/shots/stories/story_item.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Shots Filter Unit Tests', () {
    test('ShotsFilterModel default state is inactive', () {
      const ShotsFilterModel filter = ShotsFilterModel();
      expect(filter.isActive, isFalse);
      expect(filter.activeFilterCount, 0);
      expect(filter.selectedCategoryId, isNull);
      expect(filter.selectedSellerIds, isEmpty);
      expect(filter.minViews, isNull);
      expect(filter.popularitySort, isNull);
    });

    test('ShotsFilterModel copyWith and clear work correctly', () {
      final ShotsFilterModel filter = const ShotsFilterModel().copyWith(
        selectedCategoryId: '2:51',
        selectedSellerIds: <String>{'leo.brews'},
        minViews: 10000,
        popularitySort: ShotsPopularitySort.mostViewed,
      );

      expect(filter.isActive, isTrue);
      expect(filter.activeFilterCount, 4);
      expect(filter.selectedCategoryId, '2:51');
      expect(filter.selectedSellerIds, contains('leo.brews'));
      expect(filter.minViews, 10000);
      expect(filter.popularitySort, ShotsPopularitySort.mostViewed);

      final ShotsFilterModel cleared = filter.clear();
      expect(cleared.isActive, isFalse);
      expect(cleared.activeFilterCount, 0);
    });

    test('parseCount parses standard and abbreviated numbers correctly', () {
      expect(ShotsFilterController.parseCount('18.6K'), 18600);
      expect(ShotsFilterController.parseCount('8,421'), 8421);
      expect(ShotsFilterController.parseCount('24.2K'), 24200);
      expect(ShotsFilterController.parseCount('1.5M'), 1500000);
      expect(ShotsFilterController.parseCount('0'), 0);
      expect(ShotsFilterController.parseCount(''), 0);
    });

    test('filterReels filters by category correctly', () {
      const ShotsFilterModel filter = ShotsFilterModel(selectedCategoryId: '2:51');
      final List<ReelModel> results =
          ShotsFilterController.filterReels(ReelsData.defaultReels, filter);

      expect(results, isNotEmpty);
      for (final ReelModel reel in results) {
        expect(reel.categoryId, '2:51');
      }
    });

    test('filterReels filters by seller with OR logic within seller group', () {
      const ShotsFilterModel filter = ShotsFilterModel(
        selectedSellerIds: <String>{'leo.brews', 'yuki.frames'},
      );
      final List<ReelModel> results =
          ShotsFilterController.filterReels(ReelsData.defaultReels, filter);

      expect(results, isNotEmpty);
      for (final ReelModel reel in results) {
        expect(
          reel.creatorName == 'leo.brews' || reel.creatorName == 'yuki.frames',
          isTrue,
        );
      }
    });

    test('filterReels filters by view count threshold correctly', () {
      const ShotsFilterModel filter = ShotsFilterModel(minViews: 100000);
      final List<ReelModel> results =
          ShotsFilterController.filterReels(ReelsData.defaultReels, filter);

      expect(results, isNotEmpty);
      for (final ReelModel reel in results) {
        expect((reel.viewCount ?? 0) >= 100000, isTrue);
      }
    });

    test('filterReels sorts by popularity options correctly', () {
      const ShotsFilterModel filter = ShotsFilterModel(
        popularitySort: ShotsPopularitySort.mostLiked,
      );
      final List<ReelModel> results =
          ShotsFilterController.filterReels(ReelsData.defaultReels, filter);

      for (int i = 0; i < results.length - 1; i++) {
        final int likesA = ShotsFilterController.parseCount(results[i].likesCount);
        final int likesB = ShotsFilterController.parseCount(results[i + 1].likesCount);
        expect(likesA >= likesB, isTrue);
      }
    });

    test('filterStories filters stories by category and seller correctly', () {
      const ShotsFilterModel filter = ShotsFilterModel(
        selectedCategoryId: '2:51',
        selectedSellerIds: <String>{'leo.brews'},
      );
      final List<StoryModel> results =
          ShotsFilterController.filterStories(StoriesData.defaultStories, filter);

      expect(results.length, 1);
      expect(results.first.username, 'leo.brews');
    });

    test('combined AND filtering between category, seller and views works', () {
      const ShotsFilterModel filter = ShotsFilterModel(
        selectedCategoryId: '2:48',
        selectedSellerIds: <String>{'ella.roams'},
        minViews: 80000,
      );
      final List<ReelModel> results =
          ShotsFilterController.filterReels(ReelsData.defaultReels, filter);

      expect(results, isNotEmpty);
      for (final ReelModel reel in results) {
        expect(reel.categoryId, '2:48');
        expect(reel.creatorName, 'ella.roams');
        expect((reel.viewCount ?? 0) >= 80000, isTrue);
      }
    });

    test('exactly 15 categories are defined in ShotsFilterController', () {
      expect(ShotsFilterController.categories15.length, 15);
      final Set<String> ids = ShotsFilterController.categories15.map((c) => c.id).toSet();
      expect(ids.length, 15);
    });
  });

  group('Shots Filter Widget Tests', () {
    testWidgets('Filter icon appears as first item in story list',
        (WidgetTester tester) async {
      await tester.binding.setSurfaceSize(const Size(390, 844));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: ShotsScreen(isInShell: true)),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(StoryFilterItem), findsOneWidget);
      expect(find.text('Filters'), findsOneWidget);
    });

    testWidgets('Tapping filter icon opens modal bottom sheet with two columns',
        (WidgetTester tester) async {
      await tester.binding.setSurfaceSize(const Size(390, 844));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: ShotsScreen(isInShell: true)),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byType(StoryFilterItem));
      await tester.pumpAndSettle();

      expect(find.byType(ShotsFilterBottomSheet), findsOneWidget);
      expect(find.byType(ShotsFilterCategoryList), findsOneWidget);

      expect(find.text('Top sellers'), findsOneWidget);
      expect(find.text('Top viewer'), findsOneWidget);
      expect(find.text('All time popular'), findsOneWidget);
      expect(find.text('Clear'), findsOneWidget);
      expect(find.text('Filter'), findsOneWidget);
    });

    testWidgets('Selecting a category and tapping Filter applies filter',
        (WidgetTester tester) async {
      await tester.binding.setSurfaceSize(const Size(390, 844));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: ShotsScreen(isInShell: true)),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byType(StoryFilterItem));
      await tester.pumpAndSettle();

      // Scroll to and tap 'Tea, Coffee & Milk Drinks' category
      final Finder categoryScrollable = find.descendant(
        of: find.byType(ShotsFilterCategoryList),
        matching: find.byType(Scrollable),
      );
      final Finder targetCategory = find.text('Tea, Coffee & Milk Drinks');
      await tester.scrollUntilVisible(
        targetCategory,
        50.0,
        scrollable: categoryScrollable,
      );
      await tester.pumpAndSettle();

      await tester.tap(targetCategory);
      await tester.pumpAndSettle();

      // Tap Filter button
      await tester.tap(find.text('Filter'));
      await tester.pumpAndSettle();

      // Modal closed
      expect(find.byType(ShotsFilterBottomSheet), findsNothing);

      // Only leo.brews story visible in stories section
      expect(
        find.descendant(
          of: find.byType(StoryItem),
          matching: find.text('leo.brews'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byType(StoryItem),
          matching: find.text('maya.coast'),
        ),
        findsNothing,
      );
    });

    testWidgets('Empty filter results display "No shots found" with clear option',
        (WidgetTester tester) async {
      await tester.binding.setSurfaceSize(const Size(390, 844));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: ShotsScreen(isInShell: true)),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byType(StoryFilterItem));
      await tester.pumpAndSettle();

      // Select Vegetables & Fruits (which has no shots)
      await tester.tap(find.text('Vegetables & Fruits'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Filter'));
      await tester.pumpAndSettle();

      expect(find.text('No shots found'), findsOneWidget);
      expect(find.text('Clear filters'), findsOneWidget);

      // Tap Clear filters button
      await tester.tap(find.text('Clear filters'));
      await tester.pumpAndSettle();

      expect(find.text('No shots found'), findsNothing);
      expect(find.text('maya.coast'), findsOneWidget);
    });
  });
}
