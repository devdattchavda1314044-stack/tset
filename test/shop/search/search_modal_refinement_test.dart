import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/search/recent_searches_repository.dart';
import 'package:main_user_app/Shop/search/recent_searches_section.dart';
import 'package:main_user_app/Shop/search/search_controller.dart';
import 'package:main_user_app/Shop/search/search_header.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    await RecentSearchesRepository.instance.clearAll();
  });

  tearDown(() async {
    await RecentSearchesRepository.instance.clearAll();
  });

  group('RecentSearchesRepository tests', () {
    test('adds search and prevents duplicate case-insensitively', () async {
      final repo = RecentSearchesRepository.instance;
      await repo.addSearch('Ice Cream');
      await repo.addSearch('Cake');
      await repo.addSearch('ice cream'); // should bump to top, no duplicate

      expect(repo.searches.length, 2);
      expect(repo.searches.first, 'ice cream');
      expect(repo.searches[1], 'Cake');
    });

    test('removes individual search item', () async {
      final repo = RecentSearchesRepository.instance;
      await repo.addSearch('Farmley');
      await repo.addSearch('Happilo');

      await repo.removeSearch('Farmley');
      expect(repo.searches.length, 1);
      expect(repo.searches.first, 'Happilo');
    });

    test('clears all searches', () async {
      final repo = RecentSearchesRepository.instance;
      await repo.addSearch('A');
      await repo.addSearch('B');

      await repo.clearAll();
      expect(repo.searches.isEmpty, isTrue);
    });
  });

  group('RecentSearchesSection widget tests', () {
    testWidgets('hides section when searches is empty', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: RecentSearchesSection(
              searches: const [],
              onSearchTap: (_) {},
              onRemoveTap: (_) {},
              onClearAllTap: () {},
            ),
          ),
        ),
      );

      expect(find.text('Recent Searches'), findsNothing);
    });

    testWidgets('displays chips and triggers callbacks', (tester) async {
      String? tappedQuery;
      String? removedQuery;
      bool cleared = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: RecentSearchesSection(
              searches: const ['Cake', 'Farmley'],
              onSearchTap: (q) => tappedQuery = q,
              onRemoveTap: (q) => removedQuery = q,
              onClearAllTap: () => cleared = true,
            ),
          ),
        ),
      );

      expect(find.text('Recent Searches'), findsOneWidget);
      expect(find.text('Clear All'), findsOneWidget);
      expect(find.text('Cake'), findsOneWidget);
      expect(find.text('Farmley'), findsOneWidget);
      expect(removedQuery, isNull);

      await tester.tap(find.text('Cake'));
      expect(tappedQuery, 'Cake');

      await tester.tap(find.text('Clear All'));
      expect(cleared, isTrue);
    });
  });

  group('SearchModalHeader widget tests', () {
    testWidgets('contains only search textbox without back button', (tester) async {
      final controller = ShopSearchController();
      final focusNode = FocusNode();

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SearchModalHeader(
              controller: controller,
              focusNode: focusNode,
            ),
          ),
        ),
      );

      // Verify no back button icon exists in header
      expect(find.byIcon(Icons.arrow_back), findsNothing);
      // Verify search text field exists
      expect(find.byType(TextField), findsOneWidget);

      controller.dispose();
      focusNode.dispose();
    });
  });
}
