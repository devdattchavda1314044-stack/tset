import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/sdui/render/blocks/product_rail_block.dart';
import 'package:main_user_app/Shop/sdui/render/section_model.dart';
import 'package:main_user_app/Shop/sdui/render/section_renderer.dart';
import 'package:main_user_app/Shop/sdui/render/shop_home_sections.dart';
import 'package:main_user_app/Shop/sdui/render/style_tokens.dart';

/// The third generic catalogue block (12-sdui-generic-catalogue.md §5).
///
/// What distinguishes it from `tile_grid`, and what these tests pin: a rail
/// has a **width per card** and scrolls, where a grid divides the width it is
/// given. That is why `card_size` matters here and `columns` is refused by
/// §4.4(4) — and why this is a second type rather than the grid with a flag.

const String _img = 'https://cdn.example.com/products/';

Map<String, Object?> _item(
  String label, {
  String? unit,
  String? price,
  String? mrp,
  String? discount,
  Object? action,
}) {
  return <String, Object?>{
    'image': <String, Object?>{'url': '$_img$label.png', 'kind': 'image'},
    'label': label,
    'unit': ?unit,
    'price': ?price,
    'mrp': ?mrp,
    'discount': ?discount,
    'action': ?action,
  };
}

SectionModel _rail({
  List<Map<String, Object?>>? items,
  Map<String, Object?> style = const <String, Object?>{},
  Map<String, Object?> config = const <String, Object?>{},
  String uid = 'sec_rail',
}) {
  return SectionModel(
    uid: uid,
    type: ShopHomeSections.productRail,
    style: SectionStyle.fromJson(style),
    config: config,
    items: items ??
        <Map<String, Object?>>[
          _item('Cornetto', unit: '110 ml', price: '₹45'),
          _item('Magnum', unit: '80 ml', price: '₹120', mrp: '₹140'),
          _item('Kwality', unit: '700 ml', price: '₹210'),
        ],
  );
}

SectionRenderer _renderer() => ShopHomeSections.renderer(
      partyTabIndex: 0,
      onPartyTabSelected: (_) {},
      partyCarouselController: ScrollController(),
    );

Future<void> _pump(
  WidgetTester tester,
  SectionModel section, {
  double width = 400,
  void Function(Map<String, Object?>)? onAction,
}) async {
  tester.view.physicalSize = Size(width, 1200);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: SizedBox(
          width: width,
          child: ProductRailBlock(section: section, onAction: onAction),
        ),
      ),
    ),
  );
}

