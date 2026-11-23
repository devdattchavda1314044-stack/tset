import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/sdui/render/blocks/product_rail_block.dart';
import 'package:main_user_app/Shop/sdui/render/blocks/tab_strip_block.dart';
import 'package:main_user_app/Shop/sdui/render/section_model.dart';
import 'package:main_user_app/Shop/sdui/render/section_renderer.dart';
import 'package:main_user_app/Shop/sdui/render/shop_home_sections.dart';
import 'package:main_user_app/Shop/sdui/render/style_tokens.dart';
import 'package:main_user_app/Shop/sdui/surface_view.dart';

/// `tab_strip` — the composite of §5.6 (12-sdui-generic-catalogue.md): one
/// block owning tabs and the rail together, the tabs driving the rail. What
/// these pin: nested items parse (the first nested-content block), the
/// composite owns the selection (tapping a tab switches the rail — the whole
/// reason it is one block, not two plus a channel), and two placements with
/// different tokens render differently from one payload.

const String _art =
    'assets/shop/festive/products/tea_light_candles/card_background.png';

Map<String, Object?> _product(String label) => <String, Object?>{
      'image': _art,
      'label': label,
    };

Map<String, Object?> _tab(
  String label, {
  String? startingPrice,
  required List<String> productLabels,
}) {
    final Map<String, Object?> m = <String, Object?>{
      'label': label,
      'thumbnail': _art,
      'products': <Map<String, Object?>>[
        for (final String p in productLabels) _product(p),
      ],
    };
    if (startingPrice != null) m['starting_price'] = startingPrice;
    return m;
  }

SectionModel _strip({
  required List<Map<String, Object?>> tabs,
  Map<String, Object?> style = const <String, Object?>{},
  Map<String, Object?> config = const <String, Object?>{},
  String uid = 'sec_tabs',
}) =>
    SectionModel(
      uid: uid,
      type: ShopHomeSections.tabStrip,
      style: SectionStyle.fromJson(style),
      config: config,
      items: tabs,
    );

SectionRenderer _renderer() => ShopHomeSections.renderer(
      partyTabIndex: 0,
      onPartyTabSelected: (_) {},
      partyCarouselController: ScrollController(),
    );

Future<void> _pump(WidgetTester tester, SectionModel section) async {
  tester.view.physicalSize = const Size(420, 1400);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: SingleChildScrollView(
          child: SizedBox(
            width: 420,
            child: TabStripBlock(section: section),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  group('nested items — the first nested-content block', () {
    test('a tab carries its own products', () {
      final List<TabStripTab> tabs = TabStripTab.parseAll(
        <Map<String, Object?>>[
          _tab('Halloween', startingPrice: '₹39', productLabels: <String>['P1', 'P2']),
          _tab('Candy', startingPrice: '₹19', productLabels: <String>['P3']),
        ],
      );
      expect(tabs.length, 2);
      expect(tabs[0].label, 'Halloween');
      expect(tabs[0].startingPrice, '₹39');
      expect(tabs[0].products.length, 2);
      expect(tabs[1].products.length, 1);
    });

    test('a tab with no label or no thumbnail is dropped', () {
      expect(
        TabStripTab.parse(<String, Object?>{'thumbnail': _art}),
        isNull, // no label
      );
      expect(
        TabStripTab.parse(<String, Object?>{'label': 'X', 'thumbnail': '../x'}),
        isNull, // unusable thumbnail
      );
    });
  });

  group('the composite owns the selection', () {
    testWidgets('the rail shows the selected tab, and tapping a tab switches it',
        (WidgetTester tester) async {
      final SectionModel section = _strip(
        config: <String, Object?>{'heading': 'Party collections'},
        tabs: <Map<String, Object?>>[
          _tab('Halloween', productLabels: <String>['Pumpkin', 'Spooky']),
          _tab('Candy', productLabels: <String>['Lollipop', 'Gummy']),
        ],
      );

      await _pump(tester, section);

      // The selected tab (0) drives the rail, so its products show.
      expect(find.byType(TabStripBlock), findsOneWidget);
      expect(find.text('Party collections'), findsOneWidget);
      expect(find.text('Halloween'), findsOneWidget);
      expect(find.text('Candy'), findsOneWidget);
      expect(find.text('Pumpkin'), findsOneWidget);
      expect(find.text('Spooky'), findsOneWidget);
      // The other tab's products are not shown yet.
      expect(find.text('Lollipop'), findsNothing);

      // Tap the second tab. The selection is the block's own state, and the
      // rail follows it — the whole reason this is one block, not two plus a
      // channel (§5.6).
      await tester.tap(find.text('Candy'));
      await tester.pumpAndSettle();

      expect(find.text('Lollipop'), findsOneWidget);
      expect(find.text('Gummy'), findsOneWidget);
      expect(find.text('Pumpkin'), findsNothing);

      expect(tester.takeException(), isNull);
    });

    testWidgets('a tab with no products renders the tabs and no rail',
        (WidgetTester tester) async {
      final SectionModel section = _strip(
        tabs: <Map<String, Object?>>[
          _tab('Empty', productLabels: <String>[]),
        ],
      );

      await _pump(tester, section);

      expect(find.text('Empty'), findsOneWidget);
      // No products, so no rail (no ProductRailBlock under the tab).
      expect(find.byType(ProductRailBlock), findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('no tabs renders nothing', (WidgetTester tester) async {
      await _pump(tester, _strip(tabs: <Map<String, Object?>>[]));
      expect(find.byType(TabStripBlock), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  group('two placements, different tokens, one payload (the done-criteria proof)', () {
    testWidgets('render differently with no app rebuild', (WidgetTester tester) async {
      final List<SectionModel> sections = <SectionModel>[
        _strip(
          uid: 'sec_a',
          config: <String, Object?>{'heading': 'Party collections'},
          // show_heading defaults true, so this one shows its heading.
          style: const <String, Object?>{'background': 'dark_band'},
          tabs: <Map<String, Object?>>[
            _tab('Halloween', productLabels: <String>['Pumpkin']),
          ],
        ),
        _strip(
          uid: 'sec_b',
          config: <String, Object?>{'heading': 'Quiet collection'},
          // show_heading false: this one hides its heading.
          style: const <String, Object?>{'show_heading': false},
          tabs: <Map<String, Object?>>[
            _tab('Candy', productLabels: <String>['Lollipop']),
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
                    children: SurfaceView.children(context, sections, _renderer()),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Both placements render — the same block type twice from one payload.
      expect(find.byType(TabStripBlock), findsNWidgets(2));

      // Different style tokens → different render: the first shows its heading,
      // the second (show_heading: false) does not.
      expect(find.text('Party collections'), findsOneWidget);
      expect(find.text('Quiet collection'), findsNothing);

      expect(tester.takeException(), isNull);
    });
  });
}
