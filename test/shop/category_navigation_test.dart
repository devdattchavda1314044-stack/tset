import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/header/category_item.dart';
import 'package:main_user_app/Shop/header/category_selection_indicator.dart';
import 'package:main_user_app/Shop/header/header_section.dart';
import 'package:main_user_app/Shop/header/shopping_categories.dart';
import 'package:main_user_app/Shop/screen.dart';
import 'package:main_user_app/Shop/sub_home_screen.dart';
import 'package:main_user_app/Shop/top_buys/top_buys.dart';
import 'package:main_user_app/Shop/vouchers/zomato_vouchers_section.dart';

// `home_weekend_party_banner` was retired into a `banner` (doc 12 G4), so the
// "is the Home body showing?" probe below is a band that is still compiled in.
void main() {
  Finder indicatorFor(String label) {
    return find.descendant(
      of: find.ancestor(
        of: find.text(label),
        matching: find.byType(CategoryItem),
      ),
      matching: find.byType(CategorySelectionIndicator),
    );
  }

  group('Shop Category Navigation — Single Screen Tab Behavior', () {
    testWidgets('1. Initial screen selects All and displays original Home content', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: ShopScreen(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(ShopScreen), findsOneWidget);
      expect(find.byType(SubHomeScreen), findsNothing);
      expect(find.byType(HeaderSection), findsOneWidget);
      expect(find.byType(ZomatoVouchersSection), findsOneWidget);
      expect(find.byType(TopBuysSection), findsNothing);

      expect(indicatorFor('All'), findsOneWidget);
      expect(find.byType(CategorySelectionIndicator), findsOneWidget);
    });

    testWidgets('2. Clicking Party changes only the content below the header', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: ShopScreen(),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Party').first);
      await tester.pumpAndSettle();

      expect(find.byType(ShopScreen), findsOneWidget);
      expect(find.byType(SubHomeScreen), findsNothing);
      expect(find.byType(HeaderSection), findsOneWidget);
      expect(find.byType(TopBuysSection), findsOneWidget);
      expect(find.byType(ZomatoVouchersSection), findsNothing);

      expect(indicatorFor('Party'), findsOneWidget);
      expect(indicatorFor('All'), findsNothing);
      expect(find.byType(CategorySelectionIndicator), findsOneWidget);
    });

    testWidgets('3. Clicking Electronics changes the content without opening a new route', (
      WidgetTester tester,
    ) async {
      final navigatorObserver = _RouteObserver();
      await tester.pumpWidget(
        MaterialApp(
          navigatorObservers: [navigatorObserver],
          home: const ShopScreen(),
        ),
      );
      await tester.pumpAndSettle();

      final initialPushedCount = navigatorObserver.pushedRouteCount;

      await tester.tap(find.text('Electronics').first);
      await tester.pumpAndSettle();

      expect(navigatorObserver.pushedRouteCount, initialPushedCount);
      expect(find.byType(ShopScreen), findsOneWidget);
      expect(find.byType(SubHomeScreen), findsNothing);
      expect(find.byType(TopBuysSection), findsOneWidget);
      expect(indicatorFor('Electronics'), findsOneWidget);
    });

    testWidgets('4. Clicking Beauty, Gifting, and Decor updates the selected category correctly', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: ShopScreen(),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Beauty').first);
      await tester.pumpAndSettle();
      expect(indicatorFor('Beauty'), findsOneWidget);
      expect(find.byType(TopBuysSection), findsOneWidget);

      await tester.tap(find.text('Gifting').first);
      await tester.pumpAndSettle();
      expect(indicatorFor('Gifting'), findsOneWidget);
      expect(find.byType(TopBuysSection), findsOneWidget);

      await tester.tap(find.text('Decor').first);
      await tester.pumpAndSettle();
      expect(indicatorFor('Decor'), findsOneWidget);
      expect(find.byType(TopBuysSection), findsOneWidget);
    });

    testWidgets('5. Header and category row remain present after category switching', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: ShopScreen(),
        ),
      );
      await tester.pumpAndSettle();

      for (final label in ['Party', 'Electronics', 'Beauty', 'Gifting', 'Decor', 'All']) {
        await tester.tap(find.text(label).first);
        await tester.pumpAndSettle();

        expect(find.byType(HeaderSection), findsOneWidget);
        expect(find.byType(ShoppingCategories), findsWidgets);
        for (final item in ['All', 'Party', 'Electronics', 'Beauty', 'Gifting', 'Decor']) {
          expect(find.text(item), findsWidgets);
        }
      }
    });

    testWidgets('6. Only the currently selected category has an underline', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: ShopScreen(),
        ),
      );
      await tester.pumpAndSettle();

      for (final label in ['All', 'Party', 'Electronics', 'Beauty', 'Gifting', 'Decor']) {
        await tester.tap(find.text(label).first);
        await tester.pumpAndSettle();

        expect(find.byType(CategorySelectionIndicator), findsOneWidget);
        expect(indicatorFor(label), findsOneWidget);
      }
    });

    testWidgets('7. Clicking All from Party restores Home content and the All underline', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: ShopScreen(),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Party').first);
      await tester.pumpAndSettle();
      expect(find.byType(TopBuysSection), findsOneWidget);
      expect(find.byType(ZomatoVouchersSection), findsNothing);
      expect(indicatorFor('Party'), findsOneWidget);

      await tester.tap(find.text('All').first);
      await tester.pumpAndSettle();

      expect(find.byType(ZomatoVouchersSection), findsOneWidget);
      expect(find.byType(TopBuysSection), findsNothing);
      expect(indicatorFor('All'), findsOneWidget);
      expect(find.byType(CategorySelectionIndicator), findsOneWidget);
    });

    testWidgets('8. Pressing Android/system Back from Party returns to All', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: ShopScreen(),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Party').first);
      await tester.pumpAndSettle();
      expect(indicatorFor('Party'), findsOneWidget);
      expect(find.byType(TopBuysSection), findsOneWidget);

      final dynamic widgetsAppState = tester.state(find.byType(WidgetsApp));
      await widgetsAppState.didPopRoute();
      await tester.pumpAndSettle();

      expect(find.byType(ShopScreen), findsOneWidget);
      expect(find.byType(ZomatoVouchersSection), findsOneWidget);
      expect(find.byType(TopBuysSection), findsNothing);
      expect(indicatorFor('All'), findsOneWidget);
      expect(find.byType(CategorySelectionIndicator), findsOneWidget);
    });

    testWidgets('9. Pressing Back while All is selected preserves normal app back behavior', (
      WidgetTester tester,
    ) async {
      final navigatorKey = GlobalKey<NavigatorState>();
      await tester.pumpWidget(
        MaterialApp(
          navigatorKey: navigatorKey,
          home: const Scaffold(body: Text('Previous Screen')),
        ),
      );
      await tester.pumpAndSettle();

      navigatorKey.currentState!.push(
        MaterialPageRoute(builder: (context) => const ShopScreen()),
      );
      await tester.pumpAndSettle();

      expect(find.byType(ShopScreen), findsOneWidget);
      expect(find.text('Previous Screen'), findsNothing);

      final dynamic widgetsAppState = tester.state(find.byType(WidgetsApp));
      await widgetsAppState.didPopRoute();
      await tester.pumpAndSettle();

      expect(find.byType(ShopScreen), findsNothing);
      expect(find.text('Previous Screen'), findsOneWidget);
    });

    testWidgets('10. Repeated category switching does not create additional navigation routes', (
      WidgetTester tester,
    ) async {
      final navigatorObserver = _RouteObserver();
      await tester.pumpWidget(
        MaterialApp(
          navigatorObservers: [navigatorObserver],
          home: const ShopScreen(),
        ),
      );
      await tester.pumpAndSettle();

      final initialCount = navigatorObserver.pushedRouteCount;

      final categories = [
        'Party',
        'Electronics',
        'Beauty',
        'Gifting',
        'Decor',
        'All',
        'Party',
        'Beauty',
        'All',
      ];

      for (final cat in categories) {
        await tester.tap(find.text(cat).first);
        await tester.pumpAndSettle();
        expect(navigatorObserver.pushedRouteCount, initialCount);
      }

      expect(find.byType(ShopScreen), findsOneWidget);
      expect(find.byType(SubHomeScreen), findsNothing);
    });
  });
}

class _RouteObserver extends NavigatorObserver {
  int pushedRouteCount = 0;

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    pushedRouteCount++;
    super.didPush(route, previousRoute);
  }
}
