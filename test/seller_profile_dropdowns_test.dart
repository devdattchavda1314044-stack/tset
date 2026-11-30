import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/seller_profile/cover_identity_section.dart';
import 'package:main_user_app/Shop/seller_profile/quick_actions_section.dart';
import 'package:main_user_app/Shop/seller_profile/seller_profile_bottom_nav_bar.dart';
import 'package:main_user_app/Shop/seller_profile/seller_profile_screen.dart';
import 'package:main_user_app/Shop/seller_profile/seller_products_bottom_sheet.dart';
import 'package:main_user_app/Shop/seller_profile/seller_story_view_section.dart';
import 'package:main_user_app/Shop/seller_profile/sticky_header_section.dart';
import 'package:main_user_app/Shop/seller_profile/trending_products_section.dart';

/// Tests for the current Seller Profile screen.
///
/// The inline View Products / Offers dropdown sections were replaced in the
/// approved UI by a Trending Products grid and bottom-nav sheets. These tests
/// assert the current structure and behaviour; the bottom-nav sheet test at
/// the end still covers the View Products / View Offers flows.
void main() {
  Future<void> pumpScreen(WidgetTester tester, {Size size = const Size(1080, 4000)}) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());
    await tester.pumpWidget(const MaterialApp(home: SellerProfileScreen()));
    await tester.pumpAndSettle();
  }

  group('Seller Profile Screen', () {
    testWidgets('renders all visible sections in order', (tester) async {
      await pumpScreen(tester);

      expect(find.byType(CoverIdentitySection), findsOneWidget);
      expect(find.byType(QuickActionsSection), findsOneWidget);
      expect(find.byType(SellerStoryViewSection), findsOneWidget);
      expect(find.byType(TrendingProductsSection), findsOneWidget);
      expect(find.byType(SellerProfileBottomNavBar), findsOneWidget);

      // The removed inline dropdown UI must not reappear.
      expect(find.text('Seller Information'), findsNothing);
      expect(find.text('All products'), findsNothing);
      expect(find.text('Business information'), findsNothing);
      expect(find.text('Tap to collapse'), findsNothing);
      expect(find.text('Explore all products'), findsNothing);

      // Section order inside the scroll view is stable.
      final CustomScrollView view = tester.widget<CustomScrollView>(
        find.byType(CustomScrollView),
      );
      final List<Widget> slivers = view.slivers;
      int indexOf(Type t) => slivers.indexWhere((Widget w) {
            final Widget? child =
                w is SliverToBoxAdapter ? w.child : null;
            return child != null && child.runtimeType == t;
          });
      expect(indexOf(CoverIdentitySection), lessThan(indexOf(QuickActionsSection)));
      expect(indexOf(QuickActionsSection), lessThan(indexOf(SellerStoryViewSection)));
      expect(indexOf(SellerStoryViewSection), lessThan(indexOf(TrendingProductsSection)));
    });

    testWidgets('sticky header appears only after scrolling', (tester) async {
      await pumpScreen(tester, size: const Size(1080, 900));

      // At rest the sticky header is not part of the visible tree.
      expect(find.byType(StickyHeaderSection), findsNothing);

      await tester.drag(find.byType(CustomScrollView), const Offset(0, -300));
      await tester.pumpAndSettle();

      expect(find.byType(StickyHeaderSection), findsOneWidget);
    });

    testWidgets('trending products heading uses the Poppins display style',
        (tester) async {
      await pumpScreen(tester);

      final Text heading = tester.widget<Text>(find.descendant(
        of: find.byType(TrendingProductsSection),
        matching: find.text('Trending Products'),
      ));
      expect(heading.style?.fontFamily, 'Poppins');
      expect(heading.style?.fontWeight, FontWeight.w700);
      expect(heading.style?.color, const Color(0xFF363636));
    });

    testWidgets(
      'Bottom nav bar opens draggable bottom sheets for View Products and View Offers',
      (WidgetTester tester) async {
        await pumpScreen(tester, size: const Size(1080, 2400));

        await tester.tap(find.descendant(
          of: find.byType(SellerProfileBottomNavBar),
          matching: find.text('View Products'),
        ));
        await tester.pumpAndSettle();

        expect(find.byType(DraggableScrollableSheet), findsOneWidget);
        expect(find.descendant(
          of: find.byType(SellerProductsBottomSheet),
          matching: find.text('View Products'),
        ), findsOneWidget);

        await tester.tap(find.byIcon(Icons.close));
        await tester.pumpAndSettle();
        expect(find.byType(DraggableScrollableSheet), findsNothing);

        await tester.tap(find.text('View Offers'));
        await tester.pumpAndSettle();

        expect(find.byType(DraggableScrollableSheet), findsOneWidget);
        expect(find.text('View Offers'), findsNWidgets(2));

        await tester.tap(find.byIcon(Icons.close));
        await tester.pumpAndSettle();
        expect(find.byType(DraggableScrollableSheet), findsNothing);
      },
    );
  });
}
