import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/category_sections/grocery_kitchen_section.dart';
import 'package:main_user_app/Shop/featured_this_week/featured_this_week_section.dart';
import 'package:main_user_app/Shop/header/header_section.dart';
import 'package:main_user_app/Shop/recommendation_duplicates/duplicate_ice_cream_recommendation_section.dart';
import 'package:main_user_app/Shop/screen.dart';
import 'package:main_user_app/Shop/sdui/home_config.dart';
import 'package:main_user_app/Shop/sdui/home_config_defaults.dart';
import 'package:main_user_app/Shop/sdui/home_config_repository.dart';
import 'package:main_user_app/Shop/sdui/render/section_model.dart';
import 'package:main_user_app/Shop/sdui/render/shop_home_sections.dart';
import 'package:main_user_app/Shop/vouchers/zomato_vouchers_section.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Step D of UDUR Backend Docs/12-sdui-generic-catalogue.md: the Shop home
/// screen renders the payload's order.
///
/// The point of these tests is the capability the panel now has — reorder,
/// hide, show — and the two things that must stay true while it does:
/// an un-composed payload must not touch the body, and no payload at all must
/// render the whole screen.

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
            'items': <dynamic>[],
          }),
    ],
  };
}

/// Seeds tier 2 — the disk cache — with [payload], which is what a phone has
/// on the launch after a publish.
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
          ShopHomeSections.featuredThisWeek,
          ShopHomeSections.groceryKitchen,
          ShopHomeSections.snacksDrinks,
        ]),
        fallback: HomeConfigDefaults.config,
      );

      expect(
        config.sections.map((SectionModel s) => s.type).toList(),
        <String>[
          ShopHomeSections.featuredThisWeek,
          ShopHomeSections.groceryKitchen,
          ShopHomeSections.snacksDrinks,
        ],
      );
    });

    test('a composed payload owns membership, so omission hides', () {
      final HomeConfig config = HomeConfig.fromPayload(
        _payload(body: <String>[ShopHomeSections.groceryKitchen]),
        fallback: HomeConfigDefaults.config,
      );

      expect(config.sections.length, 1);
      expect(
        config.sections.any(
          (SectionModel s) => s.type == ShopHomeSections.zomatoVouchers,
        ),
        isFalse,
      );
    });

    test('the header is never part of the ordered body', () {
      // Its placement is the app's: screen.dart measures both sticky-scroll
      // thresholds against HeaderSection.referenceHeight, so a header the
      // panel had moved would leave the pinned bar measuring thin air.
      final HomeConfig config = HomeConfig.fromPayload(
        _payload(body: <String>[ShopHomeSections.groceryKitchen]),
        fallback: HomeConfigDefaults.config,
      );

      expect(
        config.sections.any((SectionModel s) => s.type == HomeConfig.headerType),
        isFalse,
      );
      // Its content still came through.
      expect(config.header.brand, 'UDUR in');
    });

    test('an un-composed payload drives content only, never the body', () {
      // This is the compatibility case that matters: the payload published
      // before Step D carried just `home_header`. Read as "hide the rest" it
      // would blank the screen, so it must leave the body alone.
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
          body: <String>[ShopHomeSections.featuredThisWeek],
          styles: <String, Map<String, Object?>>{
            ShopHomeSections.featuredThisWeek: <String, Object?>{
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
      // The other half of the panel's all-hidden fix. Every body block is
      // disabled, so the payload carries the chrome and nothing else — but it
      // still says `composed: true`, so the app must honour an empty body
      // rather than resurrecting its own nineteen bands.
      final HomeConfig config = HomeConfig.fromPayload(
        _payload(body: <String>[]),
        fallback: HomeConfigDefaults.config,
      );

      expect(config.sections, isEmpty);
      // The header's content still arrived; only the body was emptied.
      expect(config.header.brand, 'UDUR in');
    });

    test('an unknown block in a composed payload is carried, not dropped', () {
      // Parsing keeps it; the renderer is what skips it. Keeping the two
      // concerns apart is why a newer panel cannot break an older build.
      final HomeConfig config = HomeConfig.fromPayload(
        _payload(body: <String>[
          ShopHomeSections.groceryKitchen,
          'home_block_from_a_newer_panel',
        ]),
        fallback: HomeConfigDefaults.config,
      );

      expect(config.sections.length, 2);
    });
  });

  group('the compiled-in body', () {
    test('is the fourteen bands screen.dart still hardcodes', () {
      // Fourteen: five of the original nineteen bands have been retired into
      // the three generic blocks (doc 12 G4, §8 step G). See
      // sdui_retired_type_test.dart for the tombstones and why they are kept.
      expect(ShopHomeSections.defaults.length, 14);

      // The first and the last: the two places a reordering mistake shows up.
      // `home_advertisement` used to be first and is now retired, which is
      // why this moved.
      expect(
        ShopHomeSections.defaults.first.type,
        ShopHomeSections.festiveProducts,
      );
      expect(
        ShopHomeSections.defaults.last.type,
        ShopHomeSections.iceCreamRecommendationsEncore,
      );

      // The category run and its second pass, still in order. The screen
      // really does repeat these bands, so the `_encore` keys exist to keep
      // the two occurrences separately addressable.
      expect(
        ShopHomeSections.defaults.map((SectionModel s) => s.type).toList(),
        containsAllInOrder(<String>[
          ShopHomeSections.groceryKitchen,
          ShopHomeSections.snacksDrinks,
          ShopHomeSections.beautyPersonalCare,
          ShopHomeSections.groceryKitchenEncore,
          ShopHomeSections.snacksDrinksEncore,
        ]),
      );
    });

    test('every default block has a renderer', () {
      // A default with no builder would be a band that silently vanished on
      // a phone with no network — the one failure the third tier exists to
      // make impossible.
      final Iterable<String> known = ShopHomeSections.renderer(
        partyTabIndex: 0,
        onPartyTabSelected: (_) {},
        partyCarouselController: ScrollController(),
        onBrowseProducts: () {},
      ).knownTypes;

      for (final SectionModel section in ShopHomeSections.defaults) {
        expect(known, contains(section.type), reason: section.type);
      }
    });

    test('every default block is unstyled, so it renders bare', () {
      for (final SectionModel section in ShopHomeSections.defaults) {
        expect(section.style.isDefault, isTrue, reason: section.type);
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
      // Tier 3: network unplugged, cache empty. The whole screen must still
      // be there, not just the header.
      _seedCache(null);

      tester.view.physicalSize = const Size(400, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const MaterialApp(home: ShopScreen()));
      await tester.pump();

      expect(find.byType(HeaderSection), findsOneWidget);
      expect(find.byType(GroceryKitchenSection), findsOneWidget);
      expect(find.byType(ZomatoVouchersSection), findsOneWidget);
      expect(find.byType(DuplicateIceCreamRecommendationSection), findsOneWidget);

      // The shipped text, not a server override.
      expect(find.text('Blinkit in'), findsOneWidget);
    });

    testWidgets('renders the cached payload in its order',
        (WidgetTester tester) async {
      // 'featured this week' sits tenth in the app's own body; the payload
      // asks for it first. This is the panel's reorder, seen from the app.
      _seedCache(_payload(body: <String>[
        ShopHomeSections.featuredThisWeek,
        ShopHomeSections.groceryKitchen,
      ]));

      tester.view.physicalSize = const Size(400, 1600);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const MaterialApp(home: ShopScreen()));
      await tester.pumpAndSettle();

      expect(find.byType(FeaturedThisWeekSection), findsOneWidget);
      expect(find.byType(GroceryKitchenSection), findsOneWidget);

      expect(
        tester.getTopLeft(find.byType(FeaturedThisWeekSection)).dy,
        lessThan(tester.getTopLeft(find.byType(GroceryKitchenSection)).dy),
      );

      // The header keeps its place at the top whatever the payload says.
      expect(
        tester.getTopLeft(find.byType(HeaderSection)).dy,
        lessThan(tester.getTopLeft(find.byType(FeaturedThisWeekSection)).dy),
      );

      // And the server's header copy arrived.
      expect(find.text('UDUR in'), findsOneWidget);
    });

    testWidgets('a block the payload omits is gone from the screen',
        (WidgetTester tester) async {
      // The panel's "hide", seen from the app: vouchers is enabled in the
      // app's own body and absent from this payload.
      _seedCache(_payload(body: <String>[
        ShopHomeSections.groceryKitchen,
        ShopHomeSections.snacksDrinks,
      ]));

      tester.view.physicalSize = const Size(400, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const MaterialApp(home: ShopScreen()));
      await tester.pumpAndSettle();

      expect(find.byType(GroceryKitchenSection), findsOneWidget);
      expect(find.byType(ZomatoVouchersSection), findsNothing);
    });

    testWidgets('an all-hidden composed payload renders the header alone',
        (WidgetTester tester) async {
      // Hide every block in the panel, publish, relaunch: the screen is the
      // header and nothing else. Before the fix the payload said
      // `composed: false` here and the app drew all nineteen bands back —
      // hiding everything un-hid everything.
      _seedCache(_payload(body: <String>[]));

      tester.view.physicalSize = const Size(400, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const MaterialApp(home: ShopScreen()));
      await tester.pumpAndSettle();

      expect(find.byType(HeaderSection), findsOneWidget);
      expect(find.text('UDUR in'), findsOneWidget);

      expect(find.byType(GroceryKitchenSection), findsNothing);
      expect(find.byType(ZomatoVouchersSection), findsNothing);
      expect(find.byType(FeaturedThisWeekSection), findsNothing);
      expect(find.byType(DuplicateIceCreamRecommendationSection), findsNothing);
    });

    testWidgets('an unknown block is skipped and the known ones still render',
        (WidgetTester tester) async {
      _seedCache(_payload(body: <String>[
        'home_block_from_a_newer_panel',
        ShopHomeSections.groceryKitchen,
      ]));

      tester.view.physicalSize = const Size(400, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const MaterialApp(home: ShopScreen()));
      await tester.pumpAndSettle();

      expect(find.byType(GroceryKitchenSection), findsOneWidget);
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

      expect(find.byType(GroceryKitchenSection), findsOneWidget);
      expect(find.byType(ZomatoVouchersSection), findsOneWidget);
    });
  });
}
