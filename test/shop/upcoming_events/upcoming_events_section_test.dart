import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/screen.dart';
import 'package:main_user_app/Shop/top_buys/top_buys.dart';
import 'package:main_user_app/Shop/upcoming_events/upcoming_events_section.dart';

/// Tests for the `Upcoming events` section — Figma file `home screen`,
/// page `Page 2`, frame `10:5693` (400 × 134 at the reference width).
///
/// Reference geometry asserted here comes from the Figma layer data:
/// - section frame 400 × 134, fill #EBEBDF, clipped;
/// - background artwork (fill + 30 `Scalloped edge` ellipses) exported as
///   ONE PNG, rendered full-bleed;
/// - heading frame 292 × 17 at (54, 27): rule 52 × 1 — 9 — title — 9 —
///   rule 52 × 1, title Inter Bold 12px / 15px, letter-spacing 3;
/// - carousel at (13, 51), 502 × 64, gap 14, horizontally scrollable;
/// - cards 158 × 64, fill #F8F8FC, radius 13, padding 4, gap 10;
/// - details 65 × 48 at card-x 68: date Inter Regular 9px / 11px,
///   letter-spacing 0.3, #A18E45 at y 0; title Inter Bold 13px / 16px,
///   #303333 at y 16;
/// - chevron 11 × 11 at card-x 143, vertically centered.
void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();

    // Widget tests do not load pubspec fonts automatically; the heading,
    // date and title measurements depend on real Inter metrics.
    final FontLoader inter = FontLoader('Inter')
      ..addFont(rootBundle.load('assets/fonts/Inter-Variable.ttf'));
    await inter.load();
  });

  Finder assetImage(String path) {
    return find.byWidgetPredicate(
      (Widget w) =>
          w is Image &&
          w.image is AssetImage &&
          (w.image as AssetImage).assetName == path,
    );
  }

  Future<void> pumpSection(WidgetTester tester, {double width = 400}) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = Size(width, 300);
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(
              width: width,
              child: const UpcomingEventsSection(),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  Future<void> pumpShopScreen(
    WidgetTester tester, {
    double width = 400,
    double height = 900,
  }) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = Size(width, height);
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MaterialApp(home: ShopScreen()));
    await tester.pumpAndSettle();
  }

  testWidgets(
      'renders the exact Figma geometry at the 400px reference width',
      (tester) async {
    await pumpSection(tester);

    // ── Section frame 10:5693 — 400 × 134 ─────────────────────────────────
    expect(
      tester.getRect(find.byType(UpcomingEventsSection)),
      const Rect.fromLTWH(0, 0, 400, 134),
    );

    // ── Background artwork — one PNG, full bleed ──────────────────────────
    expect(
      tester.getRect(assetImage(UpcomingEventsSection.backgroundAsset)),
      const Rect.fromLTWH(0, 0, 400, 134),
    );

    // ── Heading 10:5724: rule — title — rule ──────────────────────────────
    final Finder heading = find.text('UPCOMING EVENTS');
    expect(heading, findsOneWidget);
    final Rect headingRect = tester.getRect(heading);
    expect(headingRect.left, 115); // 54 + 52 rule + 9 gap
    expect(headingRect.top, 28); // 27 + (17 frame − 15 line) / 2
    expect(headingRect.height, 15); // Figma AUTO line height
    expect(headingRect.width, closeTo(161, 5)); // Figma text node width

    final Finder rules = find.byWidgetPredicate(
      (Widget w) => w is Container && w.color == const Color(0xFF94958B),
    );
    expect(rules, findsNWidgets(2));
    expect(tester.getRect(rules.first), const Rect.fromLTWH(54, 35, 52, 1));
    expect(tester.getRect(rules.last), const Rect.fromLTWH(285, 35, 52, 1));

    // ── Cards 10:5729 / 10:5736 / 10:5743 — 158 × 64, gap 14 ──────────────
    final Finder cards = find.byType(UpcomingEventCard);
    expect(cards, findsNWidgets(3));
    expect(tester.getRect(cards.at(0)), const Rect.fromLTWH(13, 51, 158, 64));
    expect(tester.getRect(cards.at(1)), const Rect.fromLTWH(185, 51, 158, 64));
    expect(tester.getRect(cards.at(2)), const Rect.fromLTWH(357, 51, 158, 64));

    // ── Card 1 text — 29 OCT, THU / Karva Chauth ──────────────────────────
    expect(find.text('29 OCT, THU'), findsOneWidget);
    expect(tester.getTopLeft(find.text('29 OCT, THU')), const Offset(81, 59));
    expect(find.text('Karva\nChauth'), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('Karva\nChauth')),
      const Offset(81, 75), // details top 59 + title top 16
    );

    // ── Card 2 text — 8 NOV, SUN / Diwali ─────────────────────────────────
    expect(find.text('8 NOV, SUN'), findsOneWidget);
    expect(tester.getTopLeft(find.text('8 NOV, SUN')), const Offset(253, 59));
    expect(find.text('Diwali'), findsOneWidget);
    expect(tester.getTopLeft(find.text('Diwali')), const Offset(253, 75));

    // ── Illustrations 54 × 56 at card padding (4, 4) ──────────────────────
    expect(
      tester.getRect(assetImage(
          'assets/shop/upcoming_events/event_karva_chauth.png')),
      const Rect.fromLTWH(17, 55, 54, 56),
    );
    expect(
      tester.getRect(
          assetImage('assets/shop/upcoming_events/event_diwali.png')),
      const Rect.fromLTWH(189, 55, 54, 56),
    );
    expect(
      tester.getRect(
          assetImage('assets/shop/upcoming_events/event_puja_thali.png')),
      const Rect.fromLTWH(361, 55, 54, 56),
    );

    // ── Chevrons 11 × 11 at card-x 143, vertically centered ───────────────
    final Finder chevrons = assetImage(
        'assets/shop/upcoming_events/event_chevron_right.png');
    expect(chevrons, findsNWidgets(3));
    expect(tester.getRect(chevrons.at(0)), const Rect.fromLTWH(156, 77.5, 11, 11));
    expect(tester.getRect(chevrons.at(1)), const Rect.fromLTWH(328, 77.5, 11, 11));
    expect(tester.getRect(chevrons.at(2)), const Rect.fromLTWH(500, 77.5, 11, 11));

    // ── Typography — exact Figma styles ───────────────────────────────────
    final Text dateText = tester.widget<Text>(find.text('29 OCT, THU'));
    expect(dateText.style!.fontFamily, 'Inter');
    expect(dateText.style!.fontWeight, FontWeight.w400);
    expect(dateText.style!.fontSize, 9);
    expect(dateText.style!.letterSpacing, 0.3);
    expect(dateText.style!.color, const Color(0xFFA18E45));
    expect(dateText.style!.height, closeTo(11 / 9, 1e-9));

    final Text titleText = tester.widget<Text>(find.text('Karva\nChauth'));
    expect(titleText.style!.fontFamily, 'Inter');
    expect(titleText.style!.fontWeight, FontWeight.w700);
    expect(titleText.style!.fontSize, 13);
    expect(titleText.style!.height, closeTo(16 / 13, 1e-9));
    expect(titleText.style!.color, const Color(0xFF303333));

    final Text headingText = tester.widget<Text>(heading);
    expect(headingText.style!.fontFamily, 'Inter');
    expect(headingText.style!.fontWeight, FontWeight.w700);
    expect(headingText.style!.fontSize, 12);
    expect(headingText.style!.letterSpacing, 3);
    expect(headingText.style!.color, const Color(0xFF33382D));

    // ── Card chrome — fill, radius, padding, clip ─────────────────────────
    final Container firstCard = tester.widget<Container>(
      find.descendant(of: cards.at(0), matching: find.byType(Container)).first,
    );
    expect(firstCard.clipBehavior, Clip.hardEdge);
    expect(firstCard.padding, const EdgeInsets.all(4));
    final BoxDecoration decoration =
        firstCard.decoration! as BoxDecoration;
    expect(decoration.color, const Color(0xFFF8F8FC));
    expect(
      decoration.borderRadius,
      BorderRadius.circular(13),
    );

    // ── Third card keeps Figma's empty date/title nodes ───────────────────
    expect(kUpcomingEvents[2].date, '');
    expect(kUpcomingEvents[2].title, '');
    expect(find.text(''), findsNWidgets(2)); // the two empty text nodes
  });

  testWidgets('the events carousel scrolls horizontally and reveals the '
      'full third card', (tester) async {
    await pumpSection(tester);

    final Finder scrollable = find
        .descendant(
          of: find.byType(UpcomingEventsSection),
          matching: find.byType(Scrollable),
        )
        .first;
    final ScrollPosition position =
        tester.state<ScrollableState>(scrollable).position;

    // At rest: exactly the Figma state — content 502 wide, viewport 387
    // (400 − 13 left inset), third card clipped by the section edge.
    expect(position.pixels, 0.0);
    expect(position.maxScrollExtent, 502.0 - 387.0);

    await tester.drag(scrollable, const Offset(-120, 0));
    await tester.pump();
    expect(position.pixels, greaterThan(0));
  });

  testWidgets('scales all geometry and typography with the section width',
      (tester) async {
    const double width = 384; // device logical width on the SM-A736B
    const double scale = width / 400;
    await pumpSection(tester, width: width);

    expect(
      tester.getSize(find.byType(UpcomingEventsSection)),
      const Size(width, 134 * scale),
    );
    expect(
      tester.getRect(find.byType(UpcomingEventCard).at(0)),
      const Rect.fromLTWH(13 * scale, 51 * scale, 158 * scale, 64 * scale),
    );
    expect(
      tester.getRect(find.text('UPCOMING EVENTS')).left,
      closeTo((54 + 52 + 9) * scale, 1e-6),
    );

    final Text dateText = tester.widget<Text>(find.text('29 OCT, THU'));
    expect(dateText.style!.fontSize, 9 * scale);
    expect(dateText.style!.letterSpacing, 0.3 * scale);

    final Text titleText = tester.widget<Text>(find.text('Karva\nChauth'));
    expect(titleText.style!.fontSize, 13 * scale);
  });

  testWidgets(
      'appears immediately after Top Buys in every non-All category and '
      'never in the original All/Home content', (tester) async {
    await pumpShopScreen(tester);

    // All — the original Home content: the section must NOT be there.
    expect(find.byType(TopBuysSection), findsNothing);
    expect(find.byType(UpcomingEventsSection), findsNothing);

    for (final String category in <String>[
      'Party',
      'Electronics',
      'Beauty',
      'Gifting',
      'Decor',
    ]) {
      await tester.tap(find.text(category).first);
      await tester.pumpAndSettle();

      expect(find.byType(TopBuysSection), findsOneWidget, reason: category);
      expect(find.byType(UpcomingEventsSection), findsOneWidget,
          reason: category);

      // Immediately after Top Buys — no margin, no section in between.
      expect(
        tester.getTopLeft(find.byType(UpcomingEventsSection)).dy,
        tester.getBottomLeft(find.byType(TopBuysSection)).dy,
        reason: category,
      );
    }

    // Back to All — the section disappears with the non-All content.
    await tester.tap(find.text('All').first);
    await tester.pumpAndSettle();
    expect(find.byType(UpcomingEventsSection), findsNothing);
    expect(find.byType(TopBuysSection), findsNothing);
  });
}
