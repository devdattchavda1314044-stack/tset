import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/Offer/offer_screen.dart';
import 'package:main_user_app/Shop/Offer/widgets/status_navigation_section.dart';
import 'package:main_user_app/Shop/screen.dart';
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

  group('Phase 1 — StatusNavigationSection Tests', () {
    testWidgets('1. StatusNavigationSection renders all Figma Phase 1 elements', (tester) async {
      tester.view.physicalSize = const Size(400, 850);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: StatusNavigationSection(),
          ),
        ),
      );
      await tester.pump();

      expect(find.text('Gifts for Mom & Dad'), findsOneWidget);
      expect(find.text('Delivering to Home:'), findsOneWidget);
      expect(find.text('B/h nature...'), findsOneWidget);
    });

    testWidgets('2. StatusNavigationSection callbacks trigger when tapped', (tester) async {
      tester.view.physicalSize = const Size(400, 850);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      bool backTapped = false;
      bool deliveryTapped = false;
      bool searchTapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: StatusNavigationSection(
              onBackTap: () => backTapped = true,
              onDeliveryTap: () => deliveryTapped = true,
              onSearchTap: () => searchTapped = true,
            ),
          ),
        ),
      );
      await tester.pump();

      // Tap Delivery destination pill
      await tester.tap(find.text('Gifts for Mom & Dad'));
      await tester.pump();
      expect(deliveryTapped, isTrue);

      // Tap Back button (first GestureDetector)
      final backFinder = find.byWidgetPredicate((w) {
        if (w is Container && w.decoration is BoxDecoration) {
          final box = w.decoration as BoxDecoration;
          return box.shape == BoxShape.circle;
        }
        return false;
      });
      expect(backFinder, findsNWidgets(2)); // Back button and Search button
      await tester.tap(backFinder.first);
      await tester.pump();
      expect(backTapped, isTrue);

      await tester.tap(backFinder.last);
      await tester.pump();
      expect(searchTapped, isTrue);
    });

    testWidgets('3. Responsive scaling without overflow on various phone widths', (tester) async {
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
              body: StatusNavigationSection(),
            ),
          ),
        );
        await tester.pump();

        expect(tester.takeException(), isNull, reason: 'No overflow at width $w');
      }
    });
  });

  group('Persistent Navigation & AppShell Flow Tests', () {
    testWidgets('4. AppShell has persistent Bottom Navigation Bar during transitions', (tester) async {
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

      // Exactly ONE bottom navigation bar in the shell
      expect(find.byType(ShopBottomNavBar), findsOneWidget);
      expect(find.byType(ShopScreen), findsOneWidget);
      expect(find.byType(OfferScreen), findsNothing);

      final initialNavRect = tester.getRect(find.byType(ShopBottomNavBar));

      // Tap Offers tab in bottom navigation
      await tester.tap(find.text('Offers'));
      // Pump halfway through the transition animation
      await tester.pump(const Duration(milliseconds: 150));

      // Bottom nav bar must remain at the exact same coordinates during animation
      final duringNavRect = tester.getRect(find.byType(ShopBottomNavBar));
      expect(duringNavRect, equals(initialNavRect));

      // Settle transition
      await tester.pumpAndSettle();

      expect(find.byType(OfferScreen), findsOneWidget);
      expect(find.text('Gifts for Mom & Dad'), findsOneWidget);

      // Still exactly ONE bottom navigation bar, at the exact same coordinates
      expect(find.byType(ShopBottomNavBar), findsOneWidget);
      final afterNavRect = tester.getRect(find.byType(ShopBottomNavBar));
      expect(afterNavRect, equals(initialNavRect));

      // Tap Home in bottom navigation
      await tester.tap(find.text('Home'));
      await tester.pump(const Duration(milliseconds: 150));

      // Bottom nav bar still stationary during reverse animation
      final reverseNavRect = tester.getRect(find.byType(ShopBottomNavBar));
      expect(reverseNavRect, equals(initialNavRect));

      await tester.pumpAndSettle();
      expect(find.byType(OfferScreen), findsNothing);
      expect(find.byType(ShopScreen), findsOneWidget);
    });

    testWidgets('5. Android Back navigation pops OfferScreen and resets selected tab to Home', (tester) async {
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

      // Tap Offers
      await tester.tap(find.text('Offers'));
      await tester.pumpAndSettle();
      expect(find.byType(OfferScreen), findsOneWidget);

      // Simulate Android Back button press
      final dynamic widgetsAppState = tester.state(find.byType(WidgetsApp));
      await widgetsAppState.didPopRoute();
      await tester.pumpAndSettle();

      // OfferScreen is popped, ShopScreen is visible
      expect(find.byType(OfferScreen), findsNothing);
      expect(find.byType(ShopScreen), findsOneWidget);
    });

    testWidgets('6. Standalone ShopScreen backward compatibility preserved', (tester) async {
      tester.view.physicalSize = const Size(400, 850);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        const MaterialApp(
          home: ShopScreen(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(ShopScreen), findsOneWidget);
      expect(find.byType(ShopBottomNavBar), findsOneWidget);
    });
  });
}

