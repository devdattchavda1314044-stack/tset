import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/curated_gift_boxes/curated_gift_boxes_section.dart';
import 'package:main_user_app/Shop/screen.dart';
import 'package:main_user_app/Shop/top_buys/top_buys.dart';
import 'package:main_user_app/Shop/upcoming_events/upcoming_events_section.dart';

/// Tests for the `Curated gift boxes` section — Figma file `home screen`,
/// Page 2, frame `10:5750` (400 × 616 at the reference width).
///
/// Reference geometry asserted here comes from the Figma layer data:
/// - section 400 × 616, white fill, clipped;
/// - title 375 × 21 at (13, 29), Inter Extra Bold 17.5px / 21px;
/// - `Gift selection` 374 × 309 at (13, 60), gap 13;
/// - `More gift boxes` 374 × 262 at (13, 389), gap 13, clipped by the
///   section at y = 616;
/// - cards 116 wide, vertical gap 0, exact hug heights 309 / 294 / 309 and
///   261 / 261 / 262;
/// - media 116 × 169, fill #F8F8FC, stroke #E7E8EE 1px, radius 12;
/// - photo 116 × 133; quantity row 116 × 36 with 6px left padding;
/// - ADD button 57 × 36, radius 8, stroke #579C42;
/// - price row 116 × 29, gap 3; offer 116 × 14; name 116 wide / 15px line;
/// - rating 20 high, stars 13px / 16px, letter-spacing −1, #F7CB49;
/// - delivery 14 high; explore chip 18 high, radius 2, padding 4.
void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();

    // Widget tests do not load pubspec fonts automatically; all Figma text
    // measurements depend on real Inter metrics.
    final FontLoader inter = FontLoader('Inter')
      ..addFont(rootBundle.load('assets/fonts/Inter-Variable.ttf'));
    await inter.load();
  });

  Finder assetImage(String path) {
    return find.byWidgetPredicate((Widget w) {
      if (w is! Image) return false;
      // cacheWidth wraps the source in ResizeImage; unwrap before checking.
      final ImageProvider provider =
          w.image is ResizeImage ? (w.image as ResizeImage).imageProvider : w.image;
      return provider is AssetImage && provider.assetName == path;
    });
  }

  /// Containers that carry a given fill (either via `color` or decoration).
  Finder containerWithFill(Color color) {
    return find.byWidgetPredicate((Widget w) {
      if (w is! Container) return false;
      if (w.color == color) return true;
      final Decoration? decoration = w.decoration;
      return decoration is BoxDecoration && decoration.color == color;
    });
  }

  /// Containers whose decoration has a given border color.
  Finder containerWithBorder(Color color) {
    return find.byWidgetPredicate((Widget w) {
      if (w is! Container) return false;
      final Decoration? decoration = w.decoration;
      if (decoration is! BoxDecoration) return false;
      final BoxBorder? border = decoration.border;
      if (border is! Border) return false;
      return border.top.color == color;
    });
  }

  Future<void> pumpSection(WidgetTester tester, {double width = 400}) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = Size(width, 700);
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(
              width: width,
              child: const CuratedGiftBoxesSection(),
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

  testWidgets('renders the exact section, title and card geometry at 400',
      (tester) async {
    await pumpSection(tester);

    // ── Section frame 10:5750 — 400 × 616, white, clipped ─────────────────
    expect(
      tester.getRect(find.byType(CuratedGiftBoxesSection)),
      const Rect.fromLTWH(0, 0, 400, 616),
    );
    final Finder sectionStack = find
        .descendant(
          of: find.byType(CuratedGiftBoxesSection),
          matching: find.byType(Stack),
        )
        .first;
    expect(tester.widget<Stack>(sectionStack).clipBehavior, Clip.hardEdge);
    final Finder whiteFill = find.byWidgetPredicate(
      (Widget w) => w is ColoredBox && w.color == const Color(0xFFFFFFFF),
    );
    expect(whiteFill, findsOneWidget);
    expect(
      tester.getRect(whiteFill),
      const Rect.fromLTWH(0, 0, 400, 616),
    );

    // ── Section title 10:5751 — 375 × 21 at (13, 29) ──────────────────────
    final Finder title =
        find.text('Gift them a curated box of indulgence');
    expect(title, findsOneWidget);
    final Rect titleRect = tester.getRect(title);
    expect(titleRect.left, 13);
    expect(titleRect.top, 29);
    expect(titleRect.height, 21);
    // Figma's text box is 375 wide (fixed width, left aligned); the rendered
    // glyph run is ~323, so Flutter's hugging width must not exceed the box.
    expect(titleRect.width, lessThanOrEqualTo(375));
    expect(titleRect.width, greaterThan(300));

    // ── Cards: row 1 at y60, row 2 at y389, gap 13 ────────────────────────
    final Finder cards = find.byType(CuratedGiftBoxCard);
    expect(cards, findsNWidgets(6));
    expect(tester.getRect(cards.at(0)),
        const Rect.fromLTWH(13, 60, 116, 309));
    expect(tester.getRect(cards.at(1)),
        const Rect.fromLTWH(142, 60, 116, 294));
    expect(tester.getRect(cards.at(2)),
        const Rect.fromLTWH(271, 60, 116, 309));
    expect(tester.getRect(cards.at(3)),
        const Rect.fromLTWH(13, 389, 116, 261));
    expect(tester.getRect(cards.at(4)),
        const Rect.fromLTWH(142, 389, 116, 261));
    expect(tester.getRect(cards.at(5)),
        const Rect.fromLTWH(271, 389, 116, 262));

    // The second row would end at y651; the section clips it at y616.
    expect(tester.getRect(cards.at(3)).bottom, greaterThan(616));
    expect(tester.getRect(cards.at(5)).bottom, greaterThan(616));
  });

  testWidgets('renders every child layer at its exact Figma position',
      (tester) async {
    await pumpSection(tester);

    // ── Product photographs 116 × 133 at each card origin ─────────────────
    final Map<String, Rect> photos = <String, Rect>{
      'assets/shop/curated_gift_boxes/product_kitkat_gift_pack.png':
          const Rect.fromLTWH(13, 60, 116, 133),
      'assets/shop/curated_gift_boxes/product_farmley_date_bites.png':
          const Rect.fromLTWH(142, 60, 116, 133),
      'assets/shop/curated_gift_boxes/product_beyond_snack_banana_chips.png':
          const Rect.fromLTWH(271, 60, 116, 133),
      'assets/shop/curated_gift_boxes/product_4700bc_nutty.png':
          const Rect.fromLTWH(13, 389, 116, 133),
      'assets/shop/curated_gift_boxes/product_open_secret.png':
          const Rect.fromLTWH(142, 389, 116, 133),
      'assets/shop/curated_gift_boxes/product_bakers_dozen_dark_chocolate.png':
          const Rect.fromLTWH(271, 389, 116, 133),
    };
    photos.forEach((String path, Rect rect) {
      final Finder image = assetImage(path);
      expect(image, findsOneWidget, reason: path);
      expect(tester.getRect(image), rect, reason: path);
      expect(tester.widget<Image>(image).fit, BoxFit.fill);
    });

    // ── Media clipping and border ─────────────────────────────────────────
    final Finder mediaClips = find.descendant(
      of: find.byType(CuratedGiftBoxCard),
      matching: find.byType(ClipRRect),
    );
    expect(mediaClips, findsNWidgets(6));
    for (int i = 0; i < 6; i++) {
      expect(
        tester.widget<ClipRRect>(mediaClips.at(i)).borderRadius,
        BorderRadius.circular(12),
      );
    }
    final Finder mediaBorders = find.byWidgetPredicate((Widget w) {
      if (w is! DecoratedBox) return false;
      final Decoration d = w.decoration;
      if (d is! BoxDecoration) return false;
      final BoxBorder? b = d.border;
      return b is Border && b.top.color == const Color(0xFFE7E8EE);
    });
    expect(mediaBorders, findsNWidgets(6));
    expect(
      (tester.widget<DecoratedBox>(mediaBorders.first).decoration
              as BoxDecoration)
          .border!
          .top
          .width,
      1,
    );

    // ── Quantity / volume / ADD ───────────────────────────────────────────
    expect(find.text('181.5 g'), findsOneWidget);
    expect(tester.getTopLeft(find.text('181.5 g')), const Offset(19, 200));
    expect(find.text('15 pcs'), findsOneWidget);
    expect(tester.getTopLeft(find.text('15 pcs')), const Offset(19, 211));
    expect(find.text('200 g'), findsOneWidget);
    expect(find.text('121 g'), findsOneWidget);
    expect(find.text('100 g'), findsNWidgets(2));

    final Finder addButtons = containerWithBorder(const Color(0xFF579C42));
    expect(addButtons, findsNWidgets(6));
    const List<Rect> buttonRects = <Rect>[
      Rect.fromLTWH(72, 193, 57, 36),
      Rect.fromLTWH(201, 193, 57, 36),
      Rect.fromLTWH(330, 193, 57, 36),
      Rect.fromLTWH(72, 522, 57, 36),
      Rect.fromLTWH(201, 522, 57, 36),
      Rect.fromLTWH(330, 522, 57, 36),
    ];
    for (int i = 0; i < 6; i++) {
      expect(tester.getRect(addButtons.at(i)), buttonRects[i], reason: '$i');
    }
    final Finder addTexts = find.text('ADD');
    expect(addTexts, findsNWidgets(6));
    const List<Offset> addTops = <Offset>[
      Offset(87, 203.5),
      Offset(216, 198),
      Offset(345, 203.5),
      Offset(87, 527),
      Offset(216, 527),
      Offset(345, 527),
    ];
    for (int i = 0; i < 6; i++) {
      final Offset topLeft = tester.getTopLeft(addTexts.at(i));
      expect(topLeft.dx, closeTo(addTops[i].dx, 2), reason: 'ADD x $i');
      expect(topLeft.dy, addTops[i].dy, reason: 'ADD y $i');
    }
    // Figma shows "3 options" on Farmley, 4700BC, Open Secret and Baker's.
    final Finder options = find.text('3 options');
    expect(options, findsNWidgets(4));
    const List<Offset> optionTops = <Offset>[
      Offset(211.5, 214),
      Offset(82.5, 543),
      Offset(211.5, 543),
      Offset(340.5, 543),
    ];
    for (int i = 0; i < 4; i++) {
      final Offset topLeft = tester.getTopLeft(options.at(i));
      expect(topLeft.dx, closeTo(optionTops[i].dx, 2), reason: 'options x $i');
      expect(topLeft.dy, optionTops[i].dy, reason: 'options y $i');
    }

    // ── Prices and MRP ────────────────────────────────────────────────────
    expect(tester.getTopLeft(find.text('₹149')), const Offset(13, 232));
    expect(tester.getTopLeft(find.text('₹331')), const Offset(142, 232));
    expect(tester.getTopLeft(find.text('₹72')), const Offset(271, 232));
    expect(tester.getTopLeft(find.text('₹177')), const Offset(15, 561));
    expect(tester.getTopLeft(find.text('₹249')), const Offset(144, 561));
    expect(tester.getTopLeft(find.text('₹119')), const Offset(271, 561));
    for (final String price in <String>['₹149', '₹331', '₹72', '₹177',
        '₹249', '₹119']) {
      expect(tester.getSize(find.text(price)).height, 23, reason: price);
    }
    final Finder highlights = containerWithFill(const Color(0xFFF8D961));
    expect(highlights, findsNWidgets(2));
    expect(tester.getRect(highlights.at(0)).top, 561);
    expect(tester.getRect(highlights.at(1)).top, 561);
    expect(tester.getRect(highlights.at(0)).height, 23);

    // MRP x depends on the measured width of the 19px price text; Figma puts
    // ₹200 at x62 (card x13 + price 46 + gap 3). Allow for font metric drift.
    final Map<String, Offset> mrpTops = <String, Offset>{
      '₹200': const Offset(62, 238),
      '₹425': const Offset(191, 238),
      '₹80': const Offset(309, 238),
      '₹250': const Offset(64, 567),
      '₹350': const Offset(198, 567),
    };
    mrpTops.forEach((String mrp, Offset expected) {
      final Offset topLeft = tester.getTopLeft(find.text(mrp));
      expect(topLeft.dx, closeTo(expected.dx, 4), reason: mrp);
      expect(topLeft.dy, expected.dy, reason: mrp);
    });

    // ── Offer / product name ──────────────────────────────────────────────
    expect(tester.getTopLeft(find.text('25% OFF on MRP')),
        const Offset(13, 258));
    expect(tester.getTopLeft(find.text('22% OFF on MRP')),
        const Offset(142, 258));
    expect(tester.getTopLeft(find.text('10% OFF on MRP')),
        const Offset(271, 258));
    expect(tester.getTopLeft(find.text('Lowest in 30 days').at(0)),
        const Offset(13, 587));
    expect(tester.getTopLeft(find.text('Lowest in 30 days').at(1)),
        const Offset(142, 587));

    final Finder kitkatName =
        find.text('Nestlé KitKat 2F\nMini Chocolate\nGift Pack');
    expect(tester.getRect(kitkatName),
        const Rect.fromLTWH(13, 272, 116, 45));
    expect(
      tester.getRect(find.text('Farmley Classic\nDelight Date Bites')),
      const Rect.fromLTWH(142, 272, 116, 30),
    );
    expect(
      tester.getRect(find.text(
          'Beyond Snack\nNendran Banana\nChips Party Pack')),
      const Rect.fromLTWH(271, 272, 116, 45),
    );
    expect(tester.getRect(find.text('4700BC Nutty')),
        const Rect.fromLTWH(13, 601, 116, 15));
    expect(tester.getRect(find.text('Open Secret')),
        const Rect.fromLTWH(142, 601, 116, 15));
    expect(
      tester.getRect(find.text('The Baker’s Dozen\nDark Chocolate')),
      const Rect.fromLTWH(271, 587, 116, 30),
    );

    // ── Ratings ───────────────────────────────────────────────────────────
    final Finder stars = find.text('★★★★◐');
    expect(stars, findsNWidgets(6));
    const List<double> starTops = <double>[319, 304, 319, 618, 618, 619];
    for (int i = 0; i < 6; i++) {
      expect(tester.getTopLeft(stars.at(i)).dy, starTops[i], reason: '$i');
      expect(tester.getSize(stars.at(i)).height, 16);
      expect(tester.getSize(stars.at(i)).width, closeTo(63, 8));
    }
    // Star glyphs fall back outside Inter and render ~5px narrower than the
    // Figma 63px run, so the review count can shift left slightly.
    final Map<String, Offset> reviewTops = <String, Offset>{
      '17,725': const Offset(79, 323),
      '22,432': const Offset(208, 308),
      '10,803': const Offset(337, 323),
    };
    reviewTops.forEach((String count, Offset expected) {
      final Offset topLeft = tester.getTopLeft(find.text(count));
      expect(topLeft.dx, closeTo(expected.dx, 8), reason: count);
      expect(topLeft.dy, expected.dy, reason: count);
    });

    // ── Delivery / stock ──────────────────────────────────────────────────
    final Finder timers = assetImage(
        'assets/shop/curated_gift_boxes/icon_timer.png');
    expect(timers, findsNWidgets(6));
    const List<Offset> timerTops = <Offset>[
      Offset(13, 340),
      Offset(142, 325),
      Offset(271, 340),
      Offset(13, 639),
      Offset(142, 639),
      Offset(271, 640),
    ];
    for (int i = 0; i < 6; i++) {
      expect(tester.getTopLeft(timers.at(i)), timerTops[i], reason: '$i');
      expect(tester.getSize(timers.at(i)), const Size(8, 8));
    }
    expect(find.text('8 mins'), findsNWidgets(6));
    expect(tester.getTopLeft(find.text('8 mins').at(0)), const Offset(24, 339));
    expect(tester.getTopLeft(find.text('8 mins').at(2)), const Offset(282, 339));
    final Finder battery = assetImage(
        'assets/shop/curated_gift_boxes/icon_battery_low.png');
    expect(battery, findsOneWidget);
    expect(tester.getTopLeft(battery), const Offset(312, 337));
    expect(tester.getSize(battery), const Size(14, 14));
    expect(tester.getTopLeft(find.text('3 left')), const Offset(329, 339));

    // ── Explore chips (third More card chip is outside its clip) ──────────
    final Finder seeMore = find.text('See more like this ▸');
    expect(seeMore, findsNWidgets(2));
    final Finder allDates = find.text('All Dates ▸');
    expect(allDates, findsOneWidget);
    final Finder chips = containerWithFill(const Color(0xFFE9FDEF));
    expect(chips, findsNWidgets(3));
    expect(tester.getRect(chips.at(0)).top, 351);
    expect(tester.getRect(chips.at(0)).height, 18);
    expect(tester.getRect(chips.at(0)).width, closeTo(73, 8));
    expect(tester.getRect(chips.at(1)).top, 336);
    expect(tester.getRect(chips.at(1)).width, closeTo(43, 8));
    expect(tester.getRect(chips.at(2)).top, 351);
    expect(tester.getTopLeft(seeMore.at(0)), const Offset(17, 351));
    expect(tester.getTopLeft(allDates), const Offset(146, 336));
  });

  testWidgets('uses the exact Figma typography, colors and chrome',
      (tester) async {
    await pumpSection(tester);

    final Text title =
        tester.widget<Text>(find.text('Gift them a curated box of indulgence'));
    expect(title.style!.fontFamily, 'Inter');
    expect(title.style!.fontWeight, FontWeight.w800);
    expect(title.style!.fontSize, 17.5);
    expect(title.style!.height, closeTo(21 / 17.5, 1e-9));
    expect(title.style!.letterSpacing, 0);
    expect(title.style!.color, const Color(0xFF303333));

    final Text price = tester.widget<Text>(find.text('₹177'));
    expect(price.style!.fontFamily, 'Inter');
    expect(price.style!.fontWeight, FontWeight.w700);
    expect(price.style!.fontSize, 19);
    expect(price.style!.height, closeTo(23 / 19, 1e-9));
    expect(price.style!.color, const Color(0xFF303333));

    final Text offer = tester.widget<Text>(find.text('25% OFF on MRP'));
    expect(offer.style!.fontWeight, FontWeight.w700);
    expect(offer.style!.fontSize, 9);
    expect(offer.style!.height, closeTo(14 / 9, 1e-9));
    expect(offer.style!.color, const Color(0xFF438CE8));

    final Text name = tester.widget<Text>(
        find.text('Nestlé KitKat 2F\nMini Chocolate\nGift Pack'));
    expect(name.style!.fontWeight, FontWeight.w400);
    expect(name.style!.fontSize, 13);
    expect(name.style!.height, closeTo(15 / 13, 1e-9));
    expect(name.style!.color, const Color(0xFF303333));

    final Text stars = tester.widget<Text>(find.text('★★★★◐').first);
    expect(stars.style!.fontWeight, FontWeight.w400);
    expect(stars.style!.fontSize, 13);
    expect(stars.style!.height, closeTo(16 / 13, 1e-9));
    expect(stars.style!.letterSpacing, -1);
    expect(stars.style!.color, const Color(0xFFF7CB49));

    final Text review = tester.widget<Text>(find.text('17,725'));
    expect(review.style!.fontSize, 7);
    expect(review.style!.height, closeTo(8 / 7, 1e-9));
    expect(review.style!.color, const Color(0xFF78808B));

    final Text quantity = tester.widget<Text>(find.text('181.5 g'));
    expect(quantity.style!.fontWeight, FontWeight.w700);
    expect(quantity.style!.fontSize, 9);
    expect(quantity.style!.height, closeTo(11 / 9, 1e-9));

    final Text add = tester.widget<Text>(find.text('ADD').first);
    expect(add.style!.fontWeight, FontWeight.w700);
    expect(add.style!.fontSize, 12);
    expect(add.style!.height, closeTo(15 / 12, 1e-9));
    expect(add.style!.color, const Color(0xFF579C42));

    final Text options = tester.widget<Text>(find.text('3 options').first);
    expect(options.style!.fontWeight, FontWeight.w400);
    expect(options.style!.fontSize, 8);
    expect(options.style!.height, closeTo(10 / 8, 1e-9));
    expect(options.style!.color, const Color(0xFF579C42));

    final Text delivery = tester.widget<Text>(find.text('8 mins').first);
    expect(delivery.style!.fontWeight, FontWeight.w700);
    expect(delivery.style!.fontSize, 8);
    expect(delivery.style!.height, closeTo(10 / 8, 1e-9));
    expect(delivery.style!.color, const Color(0xFF78808B));

    final Text stock = tester.widget<Text>(find.text('3 left'));
    expect(stock.style!.fontWeight, FontWeight.w400);
    expect(stock.style!.fontSize, 8);
    expect(stock.style!.height, closeTo(10 / 8, 1e-9));

    final Text chip = tester.widget<Text>(find.text('See more like this ▸').first);
    expect(chip.style!.fontWeight, FontWeight.w700);
    expect(chip.style!.fontSize, 7);
    expect(chip.style!.height, closeTo(8 / 7, 1e-9));
    expect(chip.style!.color, const Color(0xFF607B71));

    // Chip chrome: #E9FDEF fill, #A3E6B5 1px foreground stroke, radius 2.
    final Finder chips = containerWithFill(const Color(0xFFE9FDEF));
    final Container chipContainer = tester.widget<Container>(chips.first);
    final BoxDecoration chipDecoration =
        chipContainer.decoration! as BoxDecoration;
    expect(chipDecoration.borderRadius, BorderRadius.circular(2));
    final BoxDecoration chipForeground =
        chipContainer.foregroundDecoration! as BoxDecoration;
    final Border chipBorder = chipForeground.border! as Border;
    expect(chipBorder.top.color, const Color(0xFFA3E6B5));
    expect(chipBorder.top.width, 1);
    expect(chipContainer.padding, const EdgeInsets.symmetric(horizontal: 4));

    // ADD chrome: white fill, #579C42 1px border, radius 8.
    final Finder buttons = containerWithBorder(const Color(0xFF579C42));
    final Container buttonContainer = tester.widget<Container>(buttons.first);
    final BoxDecoration buttonDecoration =
        buttonContainer.decoration! as BoxDecoration;
    expect(buttonDecoration.color, const Color(0xFFFFFFFF));
    expect(buttonDecoration.borderRadius, BorderRadius.circular(8));
    expect(buttonContainer.clipBehavior, Clip.hardEdge);

    // Media fill is #F8F8FC behind the quantity area.
    expect(
      find.descendant(
        of: find.byType(CuratedGiftBoxCard).first,
        matching: find.byWidgetPredicate(
          (Widget w) => w is ColoredBox && w.color == const Color(0xFFF8F8FC),
        ),
      ),
      findsOneWidget,
    );
  });

  testWidgets('scales every measurement and font with the section width',
      (tester) async {
    const double width = 384; // device logical width on the SM-A736B
    const double scale = width / 400;
    await pumpSection(tester, width: width);

    expect(
      tester.getSize(find.byType(CuratedGiftBoxesSection)),
      const Size(width, 616 * scale),
    );
    expect(
      tester.getRect(find.byType(CuratedGiftBoxCard).at(0)),
      Rect.fromLTWH(13 * scale, 60 * scale, 116 * scale, 309 * scale),
    );
    expect(
      tester.getRect(find.byType(CuratedGiftBoxCard).at(5)),
      Rect.fromLTWH(271 * scale, 389 * scale, 116 * scale, 262 * scale),
    );
    expect(
      tester.getRect(assetImage(
          'assets/shop/curated_gift_boxes/product_kitkat_gift_pack.png')),
      Rect.fromLTWH(13 * scale, 60 * scale, 116 * scale, 133 * scale),
    );
    expect(tester.getTopLeft(find.text('Gift them a curated box of '
            'indulgence')).dx, 13 * scale);
    expect(tester.getTopLeft(find.text('₹177')).dx, closeTo(15 * scale, 1e-6));
    expect(tester.getTopLeft(find.text('₹177')).dy, closeTo(561 * scale, 1e-6));

    final Text title =
        tester.widget<Text>(find.text('Gift them a curated box of indulgence'));
    expect(title.style!.fontSize, 17.5 * scale);
    expect(title.style!.height, closeTo(21 / 17.5, 1e-9));

    final Text price = tester.widget<Text>(find.text('₹177'));
    expect(price.style!.fontSize, 19 * scale);

    final Text stars = tester.widget<Text>(find.text('★★★★◐').first);
    expect(stars.style!.fontSize, 13 * scale);
    expect(stars.style!.letterSpacing, -1 * scale);

    final Text chip = tester.widget<Text>(find.text('See more like this ▸').first);
    expect(chip.style!.fontSize, 7 * scale);

    expect(tester.getSize(assetImage(
        'assets/shop/curated_gift_boxes/icon_timer.png').first),
        Size(8 * scale, 8 * scale));
  });

  testWidgets(
      'appears immediately after Upcoming Events in every non-All category '
      'and never in the original All/Home content', (tester) async {
    await pumpShopScreen(tester);

    // All — the original Home content: the section must NOT be there.
    expect(find.byType(TopBuysSection), findsNothing);
    expect(find.byType(UpcomingEventsSection), findsNothing);
    expect(find.byType(CuratedGiftBoxesSection), findsNothing);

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
      expect(find.byType(CuratedGiftBoxesSection), findsOneWidget,
          reason: category);

      // Exact adjacency and order: Top Buys → Upcoming → Curated.
      expect(
        tester.getTopLeft(find.byType(UpcomingEventsSection)).dy,
        tester.getBottomLeft(find.byType(TopBuysSection)).dy,
        reason: category,
      );
      expect(
        tester.getTopLeft(find.byType(CuratedGiftBoxesSection)).dy,
        tester.getBottomLeft(find.byType(UpcomingEventsSection)).dy,
        reason: category,
      );
      expect(
        tester.getSize(find.byType(CuratedGiftBoxesSection)).height,
        616,
        reason: category,
      );
    }

    // Back to All — the section disappears with the non-All content.
    await tester.tap(find.text('All').first);
    await tester.pumpAndSettle();
    expect(find.byType(CuratedGiftBoxesSection), findsNothing);
    expect(find.byType(UpcomingEventsSection), findsNothing);
    expect(find.byType(TopBuysSection), findsNothing);
  });
}
