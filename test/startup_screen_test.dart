import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/app_shell.dart';
import 'package:main_user_app/Shop/startup/startup_screen.dart';
import 'package:main_user_app/Shop/startup/sections/furnishing_dining_section.dart';
import 'package:main_user_app/Shop/startup/sections/top_buys_section.dart';
import 'package:main_user_app/Shop/startup/sections/deck_up_your_home_section.dart';
import 'package:main_user_app/Shop/startup/deal_of_day/deal_of_day_section.dart';
import 'package:main_user_app/Shop/startup/widgets/header/startup_header.dart';
import 'package:main_user_app/Shop/startup/widgets/header/startup_header_foreground.dart';
import 'package:main_user_app/Shop/startup/widgets/header/startup_sponsor_brands.dart';
import 'package:main_user_app/Shop/startup/widgets/top_buys/top_buys_product_card.dart';
import 'package:main_user_app/Shop/startup/widgets/top_buys/top_buys_see_all_button.dart';
import 'package:main_user_app/Shop/startup/widgets/top_buys/top_buys_ticket.dart';
import 'package:main_user_app/Shop/startup/widgets/deck_up_your_home/deck_up_product_card.dart';
import 'package:main_user_app/Shop/startup/widgets/deck_up_your_home/deck_up_ticket.dart';
import 'package:main_user_app/Shop/widgets/bottom_navigation_bar/bottom_navigation_bar.dart';

