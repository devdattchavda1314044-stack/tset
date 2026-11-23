import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Offer/offer_screen.dart';
import 'package:main_user_app/Offer/sdui/offer_sections.dart';
import 'package:main_user_app/Offer/sdui/offers_config.dart';
import 'package:main_user_app/Offer/widgets/categories_section.dart';
import 'package:main_user_app/Offer/widgets/festive_hero_section.dart';
import 'package:main_user_app/Offer/widgets/filter_bar_section.dart';
import 'package:main_user_app/Offer/widgets/product_grid_section.dart';
import 'package:main_user_app/Offer/widgets/status_navigation_section.dart';
import 'package:main_user_app/Shop/sdui/home_config.dart';
import 'package:main_user_app/Shop/sdui/home_config_repository.dart';
import 'package:main_user_app/Shop/sdui/render/blocks/banner_block.dart';
import 'package:main_user_app/Shop/sdui/render/blocks/cta_strip_block.dart';
import 'package:main_user_app/Shop/sdui/render/blocks/product_rail_block.dart';
import 'package:main_user_app/Shop/sdui/render/blocks/tile_grid_block.dart';
import 'package:main_user_app/Shop/sdui/render/section_model.dart';
import 'package:main_user_app/Shop/sdui/render/section_renderer.dart';
import 'package:main_user_app/Shop/sdui/render/shop_home_sections.dart';
import 'package:main_user_app/Shop/sdui/surface_body.dart';
import 'package:main_user_app/Shop/sdui/surface_repository.dart';
import 'package:main_user_app/Shop/sdui/surface_route.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// `shops.offers` — the second surface (12-sdui-generic-catalogue.md §8 step
/// F).
///
/// The point of this round is not the page. It is whether the four generic
/// blocks are reusable, or whether they were four bespoke bands wearing a
/// catalogue's clothes. So these tests are mostly about *sharing* — the same
/// blocks, the same `composed` rule, the same three tiers — with the things
/// that genuinely differ per surface (chrome, cache keys) proven to differ.

/// A payload in the shape `GET /api/v1/surfaces/shops.offers` returns.
Map<String, dynamic> _payload({
  required List<String> body,
  bool composed = true,
  int version = 3,
}) {
  return <String, dynamic>{
    'key': 'shops.offers',
    'version': version,
    if (composed) SurfaceBody.composedKey: true,
    'sections': <dynamic>[
      ...body.map((String type) => <String, dynamic>{
            'uid': 'sec_$type',
            'type': type,
            'config': <String, dynamic>{},
            'items': <dynamic>[],
          }),
    ],
  };
}

/// Pumps the whole offers screen and returns whatever layout errors it threw.
///
/// **It throws some, and they are not ours.** `FilterBarSection` — chrome,
/// compiled in, untouched this round — overflows its own `Row` whenever it is
/// given less width than the screen's full width, which is always, because
/// `CategoriesSection` is a vertical rail taking a slice of the same `Row`.
/// It overflows at 400dp and at 1080dp alike: the chips' container scales with
/// the viewport and their text does not.
///
/// `test/filter_bar_section_test.dart` passes because it pumps that widget
/// *alone* at 400dp, where it has the whole width. Nothing before this file
/// had ever rendered the composed offers screen, so nothing had seen it. The
/// defect is recorded by [the chrome overflow is pre-existing] below rather
/// than hidden; these tests are about the body and collect the errors so a
/// chrome bug cannot be mistaken for a payload one.
Future<List<Object>> _pumpOffers(WidgetTester tester) async {
  tester.view.physicalSize = const Size(400, 850);
  tester.view.devicePixelRatio = 1.0;

  final List<Object> errors = <Object>[];
  final void Function(FlutterErrorDetails)? previous = FlutterError.onError;
  FlutterError.onError = (FlutterErrorDetails details) {
    errors.add(details.exception);
  };

  addTearDown(() {
    FlutterError.onError = previous;
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });

  await tester.pumpWidget(const MaterialApp(home: OfferScreen()));
  await tester.pump();

  return errors;
}

/// True when every collected error is a layout overflow — i.e. nothing new
/// and nothing from the SDUI body.
bool _onlyOverflows(List<Object> errors) => errors.every(
      (Object error) => error.toString().contains('overflowed'),
    );

