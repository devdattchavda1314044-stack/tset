import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/header/header_section.dart';
import 'package:main_user_app/Shop/screen.dart';
import 'package:main_user_app/Shop/sdui/home_config.dart';
import 'package:main_user_app/Shop/sdui/home_config_defaults.dart';
import 'package:main_user_app/Shop/sdui/home_config_repository.dart';
import 'package:main_user_app/Shop/sdui/render/blocks/tile_grid_block.dart';
import 'package:main_user_app/Shop/sdui/render/blocks/voucher_row_block.dart';
import 'package:main_user_app/Shop/sdui/render/section_model.dart';
import 'package:main_user_app/Shop/sdui/render/section_renderer.dart';
import 'package:main_user_app/Shop/sdui/render/shop_home_sections.dart';
import 'package:main_user_app/Shop/sdui/render/unknown_section.dart';
import 'package:main_user_app/Shop/sdui/surface_view.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Step G: retiring the bespoke bands safely (doc 12 G4, §8 step G).
///
/// **All nineteen bespoke bands are now retired into the generic catalogue.**
/// The last was `home_zomato_vouchers`, into `voucher_row` (§5.9), so the
/// renderer no longer registers a single non-generic type and no part of the
/// home body's content lives in Dart.
///
/// **This file is the safety argument for retiring anything at all.**
/// `surface_versions` rows are immutable and a phone caches the last good
/// payload on disk, so every payload published before the swap still names a
/// retired type — and one can be replayed months later, on a build that has
/// never heard of it. If that crashed, or blanked the screen, or left a hole,
/// then no band could ever be retired without a coordinated app release, which
/// is the whole thing SDUI exists to avoid. What must happen: the block is
/// skipped, one line is logged, and the rest of the screen renders.

/// A payload in the shape `GET /api/v1/surfaces/shops.home` returns. The body
/// mixes two live generic blocks (`tile_grid` and `voucher_row`) with a retired
/// type (`home_gifting_corner`), so the skip can be observed against blocks
/// that do render.
Map<String, dynamic> _payloadNamingTheRetiredType() {
  return <String, dynamic>{
    'key': 'shops.home',
    'version': 20,
    HomeConfig.composedKey: true,
    'sections': <dynamic>[
      <String, dynamic>{
        'uid': 'sec_header',
        'type': HomeConfig.headerType,
        'config': <String, dynamic>{'brand': 'UDUR in'},
        'items': <dynamic>[],
      },
      <String, dynamic>{
        'uid': 'sec_grid',
        'type': ShopHomeSections.tileGrid,
        'config': <String, dynamic>{'heading': 'Categories'},
        'items': <dynamic>[
          <String, dynamic>{
            'image':
                'assets/shop/festive/products/tea_light_candles/card_background.png',
            'label': 'A category',
          },
        ],
      },
      // The retired one, exactly as v20 published it.
      <String, dynamic>{
        'uid': 'sec_gifting',
        'type': ShopHomeSections.retiredGiftingCorner,
        'config': <String, dynamic>{},
        'items': <dynamic>[],
      },
      // The band that used to be bespoke, now a generic block with its
      // content in the payload.
      <String, dynamic>{
        'uid': 'sec_vouchers',
        'type': ShopHomeSections.voucherRow,
        'config': <String, dynamic>{},
        'items': <dynamic>[
          <String, dynamic>{
            'brand': 'zomato',
            'label': '₹200 Zomato Voucher',
            'condition': 'On order above ₹999',
          },
        ],
      },
    ],
  };
}

SectionRenderer _renderer() => ShopHomeSections.renderer(
      partyTabIndex: 0,
      onPartyTabSelected: (_) {},
      partyCarouselController: ScrollController(),
    );