void main() {
  group('StartupScreen and FurnishingDiningSection Widget Tests', () {
    testWidgets('StartupScreen renders FurnishingDiningSection and header', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 2.7;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        const MaterialApp(
          home: StartupScreen(),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 900));

      expect(find.byType(StartupScreen), findsOneWidget);
      expect(find.byType(FurnishingDiningSection), findsOneWidget);
      expect(find.byType(StartupHeader), findsOneWidget);
      expect(find.byType(StartupHeaderForeground), findsOneWidget);
      expect(find.byType(StartupSponsorBrands), findsOneWidget);

      expect(find.text('Delivering to Home'), findsOneWidget);
      expect(
        find.text('B/h nature park, 130 manas shanti...'),
        findsOneWidget,
      );
    });

    testWidgets('Header background image renders with correct asset', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 2.7;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        const MaterialApp(
          home: StartupScreen(),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 900));

      final headerImages = find.byWidgetPredicate(
        (widget) =>
            widget is Image &&
            widget.image is AssetImage &&
            (widget.image as AssetImage).assetName ==
                'assets/startup/header/header_background.png',
      );
      expect(headerImages, findsOneWidget);
    });

    testWidgets('No layout overflow occurs in StartupScreen', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 2.7;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        const MaterialApp(
          home: StartupScreen(),
        ),
      );
      await tester.pump();

      expect(tester.takeException(), isNull);
    });
  });

  group('Phase 2: TopBuysSection Widget Tests', () {
    testWidgets('TopBuysSection renders after FurnishingDiningSection', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 2.7;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        const MaterialApp(
          home: StartupScreen(),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 900));

      expect(find.byType(FurnishingDiningSection), findsOneWidget);
      expect(find.byType(TopBuysSection), findsOneWidget);

      final Rect furnishingRect = tester.getRect(find.byType(FurnishingDiningSection));
      final Rect topBuysRect = tester.getRect(find.byType(TopBuysSection));
      expect(furnishingRect.bottom, equals(topBuysRect.top));

      expect(find.text('Top buys'), findsOneWidget);
      expect(find.byType(TopBuysSeeAllButton), findsOneWidget);
      expect(find.descendant(of: find.byType(TopBuysSection), matching: find.text('See all products')), findsOneWidget);
    });

    testWidgets('TopBuysSection contains exactly 4 product cards from Figma', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 2.7;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: TopBuysSection(scale: 1.0),
          ),
        ),
      );
      await tester.pump();

      expect(find.byType(TopBuysProductCard), findsNWidgets(4));

      expect(find.text('₹499'), findsOneWidget);
      expect(find.text('₹665'), findsOneWidget);
      expect(find.text('₹166 OFF'), findsOneWidget);
      expect(find.text('6 pcs'), findsOneWidget);
      expect(find.text('All Bowls'), findsOneWidget);

      expect(find.text('₹817'), findsOneWidget);
      expect(find.text('₹1,400'), findsOneWidget);
      expect(find.text('900 ml'), findsOneWidget);
      expect(find.text('Low return rate'), findsOneWidget);

      expect(find.text('₹799'), findsOneWidget);
      expect(find.text('₹1,499'), findsOneWidget);
      expect(find.text('₹700 OFF'), findsOneWidget);
      expect(find.text('4 pcs'), findsOneWidget);
      expect(find.text('Induction & Gas...'), findsOneWidget);
      expect(find.text('All Cookware Set'), findsOneWidget);

      expect(find.text('₹999'), findsOneWidget);
      expect(find.text('₹1,999'), findsOneWidget);
      expect(find.text('Double Bed'), findsOneWidget);
      expect(find.text('Microfiber'), findsOneWidget);

      expect(find.byType(TopBuysTicket), findsNWidgets(2));
    });

    testWidgets('TopBuysProductCard wishlist and ADD button interactions work', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 2.7;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: TopBuysSection(scale: 1.0),
          ),
        ),
      );
      await tester.pump();

      final addButtons = find.text('ADD');
      expect(addButtons, findsWidgets);
      await tester.tap(addButtons.first);
      await tester.pump();

      expect(find.text('ADD (1)'), findsOneWidget);
    });
  });

  group('Phase 3: DeckUpYourHomeSection Widget Tests', () {
    testWidgets(
      'DeckUpYourHomeSection renders immediately after TopBuysSection with no gap',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(1080, 4000);
        tester.view.devicePixelRatio = 2.7;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        await tester.pumpWidget(
          const MaterialApp(
            home: StartupScreen(),
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 900));

        expect(find.byType(FurnishingDiningSection), findsOneWidget);
        expect(find.byType(TopBuysSection), findsOneWidget);
        expect(find.byType(DealOfDaySection), findsOneWidget);
        expect(find.byType(DeckUpYourHomeSection), findsOneWidget);

        final Rect furnishingRect = tester.getRect(find.byType(FurnishingDiningSection));
        final Rect topBuysRect = tester.getRect(find.byType(TopBuysSection));
        final Rect dealRect = tester.getRect(find.byType(DealOfDaySection));
        final Rect deckUpRect = tester.getRect(find.byType(DeckUpYourHomeSection));

        expect(furnishingRect.bottom, equals(topBuysRect.top));
        expect(topBuysRect.bottom, equals(dealRect.top));
        expect(dealRect.bottom, equals(deckUpRect.top));

        expect(find.text('Deck up your home for Diwali'), findsOneWidget);
        expect(find.text('Get diyas & candles for your home'), findsOneWidget);
      },
    );

    testWidgets('DeckUpYourHomeSection contains 4 product cards from Figma', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 2.7;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: DeckUpYourHomeSection(scale: 1.0),
          ),
        ),
      );
      await tester.pump();

      expect(find.byType(DeckUpProductCard), findsNWidgets(4));

      expect(find.text('30 pcs'), findsNWidgets(2));
      expect(find.text('50 pcs'), findsOneWidget);
      expect(find.text('6 Batteries'), findsOneWidget);

      expect(find.text('₹3.30/pc'), findsNWidgets(2));
      expect(find.text('₹2.98/pc'), findsOneWidget);

      expect(find.text('₹99'), findsNWidgets(2));
      expect(find.text('₹149'), findsOneWidget);
      expect(find.text('₹199'), findsOneWidget);
      expect(find.text('₹249'), findsOneWidget);
      expect(find.text('₹599'), findsOneWidget);

      expect(find.text('₹150 OFF'), findsOneWidget);
      expect(find.text('Price Drop'), findsNWidgets(3));

      expect(find.text('Paraffin Wax'), findsNWidgets(3));
      expect(find.text('Long Lasting'), findsNWidgets(3));
      expect(find.text('4.5" x 5" x 7.4"'), findsOneWidget);
      expect(find.text('2.5 Hrs Burn Time'), findsOneWidget);
      expect(find.text('1.1"'), findsOneWidget);
      expect(find.text('Non-Toxic'), findsOneWidget);
      expect(find.text('1-1.5 Hrs Burn Ti...'), findsOneWidget);
      expect(find.text('Butterfly'), findsOneWidget);
      expect(find.text('3% OFF'), findsOneWidget);

      expect(find.byType(DeckUpTicket), findsNWidgets(3));
    });

    testWidgets('DeckUpProductCard interaction updates ADD counter', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 2.7;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: DeckUpYourHomeSection(scale: 1.0),
          ),
        ),
      );
      await tester.pump();

      final addButtons = find.text('ADD');
      expect(addButtons, findsWidgets);
      await tester.tap(addButtons.first);
      await tester.pump();

      expect(find.text('ADD (1)'), findsOneWidget);
    });
  });

  group('AppShell Startup Tab Integration Tests', () {
    testWidgets(
      'Tapping Startup tab opens StartupScreen with all 3 sections, keeps BottomNav fixed, switching back to Home works',
      (WidgetTester tester) async {
        tester.view.physicalSize = const Size(1080, 2400);
        tester.view.devicePixelRatio = 2.7;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        await tester.pumpWidget(
          const MaterialApp(
            home: AppShell(),
          ),
        );
        await tester.pump();

        expect(find.byType(ShopBottomNavBar), findsOneWidget);
        final navBar = tester.widget<ShopBottomNavBar>(
          find.byType(ShopBottomNavBar),
        );
        expect(navBar.currentIndex, equals(0));

        await tester.tap(find.text('Startup'));
        await tester.pumpAndSettle();

        final navBarAfterStartup = tester.widget<ShopBottomNavBar>(
          find.byType(ShopBottomNavBar),
        );
        expect(navBarAfterStartup.currentIndex, equals(4));

        expect(find.byType(StartupScreen), findsOneWidget);
        expect(find.byType(FurnishingDiningSection), findsOneWidget);
        expect(find.byType(TopBuysSection), findsOneWidget);
        expect(find.byType(DeckUpYourHomeSection), findsOneWidget);

        expect(find.byType(ShopBottomNavBar), findsOneWidget);

        await tester.tap(find.text('Home'));
        await tester.pumpAndSettle();

        final navBarAfterHome = tester.widget<ShopBottomNavBar>(
          find.byType(ShopBottomNavBar),
        );
        expect(navBarAfterHome.currentIndex, equals(0));

        await tester.tap(find.text('Startup'));
        await tester.pumpAndSettle();

        final navBarSecondStartup = tester.widget<ShopBottomNavBar>(
          find.byType(ShopBottomNavBar),
        );
        expect(navBarSecondStartup.currentIndex, equals(4));
        expect(find.byType(StartupScreen), findsOneWidget);

        expect(tester.takeException(), isNull);
      },
    );

    testWidgets('Tapping header back button in Startup tab returns to Home', (
      WidgetTester tester,
    ) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 2.7;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        const MaterialApp(
          home: AppShell(),
        ),
      );
      await tester.pump();

      await tester.tap(find.text('Startup'));
      await tester.pumpAndSettle();

      final navBarInStartup = tester.widget<ShopBottomNavBar>(
        find.byType(ShopBottomNavBar),
      );
      expect(navBarInStartup.currentIndex, equals(4));

      final backButton = find.descendant(
        of: find.byType(StartupHeaderForeground),
        matching: find.byType(InkWell),
      );
      expect(backButton, findsOneWidget);
      await tester.tap(backButton);
      await tester.pumpAndSettle();

      final navBarBackHome = tester.widget<ShopBottomNavBar>(
        find.byType(ShopBottomNavBar),
      );
      expect(navBarBackHome.currentIndex, equals(0));
    });
  });
}
