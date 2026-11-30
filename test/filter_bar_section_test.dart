import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/Offer/offer_screen.dart';
import 'package:main_user_app/Shop/Offer/widgets/categories_section.dart';
import 'package:main_user_app/Shop/Offer/widgets/filter_bar_section.dart';
import 'package:main_user_app/Shop/Offer/widgets/status_navigation_section.dart';
import 'package:main_user_app/Shop/widgets/bottom_navigation_bar/bottom_navigation_bar.dart';
import 'package:main_user_app/app_shell.dart';

void main() {
  setUpAll(() async {
    final fontFile = File('assets/fonts/NunitoSans-Bold.ttf');
    if (await fontFile.exists()) {
      final fontData = await fontFile.readAsBytes();
      final fontLoader = FontLoader('Nunito Sans');
      fontLoader.addFont(Future.value(ByteData.view(fontData.buffer)));
      await fontLoader.load();
    }
  });

  group('Phase 3 — FilterBarSection Tests', () {
    testWidgets('1. FilterBarSection renders exactly 4 filter controls with correct labels', (tester) async {
      tester.view.physicalSize = const Size(400, 850);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: FilterBarSection(),
          ),
        ),
      );
      await tester.pump();

      expect(find.text('Filters'), findsOneWidget);
      expect(find.text('Sort'), findsOneWidget);
      expect(find.text('Price'), findsOneWidget);
      expect(find.text('Fragrance'), findsOneWidget);
    });

    testWidgets('2. Filter buttons respond to taps and invoke callback', (tester) async {
      tester.view.physicalSize = const Size(400, 850);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      FilterType? tappedType;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FilterBarSection(
              onFilterTap: (type) => tappedType = type,
            ),
          ),
        ),
      );
      await tester.pump();

      await tester.tap(find.text('Filters'));
      await tester.pump();
      expect(tappedType, equals(FilterType.filters));

      await tester.tap(find.text('Sort'));
      await tester.pump();
      expect(tappedType, equals(FilterType.sort));

      await tester.tap(find.text('Price'));
      await tester.pump();
      expect(tappedType, equals(FilterType.price));

      await tester.tap(find.text('Fragrance'));
      await tester.pump();
      expect(tappedType, equals(FilterType.fragrance));
    });

    testWidgets('3. Responsive layout without overflow across multiple viewports', (tester) async {
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      for (final w in [320.0, 360.0, 390.0, 400.0, 412.0, 480.0]) {
        tester.view.physicalSize = Size(w, 850);
        tester.view.devicePixelRatio = 1.0;

        await tester.pumpWidget(
          const MaterialApp(
            home: Scaffold(
              body: FilterBarSection(),
            ),
          ),
        );
        await tester.pump();

        expect(tester.takeException(), isNull, reason: 'No overflow at width $w');

        // Test horizontal scrolling
        await tester.drag(find.byType(SingleChildScrollView), const Offset(-200, 0));
        await tester.pump();

        expect(tester.takeException(), isNull, reason: 'No overflow during horizontal scroll at width $w');
      }
    });

    testWidgets('4. OfferScreen integrates Phase 1, Phase 2, and Phase 3 layout correctly', (tester) async {
      tester.view.physicalSize = const Size(400, 850);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        const MaterialApp(
          home: OfferScreen(),
        ),
      );
      await tester.pump();

      expect(find.byType(StatusNavigationSection), findsOneWidget);
      expect(find.byType(CategoriesSection), findsOneWidget);
      expect(find.byType(FilterBarSection), findsOneWidget);

      final headerRect = tester.getRect(find.byType(StatusNavigationSection));
      final categoriesRect = tester.getRect(find.byType(CategoriesSection));
      final filterBarRect = tester.getRect(find.byType(FilterBarSection));

      // Categories is on the left
      expect(categoriesRect.left, equals(0.0));
      // FilterBar is on the right, immediately adjacent to Categories
      expect(filterBarRect.left, closeTo(categoriesRect.right, 0.5));
      // FilterBar top aligns with Categories top, both immediately below Header
      expect(filterBarRect.top, closeTo(categoriesRect.top, 0.5));
      expect(filterBarRect.top, greaterThanOrEqualTo(headerRect.bottom));
      // Proportional widths
      expect(categoriesRect.width, closeTo(400 * (236.37010192871094 / 1080.0), 1.0));
      expect(filterBarRect.width, closeTo(400 * (843.6298828125 / 1080.0), 1.0));
    });

    testWidgets('5. Persistent AppShell navigation retains bottom nav during OfferScreen filter interaction', (tester) async {
      tester.view.physicalSize = const Size(400, 850);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        const MaterialApp(
          home: AppShell(),
        ),
      );
      await tester.pumpAndSettle();

      // Open Offers
      await tester.tap(find.text('Offers'));
      await tester.pumpAndSettle();

      expect(find.byType(OfferScreen), findsOneWidget);
      expect(find.byType(FilterBarSection), findsOneWidget);

      // Tap Price filter button
      await tester.tap(find.text('Price'));
      await tester.pump();

      // Tap a category
      await tester.tap(find.text('Aroma &\nDiffusers').first);
      await tester.pump();

      // Bottom nav bar remains stationary and intact
      expect(find.byType(ShopBottomNavBar), findsOneWidget);
    });
  });
}