void main() {
  setUp(UnknownSection.resetLog);

  group('the retirement itself', () {
    test('every band retired; the body is generic blocks and nothing else', () {
      // Nineteen bespoke bands, nineteen retirements. The compiled-in body is
      // eleven generic-block instances — the last of them `voucher_row`, which
      // replaced the one band that had held out (§5.9).
      expect(ShopHomeSections.defaults.length, 11);
      expect(ShopHomeSections.retired.length, 19);

      // No retired key is in the compiled-in body.
      for (final String key in ShopHomeSections.retired.keys) {
        expect(
          ShopHomeSections.defaults.any((SectionModel s) => s.type == key),
          isFalse,
          reason: key,
        );
      }

      // The claim this round is for, and the one worth a test rather than a
      // comment: there is no bespoke type left in the body at all. Every
      // default section is a catalogue block, so the whole screen below the
      // header is describable by a payload.
      for (final SectionModel section in ShopHomeSections.defaults) {
        expect(
          ShopHomeSections.genericBlocks,
          contains(section.type),
          reason: '${section.uid} is a ${section.type}',
        );
      }
    });

    test('every retired key is absent from the renderer', () {
      final SectionRenderer renderer = _renderer();
      for (final String key in ShopHomeSections.retired.keys) {
        expect(renderer.knows(key), isFalse, reason: key);
      }
    });

    test('every replacement named by a tombstone is renderable', () {
      final SectionRenderer renderer = _renderer();
      for (final MapEntry<String, String> e in ShopHomeSections.retired.entries) {
        expect(renderer.knows(e.value), isTrue, reason: '${e.key} -> ${e.value}');
        expect(ShopHomeSections.genericBlocks, contains(e.value),
            reason: '${e.key} -> ${e.value}');
      }
    });

    test('the nineteen retirements map to the seven blocks that absorbed them', () {
      // Written out, because the mapping is the evidence doc 12 §5 wanted:
      // seven generic blocks absorbed all nineteen bespoke bands. The last
      // entry is the one §5.9 had recorded as a miss, and it is the only
      // retirement that needed a new block rather than an existing one.
      expect(ShopHomeSections.retired, <String, String>{
        'home_gifting_corner': 'tile_grid',
        'home_advertisement': 'banner',
        'home_weekend_party_banner': 'banner',
        'home_festive_season_essentials': 'tile_grid',
        'home_ice_cream_recommendations': 'product_rail',
        'home_browse_party_products': 'cta_strip',
        'home_browse_frequent_purchases': 'cta_strip',
        'home_festive_products': 'feature_grid',
        'home_party_collections': 'tab_strip',
        'home_party_carousel': 'tab_strip',
        'home_featured_this_week': 'product_rail',
        'home_grocery_kitchen': 'tile_grid',
        'home_snacks_drinks': 'tile_grid',
        'home_beauty_personal_care': 'tile_grid',
        'home_grocery_kitchen_encore': 'tile_grid',
        'home_snacks_drinks_encore': 'tile_grid',
        'home_beauty_personal_care_encore': 'tile_grid',
        'home_ice_cream_recommendations_encore': 'product_rail',
        'home_zomato_vouchers': 'voucher_row',
      });
    });

    test('a retired key is never reused by a live type', () {
      for (final String key in ShopHomeSections.retired.keys) {
        expect(ShopHomeSections.genericBlocks, isNot(contains(key)), reason: key);
      }
    });
  });

  group('an old payload naming a retired type', () {
    test('still parses, carrying the unknown block through', () {
      final HomeConfig config = HomeConfig.fromPayload(
        _payloadNamingTheRetiredType(),
        fallback: HomeConfigDefaults.config,
      );

      // Four blocks in; three out: the retired one survives parsing (the
      // renderer is what skips it).
      expect(config.sections.length, 3);
      expect(
        config.sections.map((SectionModel s) => s.type),
        contains(ShopHomeSections.retiredGiftingCorner),
      );
    });

    testWidgets('renders every other block and skips that one',
        (WidgetTester tester) async {
      final HomeConfig config = HomeConfig.fromPayload(
        _payloadNamingTheRetiredType(),
        fallback: HomeConfigDefaults.config,
      );

      late List<Widget> children;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (BuildContext context) {
                children = SurfaceView.children(context, config.sections, _renderer());
                return SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: children,
                  ),
                );
              },
            ),
          ),
        ),
      );

      // Both live blocks render; the retired gifting corner is skipped, not an
      // empty box, so the page closes up behind it.
      expect(children.length, 2);
      expect(find.byType(TileGridBlock), findsOneWidget);
      expect(find.byType(VoucherRowBlock), findsOneWidget);

      // Skipped, not thrown.
      expect(tester.takeException(), isNull);

      // And logged once.
      expect(
        UnknownSection.loggedTypes,
        contains(ShopHomeSections.retiredGiftingCorner),
      );
    });

    testWidgets('a cached pre-retirement payload renders the whole screen',
        (WidgetTester tester) async {
      // The realistic case: the phone was last online before the swap, so tier
      // 2 replays v20 from disk on launch.
      SharedPreferences.setMockInitialValues(<String, Object>{
        HomeConfigRepository.payloadCacheKey:
            jsonEncode(_payloadNamingTheRetiredType()),
      });

      tester.view.physicalSize = const Size(400, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const MaterialApp(home: ShopScreen()));
      await tester.pumpAndSettle();

      // The header carries the cached payload's copy; the body is the blocks
      // the build still knows (tile_grid + voucher_row), and the retired one
      // is gone without a hole.
      expect(find.byType(HeaderSection), findsOneWidget);
      expect(find.text('UDUR in'), findsOneWidget);
      expect(find.byType(TileGridBlock), findsOneWidget);
      expect(find.byType(VoucherRowBlock), findsOneWidget);

      expect(tester.takeException(), isNull);
    });
  });
}
