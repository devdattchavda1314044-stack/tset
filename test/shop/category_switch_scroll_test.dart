import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/festive/products/festive_products_section.dart';
import 'package:main_user_app/Shop/header/delivery_summary.dart';
import 'package:main_user_app/Shop/header/header_section.dart';
import 'package:main_user_app/Shop/header/profile_icon.dart';
import 'package:main_user_app/Shop/header/search_field.dart';
import 'package:main_user_app/Shop/header/shopping_categories.dart';
import 'package:main_user_app/Shop/screen.dart';
import 'package:main_user_app/Shop/top_buys/top_buys.dart';
import 'package:main_user_app/Shop/widgets/sticky_search_bar/sticky_search_category_bar.dart';

/// Regression tests for the Shop screen's sticky category switch and for
/// the complete original header at launch.
///
/// Architecture behind the expected values (Option A+): the [HeaderSection]
/// is ALWAYS in the tree — a sticky switch never replaces it. While the
/// pinned bar is showing, the header's search/category pair merely stops
/// painting (`hideSearchAndCategories`), and the switch resets the scroll
/// to `_stickyResetOffset`: the offset where the scrolled header (reference
/// height 224) is exactly fully hidden behind the pinned bar — the header's
/// bottom edge coincides with the bar's bottom edge. On the default 400-wide
/// test surface (topInset 0):
///
/// * activation threshold:  `103·1 − (0 + 8) = 95`  logical px
/// * pinned bar bottom:     `0 + 8 + 114·1 = 122`   logical px
/// * sticky switch reset:   `224·1 − 122    = 102`  logical px
/// * reset − threshold:     `7·1 = 7 > 0` — the bar stays pinned right
///   after the reset, and scrolling up restores the full header.
///
/// The outer vertical scroll is driven deterministically with
/// [ScrollPosition.jumpTo] (same harness as
/// `sticky_search_category_bar_test.dart`) — every jump dispatches the
/// [ScrollUpdateNotification] the screen listens to. Category taps always
/// go through the pinned bar's row: while sticky the at-rest header pair is
/// Offstage and content headings are never category labels, so the scoped
/// finder is unambiguous.
///
/// The default test height is 800, not 900: the Party (TopBuys) content is
/// ~913 logical px tall, so at height 900 the max scroll extent (~77) would
/// be BELOW the reset target 102 and the offset would be clamped back — a
/// harness artifact, not a screen behavior. At height 800 the viewport is
/// ~736 px, the max extent ~177, leaving room for the 102 px reset target.
// `home_advertisement` was retired into a `banner` (doc 12 G4, §8 step G),
// so the first band of the compiled-in body is now FestiveProductsSection.
// It is used here purely as a positional landmark — the numbers below are
// the HEADER's height, not this band's — so the assertions are unchanged.
void main() {
  /// Pumps [ShopScreen] at `width × height` logical px (dpr 1) and returns
  /// the outer vertical scroll position. The outermost [Scrollable] in
  /// traversal order is the screen's vertical one.
  Future<ScrollPosition> pumpShopScreen(
    WidgetTester tester, {
    double width = 400,
    double height = 800,
  }) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = Size(width, height);
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MaterialApp(home: ShopScreen()));
    await tester.pump();

    final Finder outerScrollable = find.byType(Scrollable).first;
    return tester.state<ScrollableState>(outerScrollable).position;
  }

  /// A category label inside the pinned bar.
  Finder pinnedCategory(String label) {
    return find
        .descendant(
          of: find.byType(StickySearchCategoryBar),
          matching: find.text(label),
        )
        .first;
  }

  /// Activation threshold of the pinned bar (103 − topInset(0) − gap(8)).
  const double threshold = 95.0;

  /// Bottom edge of the pinned bar (topInset 0 + gap 8 + 114 · scale 1).
  const double barBottom = 122.0;

  /// Sticky switch reset target: 224·scale − bar height — the offset where
  /// the scrolled header is exactly fully hidden behind the pinned bar.
  const double resetOffset = 102.0;

  testWidgets(
      'LAUNCH REGRESSION: the complete original header (Blinkit, address, '
      'profile, search, categories) is visible at the normal top position',
      (tester) async {
    final ScrollPosition position = await pumpShopScreen(tester);

    // The screen starts at its normal initial top position — never jumped
    // to the sticky offset.
    expect(position.pixels, 0.0);
    expect(find.byType(StickySearchCategoryBar), findsNothing);

    // The full header is in the tree at its original geometry.
    expect(
      tester.getRect(find.byType(HeaderSection)),
      const Rect.fromLTWH(0, 0, 400, 224),
    );
    // Blinkit brand text.
    expect(find.text('Blinkit in'), findsOneWidget);
    // Delivery address/location section.
    expect(find.byType(DeliverySummary), findsOneWidget);
    expect(find.text('HOME - B/h nature park, 130 manas ⌄'), findsOneWidget);
    // Profile icon.
    expect(find.byType(ProfileIcon), findsOneWidget);
    // Search TextBox in its original spot.
    expect(
      tester.getRect(find.byType(SearchField)),
      const Rect.fromLTWH(13, 103, 374, 50),
    );
    // Horizontal Category Row in its original spot.
    expect(
      tester.getRect(find.byType(ShoppingCategories)),
      const Rect.fromLTWH(5, 169, 390, 48),
    );

    // The home content starts directly below the header.
    expect(tester.getTopLeft(find.byType(FestiveProductsSection)).dy, 224.0);
  });

  testWidgets(
      'switching category after deep scrolling starts the new content '
      'directly below the pinned bar (long → short)', (tester) async {
    final ScrollPosition position = await pumpShopScreen(tester);

    // Deep inside the All home content — the sticky bar is showing.
    position.jumpTo(600.0);
    await tester.pump();
    expect(find.byType(StickySearchCategoryBar), findsOneWidget);

    await tester.tap(pinnedCategory('Party'));
    await tester.pumpAndSettle();

    // The offset is corrected to the reset target: the scrolled header is
    // exactly fully hidden behind the pinned bar.
    expect(position.pixels, resetOffset);
    // The pinned bar survives the switch.
    expect(find.byType(StickySearchCategoryBar), findsOneWidget);
    // The first section sits exactly at the bar's bottom edge — no blank
    // space, nothing hidden behind the bar.
    expect(tester.getTopLeft(find.byType(TopBuysSection)).dy, barBottom);
    expect(
      tester.getTopLeft(find.byType(TopBuysSection)).dy,
      tester.getBottomLeft(find.byType(StickySearchCategoryBar)).dy,
    );
    // The header is NEVER replaced — it stays in the tree; exactly one
    // visible search/category pair: the pinned one (the header's pair is
    // Offstage but still laid out).
    expect(find.byType(HeaderSection), findsOneWidget);
    expect(find.byType(SearchField), findsOneWidget);
    expect(find.byType(ShoppingCategories), findsOneWidget);
    expect(find.byType(SearchField, skipOffstage: false), findsNWidgets(2));
    expect(
      tester.getRect(find.byType(StickySearchCategoryBar)),
      const Rect.fromLTWH(0, 0, 400, 122),
    );
    expect(
      tester.getRect(find.byType(SearchField)),
      const Rect.fromLTWH(13, 8, 374, 50),
    );
    expect(
      tester.getRect(find.byType(ShoppingCategories)),
      const Rect.fromLTWH(5, 74, 390, 48),
    );
  });

  testWidgets(
      'the first section of the new category is fully visible below the '
      'bar after deep scrolling (→ Electronics)', (tester) async {
    final ScrollPosition position = await pumpShopScreen(tester);

    position.jumpTo(600.0);
    await tester.pump();

    await tester.tap(pinnedCategory('Electronics'));
    await tester.pumpAndSettle();

    expect(position.pixels, resetOffset);
    expect(tester.getTopLeft(find.byType(TopBuysSection)).dy, barBottom);

    // The heading — the very first element of the section — is on screen
    // and not occluded by the bar.
    final Finder heading = find.text('Indulgent ice-cream you must try');
    expect(heading, findsOneWidget);
    expect(tester.getTopLeft(heading).dy, greaterThanOrEqualTo(barBottom));
    expect(tester.getTopLeft(heading).dy, lessThan(800.0));
  });

  testWidgets(
      'switching from a short to the long category resets to the home '
      'content start below the bar (short → long)', (tester) async {
    final ScrollPosition position = await pumpShopScreen(tester);

    position.jumpTo(threshold);
    await tester.pump();
    await tester.tap(pinnedCategory('Party'));
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(find.byType(TopBuysSection)).dy, barBottom);

    await tester.tap(pinnedCategory('All'));
    await tester.pumpAndSettle();

    expect(position.pixels, resetOffset);
    expect(find.byType(StickySearchCategoryBar), findsOneWidget);
    expect(find.byType(TopBuysSection), findsNothing);
    expect(tester.getTopLeft(find.byType(FestiveProductsSection)).dy, barBottom);
    expect(
      tester.getTopLeft(find.byType(FestiveProductsSection)).dy,
      tester.getBottomLeft(find.byType(StickySearchCategoryBar)).dy,
    );
  });

  testWidgets('repeated rapid category switching keeps the reset behavior',
      (tester) async {
    final ScrollPosition position = await pumpShopScreen(tester);

    position.jumpTo(threshold);
    await tester.pump();

    const categories = [
      'Party',
      'Electronics',
      'Beauty',
      'Gifting',
      'Decor',
      'All',
      'Party',
    ];
    for (final String label in categories) {
      await tester.tap(pinnedCategory(label));
      await tester.pumpAndSettle();
      expect(position.pixels, resetOffset, reason: 'after switching to $label');
      expect(
        find.byType(StickySearchCategoryBar),
        findsOneWidget,
        reason: 'after switching to $label',
      );
      final double firstSectionTop = label == 'All'
          ? tester.getTopLeft(find.byType(FestiveProductsSection)).dy
          : tester.getTopLeft(find.byType(TopBuysSection)).dy;
      expect(
        firstSectionTop,
        barBottom,
        reason: 'after switching to $label',
      );
    }

    // Interleaved with deep scrolling: the correction applies every time.
    position.jumpTo(600.0);
    await tester.pump();
    await tester.tap(pinnedCategory('Beauty'));
    await tester.pumpAndSettle();
    expect(position.pixels, resetOffset);
    expect(tester.getTopLeft(find.byType(TopBuysSection)).dy, barBottom);
  });

  testWidgets(
      'Android/system Back while sticky restores All at the content start '
      'below the bar', (tester) async {
    final ScrollPosition position = await pumpShopScreen(tester);

    position.jumpTo(threshold);
    await tester.pump();
    await tester.tap(pinnedCategory('Party'));
    await tester.pumpAndSettle();
    expect(find.byType(TopBuysSection), findsOneWidget);

    final dynamic widgetsAppState = tester.state(find.byType(WidgetsApp));
    await widgetsAppState.didPopRoute();
    await tester.pumpAndSettle();

    expect(find.byType(ShopScreen), findsOneWidget);
    expect(position.pixels, resetOffset);
    expect(find.byType(StickySearchCategoryBar), findsOneWidget);
    expect(find.byType(TopBuysSection), findsNothing);
    expect(tester.getTopLeft(find.byType(FestiveProductsSection)).dy, barBottom);
  });

  testWidgets(
      'SCROLL-BACK REGRESSION: scrolling back to the top after a sticky '
      'switch restores the complete original header', (tester) async {
    final ScrollPosition position = await pumpShopScreen(tester);

    position.jumpTo(threshold);
    await tester.pump();
    await tester.tap(pinnedCategory('Party'));
    await tester.pumpAndSettle();
    expect(position.pixels, resetOffset);
    expect(find.byType(StickySearchCategoryBar), findsOneWidget);

    // Just below the activation threshold the bar hands back to the
    // scrolling header — which paints its search + categories again.
    position.jumpTo(threshold - 0.1);
    await tester.pump();
    expect(find.byType(StickySearchCategoryBar), findsNothing);
    expect(find.byType(SearchField), findsOneWidget);
    // With the bar out of the paint tree but still Offstage in the Stack,
    // exactly two SearchFields exist: the restored header's and the bar's.
    expect(find.byType(SearchField, skipOffstage: false), findsNWidgets(2));

    // At the very top the complete original header is restored at its
    // original geometry.
    position.jumpTo(0.0);
    await tester.pump();
    expect(position.pixels, 0.0);
    expect(find.byType(StickySearchCategoryBar), findsNothing);
    expect(
      tester.getRect(find.byType(HeaderSection)),
      const Rect.fromLTWH(0, 0, 400, 224),
    );
    expect(find.text('Blinkit in'), findsOneWidget);
    expect(find.byType(DeliverySummary), findsOneWidget);
    expect(find.byType(ProfileIcon), findsOneWidget);
    expect(
      tester.getRect(find.byType(SearchField)),
      const Rect.fromLTWH(13, 103, 374, 50),
    );
    expect(
      tester.getRect(find.byType(ShoppingCategories)),
      const Rect.fromLTWH(5, 169, 390, 48),
    );
    // The content follows the header exactly.
    expect(tester.getTopLeft(find.byType(TopBuysSection)).dy, 224.0);
  });

  testWidgets(
      'the header is always in the tree: content top is linear in the '
      'scroll offset across the whole sticky region (no spacer swap jump)',
      (tester) async {
    final ScrollPosition position = await pumpShopScreen(tester);

    position.jumpTo(threshold);
    await tester.pump();
    await tester.tap(pinnedCategory('Party'));
    await tester.pumpAndSettle();

    // At every offset the Party content top == 224 − offset: the header is
    // never replaced by a spacer, so the content moves linearly with the
    // scroll — inside the sticky region, at its edge, and at rest.
    for (final double offset in const [
      resetOffset, // 102: bar pinned, header fully behind it.
      95.0, // threshold: bar pinned.
      50.0, // below threshold: header fully visible.
      0.0, // top: complete original header.
    ]) {
      position.jumpTo(offset);
      await tester.pump();
      expect(
        tester.getTopLeft(find.byType(TopBuysSection)).dy,
        224.0 - offset,
        reason: 'content top at offset $offset',
      );
      expect(
        find.byType(StickySearchCategoryBar),
        offset >= threshold ? findsOneWidget : findsNothing,
        reason: 'pinned bar at offset $offset',
      );
    }
  });

  testWidgets(
      'switching at the very top is a pure content swap (existing behavior '
      'unchanged)', (tester) async {
    final ScrollPosition position = await pumpShopScreen(tester);

    await tester.tap(find.text('Party').first);
    await tester.pumpAndSettle();
    expect(position.pixels, 0.0);
    expect(find.byType(StickySearchCategoryBar), findsNothing);
    expect(
      tester.getRect(find.byType(HeaderSection)),
      const Rect.fromLTWH(0, 0, 400, 224),
    );
    expect(tester.getTopLeft(find.byType(TopBuysSection)).dy, 224.0);

    // Scrolling away and back keeps the at-rest header (deactivation
    // behavior unchanged).
    position.jumpTo(50.0);
    await tester.pump();
    expect(find.byType(StickySearchCategoryBar), findsNothing);
    position.jumpTo(0.0);
    await tester.pump();
    expect(find.byType(StickySearchCategoryBar), findsNothing);
    expect(
      tester.getRect(find.byType(HeaderSection)),
      const Rect.fromLTWH(0, 0, 400, 224),
    );
  });

  testWidgets(
      'switching below the activation threshold preserves the current '
      'offset (no unnecessary scrolling, header not moved)', (tester) async {
    final ScrollPosition position = await pumpShopScreen(tester);

    // 50 < 95 — the header is still at rest, the bar is not pinned.
    position.jumpTo(50.0);
    await tester.pump();
    expect(find.byType(StickySearchCategoryBar), findsNothing);

    await tester.tap(find.text('Party').first);
    await tester.pumpAndSettle();

    // The offset and the at-rest header are kept; no pin, no reset.
    expect(position.pixels, 50.0);
    expect(find.byType(StickySearchCategoryBar), findsNothing);
    expect(find.byType(HeaderSection), findsOneWidget);
    expect(tester.getTopLeft(find.byType(TopBuysSection)).dy, 224.0 - 50.0);

    // Scrolling back to the top restores the header fully.
    position.jumpTo(0.0);
    await tester.pump();
    expect(find.byType(StickySearchCategoryBar), findsNothing);
    expect(
      tester.getRect(find.byType(HeaderSection)),
      const Rect.fromLTWH(0, 0, 400, 224),
    );
  });
}
