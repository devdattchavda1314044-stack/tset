import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/category_sections/grocery_kitchen_section.dart';
import 'package:main_user_app/Shop/festive/products/festive_products_section.dart';
import 'package:main_user_app/Shop/header/header_section.dart';
import 'package:main_user_app/Shop/screen.dart';
import 'package:main_user_app/Shop/sdui/home_config.dart';
import 'package:main_user_app/Shop/sdui/home_config_defaults.dart';
import 'package:main_user_app/Shop/sdui/home_config_repository.dart';
import 'package:main_user_app/Shop/sdui/render/section_model.dart';
import 'package:main_user_app/Shop/sdui/render/section_renderer.dart';
import 'package:main_user_app/Shop/sdui/render/shop_home_sections.dart';
import 'package:main_user_app/Shop/sdui/render/unknown_section.dart';
import 'package:main_user_app/Shop/sdui/surface_view.dart';
import 'package:main_user_app/Shop/vouchers/zomato_vouchers_section.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Step G: retiring a bespoke band safely
/// (12-sdui-generic-catalogue.md G4, §8 step G).
///
/// `home_gifting_corner` is the first band retired. A `tile_grid` of three
/// tiles does its job now, configured from the panel.
///
/// **This file is the safety argument for retiring anything at all.**
///
/// `surface_versions` rows are immutable and a phone caches the last good
/// payload on disk, so every payload published before the swap still names
/// the retired type — and one of them can be replayed months later, on a
/// build that has never heard of it. If that crashed, or blanked the screen,
/// or left a hole where the band was, then no band could ever be retired
/// without a coordinated app release, which is the whole thing SDUI exists to
/// avoid.
///
/// What must happen instead: the block is skipped, one line is logged, and
/// the rest of the screen renders.

