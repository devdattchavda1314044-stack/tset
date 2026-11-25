import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/header/header_section.dart';
import 'package:main_user_app/Shop/screen.dart';
import 'package:main_user_app/Shop/sdui/home_config.dart';
import 'package:main_user_app/Shop/sdui/home_config_defaults.dart';
import 'package:main_user_app/Shop/sdui/home_config_repository.dart';
import 'package:main_user_app/Shop/sdui/render/blocks/banner_block.dart';
import 'package:main_user_app/Shop/sdui/render/blocks/product_rail_block.dart';
import 'package:main_user_app/Shop/sdui/render/blocks/tile_grid_block.dart';
import 'package:main_user_app/Shop/sdui/render/section_model.dart';
import 'package:main_user_app/Shop/sdui/render/shop_home_sections.dart';
import 'package:main_user_app/Shop/sdui/render/blocks/voucher_row_block.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Step D of UDUR Backend Docs/12-sdui-generic-catalogue.md: the Shop home
/// screen renders the payload's order. The body is now generic blocks (ten
/// instances) plus the one bespoke band that does not fit a block
/// (`home_zomato_vouchers`); a composed payload owns order and membership.

const String _art =
    'assets/shop/festive/products/tea_light_candles/card_background.png';

/// A payload in the shape `GET /api/v1/surfaces/shops.home` returns.
Map<String, dynamic> _payload({
  required List<String> body,
  bool composed = true,
  Map<String, Map<String, Object?>> styles = const <String, Map<String, Object?>>{},
}) {
  return <String, dynamic>{
    'key': 'shops.home',
    'version': 6,
    if (composed) HomeConfig.composedKey: true,
    'sections': <dynamic>[
      <String, dynamic>{
        'uid': 'sec_header',
        'type': HomeConfig.headerType,
        'config': <String, dynamic>{'brand': 'UDUR in'},
        'items': <dynamic>[],
      },
      ...body.map((String type) => <String, dynamic>{
            'uid': 'sec_$type',
            'type': type,
            'config': <String, dynamic>{},
            if (styles.containsKey(type)) 'style': styles[type],
            // Generic blocks need an item or two to render; a banner needs media.
            if (type == ShopHomeSections.tileGrid ||
                type == ShopHomeSections.productRail)
              'items': <dynamic>[
                <String, dynamic>{'image': _art, 'label': 'A'},
                <String, dynamic>{'image': _art, 'label': 'B'},
              ],
            if (type == ShopHomeSections.banner)
              'config': <String, dynamic>{
                'media': <String, Object?>{
                  'url': 'https://cdn.example.com/b.png',
                  'kind': 'image',
                },
              },
          }),
    ],
  };
}

void _seedCache(Map<String, dynamic>? payload) {
  SharedPreferences.setMockInitialValues(<String, Object>{
    if (payload != null)
      HomeConfigRepository.payloadCacheKey: jsonEncode(payload),
  });
}

