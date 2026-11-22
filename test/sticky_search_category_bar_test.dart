import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/festive/products/festive_products_section.dart';
import 'package:main_user_app/Shop/header/delivery_summary.dart';
import 'package:main_user_app/Shop/top_buys/top_buys.dart';
import 'package:main_user_app/Shop/header/header_section.dart';
import 'package:main_user_app/Shop/header/search_field.dart';
import 'package:main_user_app/Shop/header/shopping_categories.dart';
import 'package:main_user_app/Shop/screen.dart';
import 'package:main_user_app/Shop/widgets/sticky_search_bar/sticky_search_category_bar.dart';

/// Tests for the sticky SearchField + ShoppingCategories behavior of the
/// Shop screen (Option A+ from the sticky inspection report).
///
/// The outer vertical scroll is driven deterministically with
/// [ScrollPosition.jumpTo] — every jump dispatches the
/// [ScrollUpdateNotification] (depth 0) the screen listens to, so the exact
/// activation threshold (103 design units scaled, minus the bar's
/// status-bar inset + gap) can be asserted.
///
/// Covered: activation threshold, pinned geometry, single visible pair,
/// no layout shift, standalone HeaderSection unchanged, horizontal
/// scrolling (both rows, at rest and while pinned), landscape scaling,
/// and horizontal notifications never activating the sticky bar.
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
    double height = 900,
  }) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = Size(width, height);
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MaterialApp(home: ShopScreen()));
    await tester.pump();

    final Finder outerScrollable = find.byType(Scrollable).first;
    return tester.state<ScrollableState>(outerScrollable).position;
  }

  testWidgets('sticky bar is inactive at rest and the layout is unchanged',
      (tester) async {
    await pumpShopScreen(tester);

    // The overlay exists but is offstage → not visible before the threshold.
    expect(find.byType(StickySearchCategoryBar), findsNothing);
    expect(
      find.byType(StickySearchCategoryBar, skipOffstage: false),
      findsOneWidget,
    );

    // Exactly one visible pair — the originals, at their original spots.
    expect(find.byType(SearchField), findsOneWidget);
    expect(find.byType(ShoppingCategories), findsOneWidget);
    expect(
      tester.getRect(find.byType(SearchField)),
      const Rect.fromLTWH(13, 103, 374, 50),
    );
    expect(
      tester.getRect(find.byType(ShoppingCategories)),
      const Rect.fromLTWH(5, 169, 390, 48),
    );

    // No additional vertical space: header box 224 tall, ad directly under.
    expect(
      tester.getRect(find.byType(HeaderSection)),
      const Rect.fromLTWH(0, 0, 400, 224),
    );
    expect(
      tester.getBottomLeft(find.byType(HeaderSection)).dy,
      tester.getTopLeft(find.byType(FestiveProductsSection)).dy,
    );
  });

  testWidgets(
      'sticky bar activates exactly at the threshold '
      '(103 − topInset(0) − gap(8) = 95 logical px)', (tester) async {
    final ScrollPosition position = await pumpShopScreen(tester);

    position.jumpTo(94.9);
    await tester.pump();
    expect(find.byType(StickySearchCategoryBar), findsNothing);

    // Exactly here the original SearchField top (103 − 95 = 8) coincides
    // with the pinned bar's top (status-bar gap 8) — the pinned bar takes
    // over.
    position.jumpTo(95.0);
    await tester.pump();
    expect(find.byType(StickySearchCategoryBar), findsOneWidget);

    // Exactly one visible pair — the pinned one; the originals are Offstage
    // but still laid out inside the unchanged header.
    expect(find.byType(SearchField), findsOneWidget);
    expect(find.byType(ShoppingCategories), findsOneWidget);
    expect(find.byType(SearchField, skipOffstage: false), findsNWidgets(2));
    expect(find.byType(ShoppingCategories, skipOffstage: false), findsNWidgets(2));

    // DeliverySummary is never hidden.
    expect(find.byType(DeliverySummary), findsOneWidget);
  });

  testWidgets('pinned pair keeps the original geometry at the threshold',
      (tester) async {
    final ScrollPosition position = await pumpShopScreen(tester);

    position.jumpTo(95.0);
    await tester.pump();

    // Pinned positions relative to the viewport top: the SearchField sits
    // the 8 px status-bar gap below the top; the category row keeps the
    // original 16 px search-to-category gap (66 + 8 = 74). The bar widget
    // box includes its 8 px top padding (114 + 8 = 122).
    expect(
      tester.getRect(find.byType(SearchField)),
      const Rect.fromLTWH(13, 8, 374, 50),
    );
    expect(
      tester.getRect(find.byType(ShoppingCategories)),
      const Rect.fromLTWH(5, 74, 390, 48),
    );
    expect(
      tester.getRect(find.byType(StickySearchCategoryBar)),
      const Rect.fromLTWH(0, 0, 400, 122),
    );

    // The background window starts exactly at the original search row
    // (shifted up by 103 inside the bar → 8 − 103 = −95 on screen), so the
    // red gradient is continuous with the header remainder still visible
    // below the bar at this offset.
    final Finder bgBox = find
        .descendant(
          of: find.byType(StickySearchCategoryBar),
          matching: find.byType(FittedBox),
        )
        .first;
    expect(tester.getTopLeft(bgBox), const Offset(0, -95));
  });

  testWidgets('no additional vertical space while sticky', (tester) async {
    final ScrollPosition position = await pumpShopScreen(tester);

    expect(tester.getTopLeft(find.byType(FestiveProductsSection)).dy, 224);

    position.jumpTo(95.0);
    await tester.pump();

    // The header box is unchanged: its bottom is still exactly 224 − 95.
    expect(tester.getBottomLeft(find.byType(HeaderSection)).dy, 129);
    expect(tester.getTopLeft(find.byType(FestiveProductsSection)).dy, 129);
  });

  testWidgets('switching category while sticky keeps content directly below the bar',
      (tester) async {
    // Height 800: the short category content must have room for the reset
    // target (102) — see test/shop/category_switch_scroll_test.dart.
    final ScrollPosition position = await pumpShopScreen(tester, height: 800);

    position.jumpTo(95.0);
    await tester.pump();
    await tester.tap(find.text('Party').first);
    await tester.pumpAndSettle();

    expect(find.byType(StickySearchCategoryBar), findsOneWidget);
    // The offset is corrected to the reset target — the scrolled header is
    // exactly fully hidden behind the pinned bar (not preserved/clamped).
    expect(position.pixels, 102.0);
    expect(tester.getTopLeft(find.byType(TopBuysSection)).dy, 122.0);
    expect(tester.getTopLeft(find.byType(TopBuysSection)).dy,
        tester.getBottomLeft(find.byType(StickySearchCategoryBar)).dy);
  });

  testWidgets('deactivating restores the original widgets and positions',
      (tester) async {
    final ScrollPosition position = await pumpShopScreen(tester);

    position.jumpTo(95.0);
    await tester.pump();
    expect(find.byType(StickySearchCategoryBar), findsOneWidget);

    position.jumpTo(0.0);
    await tester.pump();
    expect(find.byType(StickySearchCategoryBar), findsNothing);
    expect(
      tester.getRect(find.byType(SearchField)),
      const Rect.fromLTWH(13, 103, 374, 50),
    );
    expect(
      tester.getRect(find.byType(ShoppingCategories)),
      const Rect.fromLTWH(5, 169, 390, 48),
    );
  });

  testWidgets('standalone HeaderSection renders unchanged; the hide flag '
      'only stops painting', (tester) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(400, 224);
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SizedBox(width: 400, height: 224, child: HeaderSection()),
        ),
      ),
    );
    await tester.pump();

    expect(
      tester.getRect(find.byType(SearchField)),
      const Rect.fromLTWH(13, 103, 374, 50),
    );
    expect(
      tester.getRect(find.byType(ShoppingCategories)),
      const Rect.fromLTWH(5, 169, 390, 48),
    );

    // With the sticky flag on: the pair stops painting, but the header box
    // and DeliverySummary keep their exact geometry.
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 400,
            height: 224,
            child: HeaderSection(hideSearchAndCategories: true),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(
      tester.getRect(find.byType(HeaderSection)),
      const Rect.fromLTWH(0, 0, 400, 224),
    );
    expect(find.byType(DeliverySummary), findsOneWidget);
    expect(find.byType(SearchField), findsNothing);
    expect(find.byType(SearchField, skipOffstage: false), findsOneWidget);
    expect(find.byType(ShoppingCategories), findsNothing);
    expect(
      find.byType(ShoppingCategories, skipOffstage: false),
      findsOneWidget,
    );
  });

  testWidgets('the category row keeps its horizontal scrolling — standalone '
      'and inside the pinned bar', (tester) async {
    // NOTE: the whole Shop screen is not pumped at narrow widths here: the
    // DeliveryAddressSection already overflows its 70 px slot at such widths
    // (pre-existing behavior, unrelated to the sticky bar). The horizontal
    // scrolling of the row itself is verified with the same standalone
    // harness the ShoppingCategories tests use.
    Widget host(Widget child) {
      return MaterialApp(
        home: Scaffold(
          body: SizedBox(width: 200, child: Align(child: child)),
        ),
      );
    }

    // ── Original row at width 200 → horizontal scrollable, still scrolls ──
    await tester.pumpWidget(host(const ShoppingCategories()));
    await tester.pump();
    final Finder catsScroller = find
        .descendant(
          of: find.byType(ShoppingCategories),
          matching: find.byType(Scrollable),
        )
        .first;
    expect(
      tester.state<ScrollableState>(catsScroller).position.pixels,
      0.0,
    );

    await tester.drag(catsScroller, const Offset(-60, 0));
    await tester.pump();
    expect(
      tester.state<ScrollableState>(catsScroller).position.pixels,
      greaterThan(0),
    );

    // ── Pinned bar at width 200 → its row scrolls horizontally too ────────
    await tester.pumpWidget(host(const StickySearchCategoryBar()));
    await tester.pump();

    final Finder pinnedCats = find
        .descendant(
          of: find.byType(StickySearchCategoryBar),
          matching: find.byType(ShoppingCategories),
        );
    final Finder pinnedScroller = find
        .descendant(
          of: pinnedCats,
          matching: find.byType(Scrollable),
        )
        .first;
    expect(
      tester.state<ScrollableState>(pinnedScroller).position.pixels,
      0.0,
    );

    await tester.drag(pinnedScroller, const Offset(-40, 0));
    await tester.pump();
    expect(
      tester.state<ScrollableState>(pinnedScroller).position.pixels,
      greaterThan(0),
    );
  });

  testWidgets('horizontal carousel notifications do not activate the bar '
      'and vertical notifications do', (tester) async {
    final ScrollPosition position = await pumpShopScreen(tester);

    // The featured-this-week carousel is a horizontal scrollable at 400.
    final Finder carouselScroller = find
        .descendant(
          of: find.byType(SingleChildScrollView),
          matching: find.byType(Scrollable),
        )
        .first;

    await tester.drag(carouselScroller, const Offset(-80, 0));
    await tester.pump();
    expect(find.byType(StickySearchCategoryBar), findsNothing);
    expect(position.pixels, 0);

    // A real vertical update on the outer scroll activates the bar.
    position.jumpTo(95.0);
    await tester.pump();
    expect(find.byType(StickySearchCategoryBar), findsOneWidget);
  });

  testWidgets('landscape scaling and threshold are correct', (tester) async {
    // 850 wide → landscape branch: scale = 850/400 = 2.125.
    final ScrollPosition position = await pumpShopScreen(
      tester,
      width: 850,
      height: 400,
    );
    const double scale = 2.125;

    // At rest: original positions scaled, header height 224·scale.
    expect(
      tester.getRect(find.byType(HeaderSection)),
      Rect.fromLTWH(0, 0, 850, 224 * scale),
    );
    expect(
      tester.getRect(find.byType(SearchField)),
      Rect.fromLTWH(
        13 * scale,
        103 * scale,
        850 - 2 * 13 * scale,
        50 * scale,
      ),
    );
    expect(
      tester.getRect(find.byType(ShoppingCategories)),
      Rect.fromLTWH(
        5 * scale,
        169 * scale,
        850 - 2 * 5 * scale,
        48 * scale,
      ),
    );
    expect(tester.getTopLeft(find.byType(FestiveProductsSection)).dy,
        closeTo(224 * scale, 0.001));

    // Just below the scaled threshold (103·scale − gap): still the
    // original pair.
    position.jumpTo(103.0 * scale - 8 - 0.001);
    await tester.pump();
    expect(find.byType(StickySearchCategoryBar), findsNothing);

    // Exactly at the threshold the pinned pair takes over with the scaled
    // geometry (content height 114·scale = 242.25, plus the 8 px gap the
    // bar adds above its content → 250.25 box).
    position.jumpTo(103.0 * scale - 8);
    await tester.pump();
    expect(find.byType(StickySearchCategoryBar), findsOneWidget);
    expect(
      tester.getRect(find.byType(StickySearchCategoryBar)),
      Rect.fromLTWH(0, 0, 850, 114 * scale + 8),
    );
    expect(
      tester.getRect(find.byType(SearchField)),
      Rect.fromLTWH(
        13 * scale,
        8,
        850 - 2 * 13 * scale,
        50 * scale,
      ),
    );
    expect(
      tester.getRect(find.byType(ShoppingCategories)),
      Rect.fromLTWH(
        5 * scale,
        66 * scale + 8,
        850 - 2 * 5 * scale,
        48 * scale,
      ),
    );
  });
}