/// A payload in the shape `GET /api/v1/surfaces/shops.home` returned *before*
/// the retirement — v20, which still carried the band.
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
        'uid': 'sec_ad',
        'type': ShopHomeSections.groceryKitchen,
        'config': <String, dynamic>{},
        'items': <dynamic>[],
      },
      <String, dynamic>{
        'uid': 'sec_festive',
        'type': ShopHomeSections.festiveProducts,
        'config': <String, dynamic>{},
        'items': <dynamic>[],
      },
      // The retired one, exactly as v20 published it.
      <String, dynamic>{
        'uid': 'sec_gifting',
        'type': ShopHomeSections.retiredGiftingCorner,
        'config': <String, dynamic>{},
        'items': <dynamic>[],
      },
      <String, dynamic>{
        'uid': 'sec_vouchers',
        'type': ShopHomeSections.zomatoVouchers,
        'config': <String, dynamic>{},
        'items': <dynamic>[],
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
    test('the band is gone from the compiled-in body', () {
      // The count is asserted so retiring another band without updating this
      // file is a failure rather than a silent drift.
      // Seven bands retired so far, from the original nineteen.
      expect(ShopHomeSections.defaults.length, 12);
      expect(ShopHomeSections.retired.length, 7);

      expect(
        ShopHomeSections.defaults.any(
          (SectionModel s) => s.type == ShopHomeSections.retiredGiftingCorner,
        ),
        isFalse,
      );
    });

    test('the band has no renderer', () {
      expect(_renderer().knows(ShopHomeSections.retiredGiftingCorner), isFalse);
    });

    test('the key is kept, and still spells the published type', () {
      // Kept deliberately: a retired key must never be reused for something
      // else, because an immutable published version still names it and
      // repointing it would make an old payload render the wrong block —
      // worse than rendering nothing.
      expect(ShopHomeSections.retiredGiftingCorner, 'home_gifting_corner');
    });

    test('every retired key is absent from the renderer', () {
      // The property that makes retirement safe, asserted over the whole
      // tombstone list rather than one key — so the next retirement is
      // covered the moment it is added to `ShopHomeSections.retired`.
      final SectionRenderer renderer = _renderer();

      for (final String key in ShopHomeSections.retired.keys) {
        expect(renderer.knows(key), isFalse, reason: key);
        expect(
          ShopHomeSections.defaults.any((SectionModel s) => s.type == key),
          isFalse,
          reason: key,
        );
      }
    });

    test('every replacement named by a tombstone is renderable', () {
      // A tombstone that points at a block this build cannot draw would be a
      // retirement with nothing to take over.
      final SectionRenderer renderer = _renderer();

      for (final MapEntry<String, String> e in ShopHomeSections.retired.entries) {
        expect(renderer.knows(e.value), isTrue, reason: '${e.key} -> ${e.value}');
        expect(ShopHomeSections.genericBlocks, contains(e.value));
      }
    });

    test('the seven retired bands map to the four generic blocks', () {
      // Written out, because the mapping is the evidence doc 12 §5 wanted:
      // four blocks absorbed seven bands, and §5.1-§5.6 record why the rest
      // did not fit — three different reasons, only one of them a missing
      // block.
      expect(ShopHomeSections.retired, <String, String>{
        'home_gifting_corner': 'tile_grid',
        'home_advertisement': 'banner',
        'home_weekend_party_banner': 'banner',
        'home_festive_season_essentials': 'tile_grid',
        'home_ice_cream_recommendations': 'product_rail',
        'home_browse_party_products': 'cta_strip',
        'home_browse_frequent_purchases': 'cta_strip',
      });
    });

    test('a retired key is never reused by a live type', () {
      // The rule that keeps an immutable published version honest: an old
      // payload still names these, and repointing a key at a different block
      // would make it render the wrong thing — worse than nothing.
      for (final String key in ShopHomeSections.retired.keys) {
        expect(ShopHomeSections.genericBlocks, isNot(contains(key)), reason: key);
      }
    });

    test('its replacement is in the catalogue', () {
      expect(_renderer().knows(ShopHomeSections.tileGrid), isTrue);
      expect(
        ShopHomeSections.genericBlocks,
        contains(ShopHomeSections.tileGrid),
      );
    });
  });

  group('an old payload naming the retired type', () {
    test('still parses, carrying the unknown block through', () {
      // Parsing has no opinion about which types exist — that is the
      // renderer's job — so the block survives into the model list and is
      // dropped at render time. Keeping the two concerns apart is what makes
      // a newer panel unable to break an older build.
      final HomeConfig config = HomeConfig.fromPayload(
        _payloadNamingTheRetiredType(),
        fallback: HomeConfigDefaults.config,
      );

      expect(config.sections.length, 4);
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
                children = SurfaceView.children(
                  context,
                  config.sections,
                  _renderer(),
                );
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

      // Four blocks in, three out: the retired one is absent, not an empty
      // box, so the page closes up behind it with no hole in the rhythm.
      expect(children.length, 3);

      expect(find.byType(GroceryKitchenSection), findsOneWidget);
      expect(find.byType(FestiveProductsSection), findsOneWidget);
      expect(find.byType(ZomatoVouchersSection), findsOneWidget);

      // Skipped, not thrown.
      expect(tester.takeException(), isNull);

      // And logged once, so the retirement is visible in a bug report rather
      // than being silent.
      expect(
        UnknownSection.loggedTypes,
        contains(ShopHomeSections.retiredGiftingCorner),
      );
    });

    testWidgets('a cached pre-retirement payload renders the whole screen',
        (WidgetTester tester) async {
      // The realistic case, and the one that would hurt: the phone was last
      // online before the swap, so tier 2 replays v20 from disk on launch.
      SharedPreferences.setMockInitialValues(<String, Object>{
        HomeConfigRepository.payloadCacheKey:
            jsonEncode(_payloadNamingTheRetiredType()),
      });

      tester.view.physicalSize = const Size(400, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const MaterialApp(home: ShopScreen()));
      await tester.pumpAndSettle();

      // The header still carries the cached payload's copy, and the body is
      // every block the build still knows.
      expect(find.byType(HeaderSection), findsOneWidget);
      expect(find.text('UDUR in'), findsOneWidget);
      expect(find.byType(GroceryKitchenSection), findsOneWidget);
      expect(find.byType(ZomatoVouchersSection), findsOneWidget);

      expect(tester.takeException(), isNull);
    });
  });
}