void main() {
  group('HomeConfig.fromPayload - the body', () {
    test('a composed payload owns the order', () {
      final HomeConfig config = HomeConfig.fromPayload(
        _payload(body: <String>[
          ShopHomeSections.productRail,
          ShopHomeSections.tileGrid,
          ShopHomeSections.voucherRow,
        ]),
        fallback: HomeConfigDefaults.config,
      );

      expect(
        config.sections.map((SectionModel s) => s.type).toList(),
        <String>[
          ShopHomeSections.productRail,
          ShopHomeSections.tileGrid,
          ShopHomeSections.voucherRow,
        ],
      );
    });

    test('a composed payload owns membership, so omission hides', () {
      final HomeConfig config = HomeConfig.fromPayload(
        _payload(body: <String>[ShopHomeSections.tileGrid]),
        fallback: HomeConfigDefaults.config,
      );

      expect(config.sections.length, 1);
      expect(
        config.sections.any(
          (SectionModel s) => s.type == ShopHomeSections.voucherRow,
        ),
        isFalse,
      );
    });

    test('the header is never part of the ordered body', () {
      final HomeConfig config = HomeConfig.fromPayload(
        _payload(body: <String>[ShopHomeSections.tileGrid]),
        fallback: HomeConfigDefaults.config,
      );

      expect(
        config.sections.any((SectionModel s) => s.type == HomeConfig.headerType),
        isFalse,
      );
      expect(config.header.brand, 'UDUR in');
    });

    test('an un-composed payload drives content only, never the body', () {
      final HomeConfig config = HomeConfig.fromPayload(
        _payload(body: <String>[], composed: false),
        fallback: HomeConfigDefaults.config,
      );

      expect(config.header.brand, 'UDUR in');
      expect(config.sections, ShopHomeSections.defaults);
    });

    test('a payload with no sections key at all keeps the whole body', () {
      final HomeConfig config = HomeConfig.fromPayload(
        <String, dynamic>{'key': 'shops.home'},
        fallback: HomeConfigDefaults.config,
      );

      expect(config.sections, ShopHomeSections.defaults);
      expect(config.header.brand, HomeConfigDefaults.header.brand);
    });

    test('composed carries style through per block', () {
      final HomeConfig config = HomeConfig.fromPayload(
        _payload(
          body: <String>[ShopHomeSections.tileGrid],
          styles: <String, Map<String, Object?>>{
            ShopHomeSections.tileGrid: <String, Object?>{
              'background': 'dark_band',
              'ink': 'light',
            },
          },
        ),
        fallback: HomeConfigDefaults.config,
      );

      expect(config.sections.single.style.isDefault, isFalse);
    });

    test('a composed payload with an empty body hides the whole body', () {
      final HomeConfig config = HomeConfig.fromPayload(
        _payload(body: <String>[]),
        fallback: HomeConfigDefaults.config,
      );

      expect(config.sections, isEmpty);
      expect(config.header.brand, 'UDUR in');
    });

    test('an unknown block in a composed payload is carried, not dropped', () {
      final HomeConfig config = HomeConfig.fromPayload(
        _payload(body: <String>[
          ShopHomeSections.tileGrid,
          'home_block_from_a_newer_panel',
        ]),
        fallback: HomeConfigDefaults.config,
      );

      expect(config.sections.length, 2);
    });
  });

  group('the compiled-in body', () {
    test('is eleven sections: ten generic blocks plus the bespoke vouchers', () {
      // Eleven: the twelve bespoke bands became eleven retirements, and the
      // body is the generic blocks that absorbed them plus the one band that
      // does not fit a block (`home_zomato_vouchers`).
      expect(ShopHomeSections.defaults.length, 11);

      // First and last. The first band was `home_festive_products`; it retired
      // into `feature_grid`, so the first is now a feature_grid.
      expect(
        ShopHomeSections.defaults.first.type,
        ShopHomeSections.featureGrid,
      );
      // The last was the ice-cream encore; it retired into `product_rail`.
      expect(
        ShopHomeSections.defaults.last.type,
        ShopHomeSections.productRail,
      );

      // The vouchers band is still in the body — but as a `voucher_row`, the
      // block it retired into (§5.9), not the bespoke type it used to be.
      expect(
        ShopHomeSections.defaults
            .any((SectionModel s) => s.type == ShopHomeSections.voucherRow),
        isTrue,
      );
    });

    test('the six category grids keep their order by uid', () {
      // The category bands all retired into `tile_grid`, so type alone cannot
      // tell them apart; the uid does (the screen repeats them, and the
      // `_encore` uids keep the two passes separately addressable).
      final List<String> uids =
          ShopHomeSections.defaults.map((SectionModel s) => s.uid).toList();
      expect(
        uids,
        containsAllInOrder(<String>[
          'default_grocery_kitchen',
          'default_snacks_drinks',
          'default_beauty_personal_care',
          'default_grocery_kitchen_encore',
          'default_snacks_drinks_encore',
        ]),
      );
    });

    test('every default block has a renderer', () {
      final Iterable<String> known = ShopHomeSections.renderer(
        partyTabIndex: 0,
        onPartyTabSelected: (_) {},
        partyCarouselController: ScrollController(),
      ).knownTypes;

      for (final SectionModel section in ShopHomeSections.defaults) {
        expect(known, contains(section.type), reason: section.type);
      }
    });

    test('uids are unique, including across the repeated bands', () {
      final Set<String> uids =
          ShopHomeSections.defaults.map((SectionModel s) => s.uid).toSet();

      expect(uids.length, ShopHomeSections.defaults.length);
    });
  });

  group('ShopScreen', () {
    testWidgets('with no payload and no cache, renders its own body',
        (WidgetTester tester) async {
      // Tier 3: the whole screen from the bundled default payload.
      _seedCache(null);

      tester.view.physicalSize = const Size(400, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const MaterialApp(home: ShopScreen()));
      await tester.pump();

      expect(find.byType(HeaderSection), findsOneWidget);
      // The generic blocks render (tile_grid from the category bands,
      // product_rail from featured + the ice-cream encore), and the one
      // bespoke band that does not fit a block still renders.
      expect(find.byType(TileGridBlock), findsWidgets);
      expect(find.byType(ProductRailBlock), findsWidgets);
      expect(find.byType(VoucherRowBlock), findsOneWidget);

      expect(find.text('Blinkit in'), findsOneWidget);
    });

    testWidgets('renders the cached payload in its order',
        (WidgetTester tester) async {
      // A composed payload of [banner, tile_grid] — banner first, then the
      // grid. This is the panel's reorder, seen from the app.
      _seedCache(_payload(body: <String>[
        ShopHomeSections.banner,
        ShopHomeSections.tileGrid,
      ]));

      tester.view.physicalSize = const Size(400, 1600);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const MaterialApp(home: ShopScreen()));
      await tester.pumpAndSettle();

      expect(find.byType(BannerBlock), findsOneWidget);
      expect(find.byType(TileGridBlock), findsOneWidget);

      expect(
        tester.getTopLeft(find.byType(BannerBlock)).dy,
        lessThan(tester.getTopLeft(find.byType(TileGridBlock)).dy),
      );
      expect(
        tester.getTopLeft(find.byType(HeaderSection)).dy,
        lessThan(tester.getTopLeft(find.byType(BannerBlock)).dy),
      );
      expect(find.text('UDUR in'), findsOneWidget);
    });

    testWidgets('a block the payload omits is gone from the screen',
        (WidgetTester tester) async {
      // The panel's "hide": vouchers is in the compiled-in body and absent
      // from this payload, so it is gone.
      _seedCache(_payload(body: <String>[ShopHomeSections.tileGrid]));

      tester.view.physicalSize = const Size(400, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const MaterialApp(home: ShopScreen()));
      await tester.pumpAndSettle();

      expect(find.byType(TileGridBlock), findsOneWidget);
      expect(find.byType(VoucherRowBlock), findsNothing);
    });

    testWidgets('an all-hidden composed payload renders the header alone',
        (WidgetTester tester) async {
      _seedCache(_payload(body: <String>[]));

      tester.view.physicalSize = const Size(400, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const MaterialApp(home: ShopScreen()));
      await tester.pumpAndSettle();

      expect(find.byType(HeaderSection), findsOneWidget);
      expect(find.text('UDUR in'), findsOneWidget);
      expect(find.byType(TileGridBlock), findsNothing);
      expect(find.byType(VoucherRowBlock), findsNothing);
      expect(find.byType(ProductRailBlock), findsNothing);
    });

    testWidgets('an unknown block is skipped and the known ones still render',
        (WidgetTester tester) async {
      _seedCache(_payload(body: <String>[
        'home_block_from_a_newer_panel',
        ShopHomeSections.tileGrid,
      ]));

      tester.view.physicalSize = const Size(400, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const MaterialApp(home: ShopScreen()));
      await tester.pumpAndSettle();

      expect(find.byType(TileGridBlock), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('an unreadable cached payload falls back to the body',
        (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        HomeConfigRepository.payloadCacheKey: '{not json at all',
      });

      tester.view.physicalSize = const Size(400, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const MaterialApp(home: ShopScreen()));
      await tester.pump();

      expect(find.byType(TileGridBlock), findsWidgets);
      expect(find.byType(VoucherRowBlock), findsOneWidget);
    });
  });
}
