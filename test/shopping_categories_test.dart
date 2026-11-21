import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/header/category_icon.dart';
import 'package:main_user_app/Shop/sdui/media_ref.dart';
import 'package:main_user_app/Shop/header/category_item.dart';
import 'package:main_user_app/Shop/header/category_label.dart';
import 'package:main_user_app/Shop/header/category_selection_indicator.dart';
import 'package:main_user_app/Shop/header/delivery_summary.dart';
import 'package:main_user_app/Shop/header/header_section.dart';
import 'package:main_user_app/Shop/header/search_field.dart';
import 'package:main_user_app/Shop/header/shopping_categories.dart';
import 'package:main_user_app/Shop/header/shopping_category.dart';
import 'package:main_user_app/Shop/screen.dart';

void main() {
  group('Task 3.1.4 — Shopping Category Navigation', () {
    testWidgets('Renders exactly 6 categories in Figma order', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SizedBox(width: 390.0, child: ShoppingCategories()),
          ),
        ),
      );

      expect(find.byType(CategoryItem), findsNWidgets(6));
      expect(find.byType(CategoryIcon), findsNWidgets(6));

      const expected = [
        'All',
        'Party',
        'Electronics',
        'Beauty',
        'Gifting',
        'Decor',
      ];
      for (final label in expected) {
        expect(find.text(label), findsOneWidget);
      }

      final labels = tester
          .widgetList<Text>(
            find.descendant(
              of: find.byType(ShoppingCategories),
              matching: find.byType(Text),
            ),
          )
          .map((t) => t.data)
          .toList();
      expect(labels, expected);
      expect(kShoppingCategories.length, 6);
    });

    testWidgets('Selected All uses Bold + selection indicator', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SizedBox(width: 390.0, child: ShoppingCategories()),
          ),
        ),
      );

      final allText = tester.widget<Text>(find.text('All'));
      expect(allText.style?.fontFamily, 'Inter');
      expect(allText.style?.fontWeight, FontWeight.w700);
      expect(allText.style?.fontSize, 10.0);
      expect(allText.style?.color, Colors.white);

      final partyText = tester.widget<Text>(find.text('Party'));
      expect(partyText.style?.fontWeight, FontWeight.w400);
      expect(partyText.style?.fontSize, 10.0);

      expect(find.byType(CategorySelectionIndicator), findsOneWidget);
      final indicatorSize = tester.getSize(
        find.byType(CategorySelectionIndicator),
      );
      expect(indicatorSize.width, 37.0);
      expect(indicatorSize.height, 3.0);
    });

    testWidgets('Category icons render at 23x23', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: CategoryIcon(
              media: MediaRef.bundled('assets/header/category_all.png'),
            ),
          ),
        ),
      );

      final size = tester.getSize(find.byType(CategoryIcon));
      expect(size.width, 23.0);
      expect(size.height, 23.0);
    });

    testWidgets('ShoppingCategories matches 48px height and SPACE_BETWEEN', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SizedBox(width: 390.0, child: ShoppingCategories()),
          ),
        ),
      );

      final navSize = tester.getSize(find.byType(ShoppingCategories));
      expect(navSize.height, 48.0);
      expect(navSize.width, 390.0);

      final items = find.byType(CategoryItem);
      expect(tester.getSize(items.at(0)).width, 46.0);
      expect(tester.getSize(items.at(0)).height, 48.0);

      final first = tester.getRect(items.at(0));
      final second = tester.getRect(items.at(1));
      final last = tester.getRect(items.at(5));

      expect(first.left, 0.0);
      expect(last.right, 390.0);
      expect((second.left - first.left).toStringAsFixed(1), '68.8');
    });

    testWidgets('Horizontal scrolling when content exceeds width', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SizedBox(width: 200.0, child: ShoppingCategories()),
          ),
        ),
      );

      expect(find.byType(SingleChildScrollView), findsOneWidget);
      expect(find.text('All'), findsOneWidget);

      await tester.drag(
        find.byType(SingleChildScrollView),
        const Offset(-120, 0),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.byType(CategoryItem), findsNWidgets(6));
    });

    testWidgets('Position in HeaderSection (top: 169, left: 5, right: 5)', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SizedBox(width: 400.0, height: 224.0, child: HeaderSection()),
          ),
        ),
      );

      final headerRect = tester.getRect(find.byType(HeaderSection));
      final catsRect = tester.getRect(find.byType(ShoppingCategories));
      final searchRect = tester.getRect(find.byType(SearchField));

      expect(catsRect.top - headerRect.top, 169.0);
      expect(catsRect.left - headerRect.left, 5.0);
      expect(headerRect.right - catsRect.right, 5.0);
      expect(catsRect.height, 48.0);
      expect(catsRect.width, 390.0);

      expect(searchRect.bottom <= catsRect.top, isTrue);
    });
  });

  group('Task 3.1.4 — Responsive Testing (All 6 Viewports)', () {
    const viewports = <String, Size>{
      'Normal portrait phone (400x850)': Size(400, 850),
      'Small portrait phone (360x780)': Size(360, 780),
      'Large portrait phone (440x950)': Size(440, 950),
      'Landscape phone (850x400)': Size(850, 400),
      'Foldable phone folded narrow (320x800)': Size(320, 800),
      'Foldable phone unfolded wide (680x800)': Size(680, 800),
    };

    for (final entry in viewports.entries) {
      testWidgets('Responsive test: ${entry.key}', (WidgetTester tester) async {
        tester.view.physicalSize = entry.value;
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        await tester.pumpWidget(const MaterialApp(home: ShopScreen()));
        await tester.pumpAndSettle();

        expect(find.byType(DeliverySummary), findsOneWidget);
        expect(find.byType(SearchField), findsOneWidget);
        expect(find.byType(ShoppingCategories), findsOneWidget);
        expect(find.byType(CategoryItem), findsNWidgets(6));
        expect(find.text('All'), findsOneWidget);
        expect(find.text('Decor'), findsOneWidget);

        final deliveryRect = tester.getRect(find.byType(DeliverySummary));
        final searchRect = tester.getRect(find.byType(SearchField));
        final catsRect = tester.getRect(find.byType(ShoppingCategories));

        expect(
          deliveryRect.bottom <= searchRect.top,
          isTrue,
          reason: 'Delivery must not overlap Search on ${entry.key}',
        );
        expect(
          searchRect.bottom <= catsRect.top,
          isTrue,
          reason: 'Search must not overlap Categories on ${entry.key}',
        );
        expect(catsRect.left >= 0, isTrue);
        expect(catsRect.right <= entry.value.width, isTrue);
        expect(tester.takeException(), isNull);
      });
    }
  });

  group('Task 3.1.4 — Typography helpers', () {
    testWidgets('CategoryLabel selected vs unselected weight', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                CategoryLabel(text: 'All', isSelected: true),
                CategoryLabel(text: 'Party'),
              ],
            ),
          ),
        ),
      );

      expect(
        tester.widget<Text>(find.text('All')).style?.fontWeight,
        FontWeight.w700,
      );
      expect(
        tester.widget<Text>(find.text('Party')).style?.fontWeight,
        FontWeight.w400,
      );
    });
  });
}
