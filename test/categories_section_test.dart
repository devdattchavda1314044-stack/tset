import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/Offer/offer_screen.dart';
import 'package:main_user_app/Shop/Offer/widgets/categories_section.dart';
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

  group('Phase 2 — CategoriesSection Unit & Widget Tests', () {
    testWidgets('1. CategoriesSection renders initial selected category with green indicator', (tester) async {
      tester.view.physicalSize = const Size(400, 850);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: CategoriesSection(
              categories: CategoriesSection.uniqueCategories,
            ),
          ),
        ),
      );
      await tester.pump();

      expect(find.text('Candles, Diya\n& More'), findsOneWidget);
      expect(find.text('Bed & Bath\nLinen'), findsOneWidget);
      expect(find.text('Aroma &\nDiffusers'), findsOneWidget);
      expect(find.text('Bottles &\nFlasks'), findsOneWidget);
      expect(find.text('Dining And\nServeware'), findsOneWidget);
      expect(find.text('Cookware &\nSets'), findsOneWidget);

      final indicatorFinder = find.byWidgetPredicate((w) {
        if (w is DecoratedBox && w.decoration is BoxDecoration) {
          final box = w.decoration as BoxDecoration;
          return box.color == CategoriesSection.indicatorColor;
        }
        return false;
      });
      expect(indicatorFinder, findsOneWidget);
    });

    testWidgets('2. Tapping another category updates selected state and indicator', (tester) async {
      tester.view.physicalSize = const Size(400, 850);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      int? selectedIdx;
      CategoryItem? selectedItem;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CategoriesSection(
              categories: CategoriesSection.uniqueCategories,
              onCategorySelected: (index, category) {
                selectedIdx = index;
                selectedItem = category;
              },
            ),
          ),
        ),
      );
      await tester.pump();

      // Tap index 1: 'Bed & Bath\nLinen'
      await tester.tap(find.text('Bed & Bath\nLinen'));
      await tester.pump();

      expect(selectedIdx, equals(1));
      expect(selectedItem?.id, equals('bed_bath_linen'));

      // Still exactly one indicator
      final indicatorFinder = find.byWidgetPredicate((w) {
        if (w is DecoratedBox && w.decoration is BoxDecoration) {
          final box = w.decoration as BoxDecoration;
          return box.color == CategoriesSection.indicatorColor;
        }
        return false;
      });
      expect(indicatorFinder, findsOneWidget);
    });

    testWidgets('3. Scrolling categories vertically without overflow', (tester) async {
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
              body: CategoriesSection(),
            ),
          ),
        );
        await tester.pump();

        expect(tester.takeException(), isNull, reason: 'No overflow at width $w');

        // Scroll down
        await tester.drag(find.byType(ListView), const Offset(0, -500));
        await tester.pump();

        expect(tester.takeException(), isNull, reason: 'No overflow during scroll at width $w');
      }
    });

    testWidgets('4. OfferScreen integrates Phase 1 Header and Phase 2 Categories', (tester) async {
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
      expect(find.byType(ShopBottomNavBar), findsOneWidget);

      final headerRect = tester.getRect(find.byType(StatusNavigationSection));
      final categoriesRect = tester.getRect(find.byType(CategoriesSection));

      // Categories appears immediately below StatusNavigationSection on the left
      expect(categoriesRect.left, equals(0.0));
      expect(categoriesRect.top, greaterThanOrEqualTo(headerRect.bottom));
      expect(categoriesRect.width, closeTo(400 * (236.37010192871094 / 1080.0), 1.0));
    });

    testWidgets('5. Persistent AppShell navigation preserves bottom nav during OfferScreen interaction', (tester) async {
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
      expect(find.byType(CategoriesSection), findsOneWidget);

      // Select another category in the list
      await tester.tap(find.text('Aroma &\nDiffusers').first);
      await tester.pump();

      // Bottom nav bar remains stationary and intact
      expect(find.byType(ShopBottomNavBar), findsOneWidget);

      // Scroll categories
      await tester.drag(find.byType(ListView), const Offset(0, -300));
      await tester.pump();

      // Bottom nav bar remains unchanged
      expect(find.byType(ShopBottomNavBar), findsOneWidget);
    });
  });
}
