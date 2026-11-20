import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/header/delivery_summary.dart';
import 'package:main_user_app/Shop/header/header_section.dart';
import 'package:main_user_app/Shop/header/mic_icon.dart';
import 'package:main_user_app/Shop/header/search_divider.dart';
import 'package:main_user_app/Shop/header/search_field.dart';
import 'package:main_user_app/Shop/header/search_icon.dart';
import 'package:main_user_app/Shop/header/search_placeholder_text.dart';
import 'package:main_user_app/Shop/screen.dart';

void main() {
  group('Task 3.1.3 — Search Bar Figma Inspection & Component Tests', () {
    testWidgets(
      'Renders SearchField and all child components in HeaderSection',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          const MaterialApp(home: Scaffold(body: HeaderSection())),
        );

        expect(find.byType(SearchField), findsOneWidget);
        expect(find.byType(SearchIcon), findsOneWidget);
        expect(find.byType(SearchPlaceholderText), findsOneWidget);
        expect(find.text('Search "healthy snacks"'), findsOneWidget);
        expect(find.byType(SearchDivider), findsOneWidget);
        expect(find.byType(MicIcon), findsOneWidget);
      },
    );

    testWidgets('SearchField matches exact Figma dimensions and styling', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Center(child: SizedBox(width: 374.0, child: SearchField())),
          ),
        ),
      );

      final searchBox = tester.getRect(find.byType(SearchField));
      expect(searchBox.width, 374.0);
      expect(searchBox.height, 50.0);

      final container = tester.widget<Container>(
        find
            .descendant(
              of: find.byType(SearchField),
              matching: find.byType(Container),
            )
            .first,
      );
      final decoration = container.decoration as BoxDecoration;
      expect(decoration.color, Colors.white);
      expect(decoration.borderRadius, BorderRadius.circular(12.0));
      expect(decoration.border, isNull);
      expect(decoration.boxShadow, isNull);
      expect(container.clipBehavior, Clip.hardEdge);
    });

    testWidgets('SearchPlaceholderText matches exact typography', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: SearchPlaceholderText())),
      );

      final textWidget = tester.widget<Text>(
        find.text('Search "healthy snacks"'),
      );
      expect(textWidget.style?.fontFamily, 'Inter');
      expect(textWidget.style?.fontWeight, FontWeight.w400);
      expect(textWidget.style?.fontSize, 13.0);
      expect(textWidget.style?.color, const Color(0xFF333333));
      expect(textWidget.maxLines, 1);
      expect(textWidget.overflow, TextOverflow.ellipsis);
    });

    testWidgets('SearchIcon matches 21x21 px dimensions', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: SearchIcon())),
      );

      final size = tester.getSize(find.byType(SearchIcon));
      expect(size.width, 21.0);
      expect(size.height, 21.0);
    });

    testWidgets('MicIcon matches 17x17 px dimensions', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: MicIcon())),
      );

      final size = tester.getSize(find.byType(MicIcon));
      expect(size.width, 17.0);
      expect(size.height, 17.0);
    });

    testWidgets('SearchDivider matches 1x19 px and color #F1F1F3', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: SearchDivider())),
      );

      final size = tester.getSize(find.byType(SearchDivider));
      expect(size.width, 1.0);
      expect(size.height, 19.0);

      final container = tester.widget<Container>(find.byType(Container));
      expect(container.color, const Color(0xFFF1F1F3));
    });

    testWidgets('SearchField internal spacing (11px gap) and padding (12px)', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Center(child: SizedBox(width: 374.0, child: SearchField())),
          ),
        ),
      );

      final fieldRect = tester.getRect(find.byType(SearchField));
      final searchIconRect = tester.getRect(find.byType(SearchIcon));
      final textRect = tester.getRect(find.byType(SearchPlaceholderText));
      final dividerRect = tester.getRect(find.byType(SearchDivider));
      final micIconRect = tester.getRect(find.byType(MicIcon));

      // Left padding = 12px
      expect((searchIconRect.left - fieldRect.left).round(), 12);
      // Right padding = 12px
      expect((fieldRect.right - micIconRect.right).round(), 12);

      // Gap between search icon and text = 11px
      expect((textRect.left - searchIconRect.right).round(), 11);

      // Gap between text and divider = 11px
      expect((dividerRect.left - textRect.right).round(), 11);

      // Gap between divider and mic icon = 11px
      expect((micIconRect.left - dividerRect.right).round(), 11);
    });

    testWidgets(
      'SearchField position in HeaderSection (top: 103, left: 13, right: 13)',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          const MaterialApp(
            home: Scaffold(
              body: SizedBox(
                width: 400.0,
                height: 224.0,
                child: HeaderSection(),
              ),
            ),
          ),
        );

        final headerRect = tester.getRect(find.byType(HeaderSection));
        final searchRect = tester.getRect(find.byType(SearchField));
        final deliveryRect = tester.getRect(find.byType(DeliverySummary));

        expect(searchRect.top - headerRect.top, 103.0);
        expect(searchRect.left - headerRect.left, 13.0);
        expect(headerRect.right - searchRect.right, 13.0);
        expect(searchRect.height, 50.0);
        expect(searchRect.width, 374.0);

        // Gap between DeliverySummary bottom (y=96) and SearchField top (y=103) is 7px
        expect(searchRect.top - deliveryRect.bottom, 7.0);
      },
    );
  });

  group('Task 3.1.3 — STEP 4 Responsive Testing (All 6 Viewports)', () {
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

        // 1. Delivery summary and Search field are both rendered
        expect(find.byType(DeliverySummary), findsOneWidget);
        expect(find.byType(SearchField), findsOneWidget);
        expect(find.byType(SearchIcon), findsOneWidget);
        expect(find.byType(SearchPlaceholderText), findsOneWidget);
        expect(find.byType(SearchDivider), findsOneWidget);
        expect(find.byType(MicIcon), findsOneWidget);

        // 2. Search Bar does NOT overlap delivery summary
        final deliveryRect = tester.getRect(find.byType(DeliverySummary));
        final searchRect = tester.getRect(find.byType(SearchField));
        expect(
          deliveryRect.bottom <= searchRect.top,
          isTrue,
          reason:
              'Delivery information must not overlap Search Bar on ${entry.key}',
        );

        // 3. Search Bar width fits within screen
        expect(
          searchRect.left >= 0,
          isTrue,
          reason: 'Search Bar left edge must not be outside screen',
        );
        expect(
          searchRect.right <= entry.value.width,
          isTrue,
          reason: 'Search Bar right edge must not exceed screen width',
        );

        // 4. No layout errors / no overflow
        expect(tester.takeException(), isNull);
      });
    }
  });
}
