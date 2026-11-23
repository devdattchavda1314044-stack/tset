import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/sdui/render/blocks/feature_grid_block.dart';
import 'package:main_user_app/Shop/sdui/render/section_model.dart';
import 'package:main_user_app/Shop/sdui/render/section_renderer.dart';
import 'package:main_user_app/Shop/sdui/render/shop_home_sections.dart';
import 'package:main_user_app/Shop/sdui/render/style_tokens.dart';
import 'package:main_user_app/Shop/sdui/surface_view.dart';

/// `feature_grid` — the fixed composition of §5.2
/// (12-sdui-generic-catalogue.md): one hero tile plus a uniform remainder, the
/// block knowing `items[0]` is the hero by index. What these tests pin: the
/// composition renders, the hero carries the price pair and the remainder the
/// discounts (one item_schema, decided by position), it reflows, and — the
/// done-criteria — two placements with different style tokens render
/// differently from one payload with no app rebuild.

const String _art =
    'assets/shop/festive/products/tea_light_candles/card_background.png';

Map<String, Object?> _tile(
  String label, {
  String? price,
  String? mrp,
  String? discount,
  Object? action,
}) {
    final Map<String, Object?> m = <String, Object?>{
      'image': _art,
      'label': label,
    };
    if (price != null) m['price'] = price;
    if (mrp != null) m['mrp'] = mrp;
    if (discount != null) m['discount'] = discount;
    if (action != null) m['action'] = action;
    return m;
  }

SectionModel _grid({
  required List<Map<String, Object?>> items,
  Map<String, Object?> style = const <String, Object?>{},
  Map<String, Object?> config = const <String, Object?>{},
  String uid = 'sec_feature',
}) =>
    SectionModel(
      uid: uid,
      type: ShopHomeSections.featureGrid,
      style: SectionStyle.fromJson(style),
      config: config,
      items: items,
    );

SectionRenderer _renderer({void Function(Map<String, Object?>)? onAction}) =>
    ShopHomeSections.renderer(
      partyTabIndex: 0,
      onPartyTabSelected: (_) {},
      partyCarouselController: ScrollController(),
      onBlockAction: onAction,
    );

void main() {
  group('the fixed composition', () {
    test('items[0] is the hero; the rest are the remainder', () {
      final List<FeatureGridEntry> tiles = FeatureGridEntry.parseAll(
        <Map<String, Object?>>[
          _tile('Hero', price: '₹149', mrp: '₹599'),
          _tile('R1', discount: '50% OFF'),
          _tile('R2', discount: '30% OFF'),
          _tile('R3', discount: '40% OFF'),
          _tile('R4', discount: '20% OFF'),
        ],
      );
      expect(tiles.length, 5);
      // The hero carries the price pair; the remainder carry discounts. One
      // item_schema, decided by position — never a per-item token.
      expect(tiles.first.price, '₹149');
      expect(tiles.first.mrp, '₹599');
      expect(tiles.first.discount, isNull);
      for (final FeatureGridEntry r in tiles.sublist(1)) {
        expect(r.discount, isNotNull);
        expect(r.price, isNull);
      }
    });

    test('the composition needs a hero and a remainder', () {
      expect(FeatureGridEntry.parseAll(<Map<String, Object?>>[]), isEmpty);
      expect(
        FeatureGridEntry.parseAll(<Map<String, Object?>>[_tile('Lonely')]).length,
        1,
      );
    });

    test('a row with no usable image or no label is dropped', () {
      expect(
        FeatureGridEntry.parse(
          <String, Object?>{'image': '../x.png', 'label': 'Bad'},
        ),
        isNull,
      );
      expect(
        FeatureGridEntry.parse(<String, Object?>{'image': _art}),
        isNull, // no label
      );
    });
  });

  group('a feature_grid renders and reflows', () {
    testWidgets('the hero and the remainder both paint', (tester) async {
      tester.view.physicalSize = const Size(420, 1400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: SizedBox(
                width: 420,
                child: FeatureGridBlock(
                  section: _grid(
                    config: <String, Object?>{'heading': 'Festive Picks'},
                    items: <Map<String, Object?>>[
                      _tile('Hero', price: '₹149', mrp: '₹599'),
                      _tile('Bedsheets', discount: '50% OFF'),
                      _tile('Gift Boxes', discount: '30% OFF'),
                      _tile('Appliances', discount: '40% OFF'),
                      _tile('Halloween', discount: '20% OFF'),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(FeatureGridBlock), findsOneWidget);
      expect(find.text('Festive Picks'), findsOneWidget);
      expect(find.text('Hero'), findsOneWidget);
      expect(find.text('Bedsheets'), findsOneWidget);
      expect(find.text('Halloween'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('fewer than two items renders nothing', (tester) async {
      tester.view.physicalSize = const Size(420, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: SizedBox(
                width: 420,
                child: FeatureGridBlock(
                  section: _grid(items: <Map<String, Object?>>[_tile('Lonely')]),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // The block returns SizedBox.shrink — it is present but paints nothing,
      // so neither its heading-less hero nor any label appears.
      expect(find.text('Lonely'), findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('a wider screen shows the same composition, not a scaled one',
        (tester) async {
      for (final double width in <double>[360, 420, 800]) {
        tester.view.physicalSize = Size(width, 1600);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: SingleChildScrollView(
                child: SizedBox(
                  width: width,
                  child: FeatureGridBlock(
                    section: _grid(
                      items: <Map<String, Object?>>[
                        _tile('Hero', price: '₹149'),
                        _tile('R1', discount: '50% OFF'),
                        _tile('R2', discount: '30% OFF'),
                        _tile('R3', discount: '40% OFF'),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byType(FeatureGridBlock), findsOneWidget);
        expect(tester.takeException(), isNull);
      }
    });
  });

  group('two placements, different tokens, one payload (the done-criteria proof)', () {
    testWidgets('render differently with no app rebuild', (tester) async {
      // One published payload, two feature_grid blocks, different style tokens.
      final List<SectionModel> sections = <SectionModel>[
        _grid(
          uid: 'sec_a',
          config: <String, Object?>{'heading': 'Festive Picks'},
          // show_heading defaults true, so this one shows its heading.
          style: const <String, Object?>{'background': 'dark_band'},
          items: <Map<String, Object?>>[
            _tile('Hero A', price: '₹149', mrp: '₹599'),
            _tile('R1', discount: '50% OFF'),
            _tile('R2', discount: '30% OFF'),
          ],
        ),
        _grid(
          uid: 'sec_b',
          config: <String, Object?>{'heading': 'Season Specials'},
          // show_heading false: this one hides its heading.
          style: const <String, Object?>{'show_heading': false},
          items: <Map<String, Object?>>[
            _tile('Hero B', price: '₹99'),
            _tile('R3', discount: '20% OFF'),
            _tile('R4', discount: '10% OFF'),
          ],
        ),
      ];

      tester.view.physicalSize = const Size(420, 1800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (BuildContext context) => SingleChildScrollView(
                child: SizedBox(
                  width: 420,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: SurfaceView.children(
                      context,
                      sections,
                      _renderer(),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Both placements render — the same block type twice from one payload.
      expect(find.byType(FeatureGridBlock), findsNWidgets(2));

      // Different style tokens → different render: the first shows its
      // heading, the second (show_heading: false) does not.
      expect(find.text('Festive Picks'), findsOneWidget);
      expect(find.text('Season Specials'), findsNothing);

      // The two placements carry different items, so different copy too.
      expect(find.text('Hero A'), findsOneWidget);
      expect(find.text('Hero B'), findsOneWidget);

      expect(tester.takeException(), isNull);
    });
  });
}