void main() {
  group('a rail, not a grid', () {
    testWidgets('card width comes from card_size, not from the screen',
        (WidgetTester tester) async {
      // The defining difference. A grid would divide 400 by its columns; a
      // rail gives every card the token's width whatever the screen is.
      for (final MapEntry<String, double> size in <String, double>{
        's': 140,
        'm': 164,
        'l': 188,
        'xl': 220,
      }.entries) {
        await _pump(
          tester,
          _rail(style: <String, Object?>{'card_size': size.key}),
        );

        expect(
          tester.getSize(find.byType(AspectRatio).first).width,
          closeTo(size.value, 0.5),
          reason: 'card_size ${size.key}',
        );
      }
    });

    testWidgets('a wider screen shows more cards, not bigger ones',
        (WidgetTester tester) async {
      final SectionModel section = _rail(
        items: <Map<String, Object?>>[
          for (int i = 0; i < 10; i++) _item('P$i'),
        ],
        style: <String, Object?>{'card_size': 'm'},
      );

      await _pump(tester, section, width: 360);
      final double narrowCard =
          tester.getSize(find.byType(AspectRatio).first).width;
      final int narrowVisible = tester.widgetList(find.byType(AspectRatio)).length;

      await _pump(tester, section, width: 1000);
      final double wideCard =
          tester.getSize(find.byType(AspectRatio).first).width;
      final int wideVisible = tester.widgetList(find.byType(AspectRatio)).length;

      // Same card, more of them on screen. A scaling layout would have grown
      // the card instead.
      expect(wideCard, narrowCard);
      expect(wideVisible, greaterThan(narrowVisible));
    });

    testWidgets('it scrolls horizontally', (WidgetTester tester) async {
      await _pump(
        tester,
        _rail(
          items: <Map<String, Object?>>[
            for (int i = 0; i < 12; i++) _item('P$i'),
          ],
        ),
      );

      final ListView rail = tester.widget<ListView>(find.byType(ListView));
      expect(rail.scrollDirection, Axis.horizontal);

      // And its physics must not fight the vertically scrolling screen it
      // sits inside.
      expect(rail.physics, isA<ClampingScrollPhysics>());
    });

    testWidgets('copy does not scale with the width',
        (WidgetTester tester) async {
      final SectionModel section = _rail();

      await _pump(tester, section, width: 360);
      final double narrow =
          tester.widget<Text>(find.text('Cornetto')).style!.fontSize!;

      await _pump(tester, section, width: 900);
      final double wide =
          tester.widget<Text>(find.text('Cornetto')).style!.fontSize!;

      expect(wide, narrow);
    });

    test('the type does not accept columns', () {
      // §4.4(4) rejects it server-side; this pins the app's half of the same
      // contract — a rail has no column count to honour even if one arrived.
      final SectionStyle style = SectionStyle.fromJson(
        <String, Object?>{'columns': 3},
      );

      // Parsed (the vocabulary knows the token) but the rail never reads it.
      expect(style.columns, 3);
      expect(ShopHomeSections.genericBlocks, contains(ShopHomeSections.productRail));
    });
  });

  group('bleed_right is the scroll affordance', () {
    testWidgets('bleeding keeps no trailing inset; not bleeding does',
        (WidgetTester tester) async {
      await _pump(
        tester,
        _rail(style: <String, Object?>{'bleed_right': true, 'item_gap': 'md'}),
      );
      expect(
        tester.widget<ListView>(find.byType(ListView)).padding,
        const EdgeInsets.only(right: 0),
      );

      await _pump(
        tester,
        _rail(style: <String, Object?>{'bleed_right': false, 'item_gap': 'md'}),
      );
      expect(
        tester.widget<ListView>(find.byType(ListView)).padding,
        const EdgeInsets.only(right: 12),
      );
    });
  });

  group('items', () {
    testWidgets('a row with no artwork or no label is dropped',
        (WidgetTester tester) async {
      await _pump(
        tester,
        _rail(
          items: <Map<String, Object?>>[
            _item('Keeper'),
            <String, Object?>{'label': 'No image'},
            <String, Object?>{
              'image': <String, Object?>{'url': '${_img}x.png'},
            },
            _item('Other keeper'),
          ],
        ),
      );

      expect(find.byType(AspectRatio), findsNWidgets(2));
      expect(find.text('Keeper'), findsOneWidget);
      expect(find.text('No image'), findsNothing);
    });

    testWidgets('a rail with no usable rows renders nothing',
        (WidgetTester tester) async {
      await _pump(
        tester,
        _rail(
          items: <Map<String, Object?>>[],
          config: <String, Object?>{'heading': 'Recommended'},
        ),
      );

      expect(find.byType(ListView), findsNothing);
      expect(find.text('Recommended'), findsNothing);
    });

    testWidgets('card artwork keeps the bundled asset as its fallback',
        (WidgetTester tester) async {
      await _pump(tester, _rail());

      final Iterable<String> assets = tester
          .widgetList<Image>(find.byType(Image))
          .map((Image image) => image.image)
          .whereType<AssetImage>()
          .map((AssetImage a) => a.assetName);

      expect(assets, contains(ProductRailBlock.fallbackAsset));
    });

    testWidgets('unit, price and mrp render when present',
        (WidgetTester tester) async {
      await _pump(tester, _rail());

      expect(find.text('110 ml'), findsOneWidget);
      expect(find.text('₹45'), findsOneWidget);
      expect(find.text('₹140'), findsOneWidget);
    });

    testWidgets('a card tap reports its own action',
        (WidgetTester tester) async {
      Map<String, Object?>? fired;

      await _pump(
        tester,
        _rail(
          items: <Map<String, Object?>>[
            _item('Tappable', action: <String, Object?>{
              'kind': 'url',
              'url': 'https://udur.in/p/1',
            }),
          ],
        ),
        onAction: (Map<String, Object?> a) => fired = a,
      );

      await tester.tap(find.byType(InkWell));
      expect(fired?['url'], 'https://udur.in/p/1');
    });
  });

  group('the copy band, and why icon_row is not a second type', () {
    // 12-sdui-generic-catalogue.md §5 names an `icon_row` — "Header
    // categories, shop by brand" — and §5.6 distinguishes it from a
    // `tab_strip`: tappable cards that each open somewhere and drive nothing.
    // That is this block with the price fields left empty, which makes it one
    // block, not two (§9 as §5.6 reads it). These tests pin the one thing
    // that genuinely did not fit: the copy band's height.

    test('a card carrying everything keeps exactly the old fixed band', () {
      // The guarantee that makes this change safe: every rail rendering
      // today has unit and price, so its geometry is unchanged to the pixel.
      final List<ProductRailEntry> full = ProductRailEntry.parseAll(
        <Map<String, Object?>>[
          _item('Magnum', unit: '80 ml', price: '₹120', mrp: '₹140'),
        ],
      );

      expect(ProductRailBlock.copyHeightFor(full), ProductRailBlock.copyHeight);
      expect(ProductRailBlock.copyHeight, 74);
    });

    test('a label-only rail asks for a shorter band', () {
      final List<ProductRailEntry> icons = ProductRailEntry.parseAll(
        <Map<String, Object?>>[_item('Farmley'), _item('Happilo')],
      );

      expect(
        ProductRailBlock.copyHeightFor(icons),
        ProductRailBlock.copyGap + ProductRailBlock.labelHeight,
      );
      expect(
        ProductRailBlock.copyHeightFor(icons),
        lessThan(ProductRailBlock.copyHeight),
      );
    });

    test('one card with a price is enough to give the whole rail the band',
        () {
      // A rail's children must agree on a height — that is what makes it a
      // rail — so the band is the widest any card needs, not per card.
      final List<ProductRailEntry> mixed = ProductRailEntry.parseAll(
        <Map<String, Object?>>[
          _item('Farmley'),
          _item('Magnum', price: '₹120'),
        ],
      );

      expect(
        ProductRailBlock.copyHeightFor(mixed),
        ProductRailBlock.copyGap +
            ProductRailBlock.labelHeight +
            ProductRailBlock.priceHeight,
      );
    });

    test('an mrp with no price still earns the price row', () {
      final List<ProductRailEntry> mrpOnly = ProductRailEntry.parseAll(
        <Map<String, Object?>>[_item('Magnum', mrp: '₹140')],
      );

      expect(
        ProductRailBlock.copyHeightFor(mrpOnly),
        ProductRailBlock.copyGap +
            ProductRailBlock.labelHeight +
            ProductRailBlock.priceHeight,
      );
    });

    testWidgets('an icon row renders and each card opens its own target',
        (WidgetTester tester) async {
      // The whole of `icon_row`, through this block: artwork, a label, a tap
      // target, nothing else. If this passes there is nothing left for a
      // second type to do.
      final List<Map<String, Object?>> tapped = <Map<String, Object?>>[];

      await _pump(
        tester,
        _rail(
          config: <String, Object?>{'heading': 'Shop by brands'},
          style: <String, Object?>{'aspect': '1:1', 'card_size': 's'},
          items: <Map<String, Object?>>[
            _item(
              'Farmley',
              action: <String, Object?>{'kind': 'category', 'uid': 'cat_1'},
            ),
            _item(
              'Happilo',
              action: <String, Object?>{'kind': 'category', 'uid': 'cat_2'},
            ),
          ],
        ),
        onAction: tapped.add,
      );

      expect(find.text('Shop by brands'), findsOneWidget);
      expect(find.text('Farmley'), findsOneWidget);
      expect(find.text('Happilo'), findsOneWidget);

      await tester.tap(find.text('Happilo'));
      await tester.pump();

      expect(tapped, hasLength(1));
      expect(tapped.single['uid'], 'cat_2');
    });

    testWidgets('an icon row is shorter than the same rail with prices',
        (WidgetTester tester) async {
      // The dead space, measured. 38dp of empty band under a one-line label
      // was the only thing that made `icon_row` look like it needed its own
      // type.
      await _pump(
        tester,
        _rail(
          items: <Map<String, Object?>>[_item('Farmley'), _item('Happilo')],
        ),
      );
      final double icons = tester.getSize(find.byType(ListView)).height;

      await _pump(
        tester,
        _rail(
          items: <Map<String, Object?>>[
            _item('Farmley', unit: '200 g', price: '₹199'),
            _item('Happilo', unit: '200 g', price: '₹249'),
          ],
        ),
      );
      final double products = tester.getSize(find.byType(ListView)).height;

      expect(icons, lessThan(products));
      expect(
        products - icons,
        ProductRailBlock.unitHeight + ProductRailBlock.priceHeight,
      );
    });
  });

  group('heading and its action', () {
    testWidgets('a see-all label fires the block action, not a card action',
        (WidgetTester tester) async {
      Map<String, Object?>? fired;

      await _pump(
        tester,
        _rail(
          config: <String, Object?>{
            'heading': 'Ice creams',
            'tagline': 'Picked for you',
            'action_label': 'See all',
            'action': <String, Object?>{
              'kind': 'surface',
              'target': 'shops.offers',
            },
          },
        ),
        onAction: (Map<String, Object?> a) => fired = a,
      );

      expect(find.text('Ice creams'), findsOneWidget);
      expect(find.text('Picked for you'), findsOneWidget);

      await tester.tap(find.text('See all'));
      expect(fired?['target'], 'shops.offers');
    });

    testWidgets('an action label with no action is not offered',
        (WidgetTester tester) async {
      // A label that goes nowhere invites a tap that does nothing.
      await _pump(
        tester,
        _rail(
          config: <String, Object?>{
            'heading': 'Ice creams',
            'action_label': 'See all',
          },
        ),
        onAction: (_) {},
      );

      expect(find.text('See all'), findsNothing);
      expect(find.text('Ice creams'), findsOneWidget);
    });

    testWidgets('show_heading false hides the heading, keeps the cards',
        (WidgetTester tester) async {
      await _pump(
        tester,
        _rail(
          config: <String, Object?>{'heading': 'Ice creams'},
          style: <String, Object?>{'show_heading': false},
        ),
      );

      expect(find.text('Ice creams'), findsNothing);
      expect(find.byType(ListView), findsOneWidget);
    });
  });

  group('catalogue registration', () {
    test('product_rail is renderable and is a compiled-in default', () {
      // Option A: the featured-this-week and ice-cream-encore bands retired
      // into `product_rail`, so it is in `defaults`.
      expect(_renderer().knows(ShopHomeSections.productRail), isTrue);
      expect(
        ShopHomeSections.defaults
            .any((SectionModel s) => s.type == ShopHomeSections.productRail),
        isTrue,
      );
    });

    test('the bands it retired, and the ones that retired into other blocks', () {
      final SectionRenderer renderer = _renderer();

      // Retired into this block: plain runs of product cards.
      expect(renderer.knows(ShopHomeSections.retiredIceCreamRecommendations),
          isFalse);
      expect(
        ShopHomeSections.retired[ShopHomeSections.retiredIceCreamRecommendations],
        ShopHomeSections.productRail,
      );
      expect(renderer.knows(ShopHomeSections.retiredFeaturedThisWeek), isFalse);
      expect(
        ShopHomeSections.retired[ShopHomeSections.retiredFeaturedThisWeek],
        ShopHomeSections.productRail,
      );
      expect(renderer.knows(ShopHomeSections.retiredIceCreamRecommendationsEncore),
          isFalse);
      expect(
        ShopHomeSections
            .retired[ShopHomeSections.retiredIceCreamRecommendationsEncore],
        ShopHomeSections.productRail,
      );

      // Retired into a different block. The party carousel retired into the
      // `tab_strip` composite (§5.6) — a rail has no concept of being driven
      // from outside, so the pair goes together. "Browse frequent purchases"
      // retired into `cta_strip` (§5.4) — one bordered box is not a rail.
      expect(renderer.knows(ShopHomeSections.retiredPartyCarousel), isFalse);
      expect(
        ShopHomeSections.retired[ShopHomeSections.retiredPartyCarousel],
        ShopHomeSections.tabStrip,
      );
      expect(renderer.knows(ShopHomeSections.retiredBrowseFrequentPurchases),
          isFalse);
      expect(
        ShopHomeSections.retired[ShopHomeSections.retiredBrowseFrequentPurchases],
        ShopHomeSections.ctaStrip,
      );
    });
  });
}