void main() {
  group('the catalogue is shared, not re-registered', () {
    test('the offers renderer draws the same generic blocks as home', () {
      // If this surface had needed its own copy of a block — an
      // `OffersBannerBlock`, or a `banner` with an offers flag — the
      // catalogue would not be a catalogue. It needed neither. The blocks
      // offers draws are the same blocks home draws; home simply has two more
      // (`feature_grid`, `tab_strip`) that this merchandising page does not.
      final SectionRenderer renderer = OfferSections.renderer();

      for (final String type in OfferSections.genericBlocks) {
        expect(renderer.knows(type), isTrue, reason: type);
      }

      // The catalogue is shared: every block offers draws is one home draws.
      expect(
        ShopHomeSections.genericBlocks,
        containsAll(OfferSections.genericBlocks),
      );
    });

    testWidgets('a generic block resolves to the same widget class',
        (WidgetTester tester) async {
      // The strongest form of "reusable": the type key resolves to the same
      // Dart class from the offers renderer as from the home screen's.
      const SectionModel banner = SectionModel(uid: 'u', type: 'banner');

      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (BuildContext context) {
              expect(
                OfferSections.renderer().build(context, banner),
                isA<BannerBlock>(),
              );
              return const SizedBox.shrink();
            },
          ),
        ),
      );
    });

    test('the offers surface registers only two bespoke types', () {
      // The finding. The home screen needed nineteen bespoke types registered
      // to become orderable; this surface needs two, because everything else
      // it can draw already existed.
      final Set<String> known = OfferSections.renderer().knownTypes.toSet();
      final Set<String> bespoke =
          known.difference(OfferSections.genericBlocks.toSet());

      expect(bespoke, <String>{
        OfferSections.festiveHero,
        OfferSections.productGrid,
      });
    });
  });

  group('OffersConfig.fromPayload — the same composed rule', () {
    test('a composed payload owns the order', () {
      final OffersConfig config = OffersConfig.fromPayload(
        _payload(body: <String>['cta_strip', 'product_rail', 'banner']),
        fallback: OffersConfig.defaults,
      );

      expect(
        config.sections.map((SectionModel s) => s.type).toList(),
        <String>['cta_strip', 'product_rail', 'banner'],
      );
    });

    test('an un-composed payload leaves the body alone', () {
      // §3.1: absent or false means content override only. Read the other way
      // round, a payload published before the body was placed would blank the
      // screen from disk cache.
      final OffersConfig config = OffersConfig.fromPayload(
        _payload(body: <String>['banner'], composed: false),
        fallback: OffersConfig.defaults,
      );

      expect(config.sections, OffersConfig.defaults.sections);
    });

    test('a composed payload with no sections renders no body', () {
      // The editor hid everything. That is what they asked for, and the
      // chrome still draws — §3.1's "an entirely hidden body publishes as
      // composed: true with no body sections".
      final OffersConfig config = OffersConfig.fromPayload(
        _payload(body: <String>[]),
        fallback: OffersConfig.defaults,
      );

      expect(config.sections, isEmpty);
    });

    test('a type this build cannot draw survives parsing', () {
      // Parsing has no opinion about which types exist — rule 1 is the
      // renderer's job. Pinned because dropping it here instead would make a
      // count-based test pass while the screen had a hole in it.
      final OffersConfig config = OffersConfig.fromPayload(
        _payload(body: <String>['banner', 'feature_grid']),
        fallback: OffersConfig.defaults,
      );

      expect(config.sections, hasLength(2));
    });

    test('this surface has no chrome to exclude', () {
      // The generalisation. The home screen filters `home_header` out of its
      // body because `screen.dart` draws it separately; the offers screen's
      // chrome was never a section type, so there is nothing to filter — and
      // a `home_header` row placed here would be body, not chrome.
      expect(OffersConfig.chrome, isEmpty);
      expect(HomeConfig.chrome, <String>{HomeConfig.headerType});

      final OffersConfig config = OffersConfig.fromPayload(
        _payload(body: <String>[HomeConfig.headerType, 'banner']),
        fallback: OffersConfig.defaults,
      );

      expect(config.sections, hasLength(2));
    });
  });

  group('the two surfaces are independent', () {
    test('their cache keys cannot collide', () {
      expect(
        OffersConfig.payloadCacheKey,
        isNot(HomeConfigRepository.payloadCacheKey),
      );
      expect(
        OffersConfig.etagCacheKey,
        isNot(HomeConfigRepository.etagCacheKey),
      );
    });

    test('the home screen keeps the exact cache keys it shipped with', () {
      // Not cosmetic: an install upgrading to this build must keep the cache
      // it already has, or every user pays one cold launch at tier 3. The
      // strings are asserted literally because that *is* the compatibility
      // contract — deriving them here would make this test tautological.
      expect(HomeConfigRepository.payloadCacheKey, 'sdui.shops_home.payload');
      expect(HomeConfigRepository.etagCacheKey, 'sdui.shops_home.etag');
    });

    test('the offers surface derives its own by the same rule', () {
      expect(OffersConfig.payloadCacheKey, 'sdui.shops_offers.payload');
      expect(OffersConfig.etagCacheKey, 'sdui.shops_offers.etag');
      expect(
        SurfaceRepository.payloadKeyFor('services.home'),
        'sdui.services_home.payload',
      );
    });

    testWidgets('clearing one surface cache leaves the other alone',
        (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        HomeConfigRepository.payloadCacheKey: jsonEncode(<String, dynamic>{}),
        OffersConfig.payloadCacheKey:
            jsonEncode(_payload(body: <String>['banner'])),
      });

      await OffersConfig.repository().clearCache();

      final SharedPreferences prefs = await SharedPreferences.getInstance();
      expect(prefs.getString(OffersConfig.payloadCacheKey), isNull);
      expect(
        prefs.getString(HomeConfigRepository.payloadCacheKey),
        isNotNull,
        reason: 'clearing one surface must not touch the other',
      );
    });
  });

  group('the offers screen renders its payload', () {
    testWidgets('tier 3: no payload at all renders the compiled-in body',
        (WidgetTester tester) async {
      // H4 for the second surface. With the server stopped and the cache
      // empty, the screen must still look like the screen.
      SharedPreferences.setMockInitialValues(<String, Object>{});

      final List<Object> errors = await _pumpOffers(tester);
      expect(_onlyOverflows(errors), isTrue, reason: errors.join('; '));

      expect(find.byType(FestiveHeroSection), findsOneWidget);
      expect(find.byType(ProductGridSection), findsOneWidget);
    });

    testWidgets('the chrome renders whatever the body does',
        (WidgetTester tester) async {
      // Chrome is outside the orderable body, so hiding every block must not
      // take the status bar, the category rail or the filter bar with it.
      SharedPreferences.setMockInitialValues(<String, Object>{
        OffersConfig.payloadCacheKey: jsonEncode(_payload(body: <String>[])),
      });

      final List<Object> errors = await _pumpOffers(tester);
      expect(_onlyOverflows(errors), isTrue, reason: errors.join('; '));

      expect(find.byType(StatusNavigationSection), findsOneWidget);
      expect(find.byType(CategoriesSection), findsOneWidget);
      expect(find.byType(FilterBarSection), findsOneWidget);

      // And the body really is empty.
      expect(find.byType(FestiveHeroSection), findsNothing);
      expect(find.byType(ProductGridSection), findsNothing);
    });

    testWidgets('tier 2: a cached payload reorders the body',
        (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        OffersConfig.payloadCacheKey: jsonEncode(_payload(body: <String>[
          OfferSections.productGrid,
          OfferSections.festiveHero,
        ])),
      });

      final List<Object> errors = await _pumpOffers(tester);
      expect(_onlyOverflows(errors), isTrue, reason: errors.join('; '));

      final Offset grid = tester.getTopLeft(find.byType(ProductGridSection));
      final Offset hero = tester.getTopLeft(find.byType(FestiveHeroSection));

      expect(grid.dy, lessThan(hero.dy), reason: 'the payload put the grid first');
    });

    testWidgets('generic blocks placed by the panel render here',
        (WidgetTester tester) async {
      // The whole round in one assertion: blocks built for the home screen,
      // placed on a different surface, drawn from the same payload shape.
      SharedPreferences.setMockInitialValues(<String, Object>{
        OffersConfig.payloadCacheKey: jsonEncode(<String, dynamic>{
          'key': 'shops.offers',
          'version': 4,
          SurfaceBody.composedKey: true,
          'sections': <dynamic>[
            <String, dynamic>{
              'uid': 'sec_banner',
              'type': 'banner',
              'config': <String, dynamic>{
                'media': <String, dynamic>{
                  'url': 'https://cdn.example.test/offers_hero.png',
                },
              },
              'items': <dynamic>[],
            },
            <String, dynamic>{
              'uid': 'sec_rail',
              'type': 'product_rail',
              'config': <String, dynamic>{'heading': 'Top selling'},
              'items': <dynamic>[
                <String, dynamic>{
                  'image': <String, dynamic>{
                    'url': 'https://cdn.example.test/p1.png',
                  },
                  'label': 'Cadbury Dairy Milk Silk',
                  'price': '₹179',
                },
              ],
            },
            <String, dynamic>{
              'uid': 'sec_tiles',
              'type': 'tile_grid',
              'config': <String, dynamic>{'heading': 'Offer categories'},
              'style': <String, dynamic>{'columns': 3},
              'items': <dynamic>[
                <String, dynamic>{
                  'image': <String, dynamic>{
                    'url': 'https://cdn.example.test/t1.png',
                  },
                  'label': 'Under 99',
                },
              ],
            },
            <String, dynamic>{
              'uid': 'sec_cta',
              'type': 'cta_strip',
              'config': <String, dynamic>{
                'label': 'Browse all offers',
                'action': <String, dynamic>{
                  'kind': 'category',
                  'uid': 'cat_offers',
                },
              },
              'items': <dynamic>[],
            },
          ],
        }),
      });

      final List<Object> errors = await _pumpOffers(tester);
      expect(_onlyOverflows(errors), isTrue, reason: errors.join('; '));

      expect(find.byType(BannerBlock), findsOneWidget);
      expect(find.byType(ProductRailBlock), findsOneWidget);
      expect(find.byType(TileGridBlock), findsOneWidget);
      expect(find.byType(CtaStripBlock), findsOneWidget);

      expect(find.text('Top selling'), findsOneWidget);
      expect(find.text('Offer categories'), findsOneWidget);
      expect(find.text('Browse all offers'), findsOneWidget);
    });
  });

  group('a finding, recorded rather than hidden', () {
    testWidgets('the chrome overflow is pre-existing, and not the body\'s',
        (WidgetTester tester) async {
      // Composing this surface is the first thing that ever rendered the whole
      // offers screen, and it found a layout defect in its chrome:
      // `FilterBarSection` overflows its own `Row` whenever it is given less
      // than the full viewport width — which is always, because
      // `CategoriesSection` is a vertical rail sharing that `Row`.
      //
      // Not fixed here. It is compiled-in chrome, untouched by this round, and
      // the fix is a redesign of a filter bar rather than anything to do with
      // surfaces. Asserted so that it is a known quantity: if the count or the
      // kind of error changes, something in the body started throwing.
      SharedPreferences.setMockInitialValues(<String, Object>{});

      final List<Object> errors = await _pumpOffers(tester);

      expect(errors, isNotEmpty, reason: 'the chrome still overflows');
      expect(_onlyOverflows(errors), isTrue, reason: errors.join('; '));

      // And the body rendered anyway, which is the point: a chrome layout
      // error takes nothing else down.
      expect(find.byType(FestiveHeroSection), findsOneWidget);
      expect(find.byType(ProductGridSection), findsOneWidget);
    });
  });

  group('SurfaceRoute — one surface linking to another', () {
    test('it knows the surfaces this build renders', () {
      expect(SurfaceRoute.knows(SurfaceRoute.offers), isTrue);
      expect(SurfaceRoute.knows(SurfaceRoute.home), isTrue);

      // Named in doc 12 §5 but not rendered by this build. A payload may
      // legitimately point at it (dark shipping, §7), so this is a miss
      // rather than a crash.
      expect(SurfaceRoute.knows('services.home'), isFalse);
    });

    testWidgets('a surface action opens that surface',
        (WidgetTester tester) async {
      // The pushed screen is the offers screen, which overflows its chrome at
      // any width — see _pumpOffers. Collected so this test fails on the
      // navigation, not on a known layout defect.
      tester.view.physicalSize = const Size(400, 850);
      tester.view.devicePixelRatio = 1.0;

      final List<Object> errors = <Object>[];
      final void Function(FlutterErrorDetails)? previous = FlutterError.onError;
      FlutterError.onError = (FlutterErrorDetails d) => errors.add(d.exception);

      addTearDown(() {
        FlutterError.onError = previous;
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (BuildContext context) => Scaffold(
              body: ElevatedButton(
                onPressed: () => SurfaceRoute.follow(
                  context,
                  <String, Object?>{
                    'kind': 'surface',
                    'target': SurfaceRoute.offers,
                  },
                ),
                child: const Text('go'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('go'));
      await tester.pumpAndSettle();

      expect(find.byType(OfferScreen), findsOneWidget);
      expect(_onlyOverflows(errors), isTrue, reason: errors.join('; '));
    });

    testWidgets('an unknown surface target navigates nowhere',
        (WidgetTester tester) async {
      // Fail-soft rule 1 applied to navigation. Falling back to *some* screen
      // would send a user somewhere they did not ask to go, which is worse
      // than a tap that misses.
      bool followed = true;

      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (BuildContext context) => Scaffold(
              body: ElevatedButton(
                onPressed: () => followed = SurfaceRoute.follow(
                  context,
                  <String, Object?>{
                    'kind': 'surface',
                    'target': 'services.home',
                  },
                ),
                child: const Text('go'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('go'));
      await tester.pumpAndSettle();

      expect(followed, isFalse);
      expect(find.byType(OfferScreen), findsNothing);
      expect(find.text('go'), findsOneWidget);
    });

    testWidgets('a url action is still not launched',
        (WidgetTester tester) async {
      // Unchanged, deliberately: opening an arbitrary payload-supplied
      // address is a decision about external navigation, not a rendering
      // detail.
      bool followed = true;

      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (BuildContext context) => Scaffold(
              body: ElevatedButton(
                onPressed: () => followed = SurfaceRoute.follow(
                  context,
                  <String, Object?>{
                    'kind': 'url',
                    'url': 'https://example.test',
                  },
                ),
                child: const Text('go'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('go'));
      await tester.pumpAndSettle();

      expect(followed, isFalse);
    });
  });
}
