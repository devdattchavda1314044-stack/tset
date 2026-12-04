import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/sdui/render/blocks/tile_grid_block.dart';
import 'package:main_user_app/Shop/sdui/render/section_model.dart';
import 'package:main_user_app/Shop/sdui/render/section_renderer.dart';
import 'package:main_user_app/Shop/sdui/render/shop_home_sections.dart';
import 'package:main_user_app/Shop/sdui/render/style_tokens.dart';
import 'package:main_user_app/Shop/sdui/surface_view.dart';

/// The second generic catalogue block (12-sdui-generic-catalogue.md §5).
///
/// What these tests are really about: **`columns` drives the grid and the
/// tiles size from the available width.** The band this replaces,
/// `GiftingCornerSection`, computes `scale = width / 400` and multiplies
/// every position, size and font size by it — the `_DesignScale` trap doc 12
/// §10.3 names. A regression towards that is what this file exists to catch.

const String _img = 'https://cdn.example.com/tiles/';

Map<String, Object?> _item(String label, {String? discount, String? price, String? mrp, Object? action}) {
  return <String, Object?>{
    'image': <String, Object?>{'url': '$_img${label.toLowerCase()}.png', 'kind': 'image'},
    'label': label,
    'discount': ?discount,
    'price': ?price,
    'mrp': ?mrp,
    'action': ?action,
  };
}

SectionModel _grid({
  List<Map<String, Object?>>? items,
  Map<String, Object?> style = const <String, Object?>{},
  Map<String, Object?> config = const <String, Object?>{},
  String uid = 'sec_grid',
}) {
  return SectionModel(
    uid: uid,
    type: ShopHomeSections.tileGrid,
    style: SectionStyle.fromJson(style),
    config: config,
    items: items ??
        <Map<String, Object?>>[
          _item('Chocolates'),
          _item('Dry fruits'),
          _item('Sweets'),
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
  tester.view.physicalSize = Size(width, 1600);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: SingleChildScrollView(
          child: SizedBox(
            width: width,
            child: TileGridBlock(section: section, onAction: onAction),
          ),
        ),
      ),
    ),
  );
}

void main() {
  group('reflow, not scale', () {
    testWidgets('columns decides the count; width decides the tile size',
        (WidgetTester tester) async {
      for (final int columns in <int>[2, 3, 4]) {
        await _pump(
          tester,
          _grid(
            items: <Map<String, Object?>>[
              for (int i = 0; i < 4; i++) _item('Tile $i'),
            ],
            style: <String, Object?>{'columns': columns, 'item_gap': 'sm'},
          ),
          width: 400,
        );

        // 4 tiles always render, whatever the column count — `columns` is a
        // layout choice, not a cap on content.
        expect(find.byType(AspectRatio), findsNWidgets(4));

        final double tile = tester.getSize(find.byType(AspectRatio).first).width;
        final double expected = (400 - 8 * (columns - 1)) / columns;

        expect(tile, closeTo(expected, 0.5),
            reason: 'at $columns columns the tile should divide the width');
      }
    });

    testWidgets('a wider screen gives wider tiles, not bigger text',
        (WidgetTester tester) async {
      // The heart of it. A scaling approach would grow the label with the
      // width; here only the layout moves.
      final SectionModel section = _grid(
        style: <String, Object?>{'columns': 3, 'item_gap': 'sm'},
      );

      await _pump(tester, section, width: 360);
      final double narrowTile = tester.getSize(find.byType(AspectRatio).first).width;
      final double narrowText =
          tester.widget<Text>(find.text('Chocolates')).style!.fontSize!;

      await _pump(tester, section, width: 900);
      final double wideTile = tester.getSize(find.byType(AspectRatio).first).width;
      final double wideText =
          tester.widget<Text>(find.text('Chocolates')).style!.fontSize!;

      expect(wideTile, greaterThan(narrowTile));
      expect(wideText, narrowText);
    });

    testWidgets('with no columns sent, the count is derived from the width',
        (WidgetTester tester) async {
      // The server requires `columns` for a grid, but a payload from a newer
      // panel might omit it. Deriving beats a constant that could put four
      // tiles on a narrow phone.
      await _pump(
        tester,
        _grid(style: <String, Object?>{'card_size': 'm', 'item_gap': 'sm'}),
        width: 360,
      );
      final double narrow = tester.getSize(find.byType(AspectRatio).first).width;

      await _pump(
        tester,
        _grid(style: <String, Object?>{'card_size': 'm', 'item_gap': 'sm'}),
        width: 1000,
      );
      final double wide = tester.getSize(find.byType(AspectRatio).first).width;

      // More room, more columns, so each tile is not simply proportionally
      // bigger — that is the difference from scaling.
      expect(wide, lessThan(narrow * (1000 / 360)));
    });

    test('a derived count stays inside what the vocabulary can express', () {
      // §4.2 permits 2, 3 or 4. A block must never render a layout an editor
      // could not have chosen.
      const SectionStyle style = SectionStyle.defaults;

      for (final double width in <double>[0, 1, 320, 400, 1200, 4000]) {
        final int columns = TileGridBlock.deriveColumns(width, 8, style);

        expect(columns, greaterThanOrEqualTo(TileGridBlock.minColumns));
        expect(columns, lessThanOrEqualTo(TileGridBlock.maxColumns));
      }

      // Not finite, and zero: both answer with the floor rather than throwing.
      expect(
        TileGridBlock.deriveColumns(double.infinity, 8, style),
        TileGridBlock.minColumns,
      );
    });

    testWidgets('the aspect token shapes the tile', (WidgetTester tester) async {
      await _pump(
        tester,
        _grid(style: <String, Object?>{'columns': 3, 'aspect': '1:1'}),
      );
      expect(
        tester.widgetList<AspectRatio>(find.byType(AspectRatio)).first.aspectRatio,
        1,
      );

      await _pump(
        tester,
        _grid(style: <String, Object?>{'columns': 3, 'aspect': '4:5'}),
      );
      expect(
        tester.widgetList<AspectRatio>(find.byType(AspectRatio)).first.aspectRatio,
        4 / 5,
      );
    });
  });

  group('items', () {
    testWidgets('a row with no usable artwork is dropped; a name is optional',
        (WidgetTester tester) async {
      await _pump(
        tester,
        _grid(
          items: <Map<String, Object?>>[
            _item('Good one'),
            <String, Object?>{'label': 'No image'},
            <String, Object?>{
              'image': <String, Object?>{'url': '${_img}x.png'},
            },
            <String, Object?>{
              'image': <String, Object?>{'url': '/relative/path.png'},
              'label': 'Relative url',
            },
            _item('Another good one'),
          ],
          style: <String, Object?>{'columns': 2},
        ),
      );

      // Three survivors (the unnamed picture among them), and no empty squares
      // where the others were.
      expect(find.byType(AspectRatio), findsNWidgets(3));
      expect(find.text('Good one'), findsOneWidget);
      expect(find.text('Another good one'), findsOneWidget);
      expect(find.text('No image'), findsNothing);
      expect(find.text('Relative url'), findsNothing);
    });

    testWidgets('a block with no usable rows renders nothing at all',
        (WidgetTester tester) async {
      await _pump(
        tester,
        _grid(items: <Map<String, Object?>>[], config: <String, Object?>{'heading': 'Empty'}),
      );

      expect(find.byType(AspectRatio), findsNothing);
      // Not even the heading: a grid with no tiles is not a grid.
      expect(find.text('Empty'), findsNothing);
    });

    testWidgets('tile artwork keeps the bundled asset as its fallback',
        (WidgetTester tester) async {
      await _pump(tester, _grid(style: <String, Object?>{'columns': 3}));

      // In a widget test the network image never resolves, so this is what a
      // phone shows on a failed fetch: the card ground the bespoke tiles draw
      // under their product art, not a hole.
      final Iterable<String> assets = tester
          .widgetList<Image>(find.byType(Image))
          .map((Image image) => image.image)
          .whereType<AssetImage>()
          .map((AssetImage a) => a.assetName);

      expect(assets, contains(TileGridBlock.fallbackAsset));
    });

    testWidgets('price, mrp and discount render when present',
        (WidgetTester tester) async {
      await _pump(
        tester,
        _grid(
          items: <Map<String, Object?>>[
            _item('Sweets', price: '₹149', mrp: '₹249', discount: '40% OFF'),
          ],
          style: <String, Object?>{'columns': 2},
        ),
      );

      expect(find.text('₹149'), findsOneWidget);
      expect(find.text('₹249'), findsOneWidget);
      expect(find.text('40% OFF'), findsOneWidget);
    });

    testWidgets('a tile tap reports its own action',
        (WidgetTester tester) async {
      Map<String, Object?>? fired;

      await _pump(
        tester,
        _grid(
          items: <Map<String, Object?>>[
            _item('Tappable', action: <String, Object?>{
              'kind': 'surface',
              'target': 'shops.offers',
            }),
            _item('Plain'),
          ],
          style: <String, Object?>{'columns': 2},
        ),
        onAction: (Map<String, Object?> a) => fired = a,
      );

      // Only the tile with an action is tappable.
      expect(find.byType(InkWell), findsOneWidget);

      await tester.tap(find.byType(InkWell));
      expect(fired?['target'], 'shops.offers');
    });
  });

  group('heading', () {
    testWidgets('shows by default and hides on show_heading false',
        (WidgetTester tester) async {
      final Map<String, Object?> config = <String, Object?>{
        'heading': 'Gifting Corner',
        'tagline': 'Sweets, dry fruits and hampers',
      };

      await _pump(
        tester,
        _grid(config: config, style: <String, Object?>{'columns': 3}),
      );
      expect(find.text('Gifting Corner'), findsOneWidget);
      expect(find.text('Sweets, dry fruits and hampers'), findsOneWidget);

      await _pump(
        tester,
        _grid(
          config: config,
          style: <String, Object?>{'columns': 3, 'show_heading': false},
        ),
      );
      expect(find.text('Gifting Corner'), findsNothing);
      // The tiles are still there; only the heading went.
      expect(find.byType(AspectRatio), findsNWidgets(3));
    });
  });

  group('styled per placement', () {
    testWidgets('one type twice, different columns and ground, one payload',
        (WidgetTester tester) async {
      // The end-to-end property the brief names: two placements of one block,
      // from a single published payload, laid out differently with no app
      // rebuild.
      final List<SectionModel> sections = <SectionModel>[
        _grid(
          uid: 'sec_a',
          style: <String, Object?>{
            'columns': 2,
            'background': 'dark_band',
            'item_gap': 'sm',
          },
        ),
        _grid(
          uid: 'sec_b',
          style: <String, Object?>{
            'columns': 4,
            'background': 'peach',
            'item_gap': 'sm',
          },
          items: <Map<String, Object?>>[
            for (int i = 0; i < 4; i++) _item('B$i'),
          ],
        ),
      ];

      tester.view.physicalSize = const Size(400, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SizedBox(
              width: 400,
              child: Builder(
                builder: (BuildContext context) => SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children:
                        SurfaceView.children(context, sections, _renderer()),
                  ),
                ),
              ),
            ),
          ),
        ),
      );

      final List<TileGridBlock> grids =
          tester.widgetList<TileGridBlock>(find.byType(TileGridBlock)).toList();
      expect(grids.length, 2);

      // Different grounds, from one type.
      expect(
        grids.map((TileGridBlock g) => g.section.style.backgroundColor).toList(),
        <Color>[
          SectionBackground.darkBand.color,
          SectionBackground.peach.color,
        ],
      );

      // Different layouts, from one type: two across versus four across, so
      // the first placement's tiles are visibly wider.
      final double twoUp = tester.getSize(find.byType(AspectRatio).first).width;
      final double fourUp = tester.getSize(find.byType(AspectRatio).last).width;

      expect(twoUp, closeTo((400 - 8) / 2, 0.5));
      expect(fourUp, closeTo((400 - 8 * 3) / 4, 0.5));
      expect(twoUp, greaterThan(fourUp));
    });
  });

  group('catalogue registration', () {
    test('tile_grid is renderable and is a compiled-in default', () {
      // Option A (doc 12 §2, H4 reframed): a generic block's compiled-in
      // instance is its entry in the bundled default payload, not nothing. The
      // six category bands retired into `tile_grid`, so it is in `defaults`.
      expect(_renderer().knows(ShopHomeSections.tileGrid), isTrue);
      expect(
        ShopHomeSections.defaults
            .any((SectionModel s) => s.type == ShopHomeSections.tileGrid),
        isTrue,
      );
    });

    test('the bands it retired, and the one that retired into its own block', () {
      final SectionRenderer renderer = _renderer();

      // Retired into this block: uniform grids. Gifting corner (3 tiles) and
      // festive season essentials (4 tiles), and the six category bands.
      expect(renderer.knows(ShopHomeSections.retiredGiftingCorner), isFalse);
      expect(
        ShopHomeSections.retired[ShopHomeSections.retiredGiftingCorner],
        ShopHomeSections.tileGrid,
      );
      expect(renderer.knows(ShopHomeSections.retiredFestiveSeasonEssentials),
          isFalse);
      expect(renderer.knows(ShopHomeSections.retiredGroceryKitchen), isFalse);

      // Festive products retired into its own block, `feature_grid` (§5.2): its
      // first tile spans two rows, a span is per-item geometry, and
      // 03-design-system.md §4.3 refuses per-item geometry outright — so a
      // uniform grid could not take it.
      expect(renderer.knows(ShopHomeSections.retiredFestiveProducts), isFalse);
      expect(
        ShopHomeSections.retired[ShopHomeSections.retiredFestiveProducts],
        ShopHomeSections.featureGrid,
      );
    });
  });
}
