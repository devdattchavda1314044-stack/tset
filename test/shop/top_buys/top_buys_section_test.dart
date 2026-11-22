import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/recommendations/ice_cream_recommendation_section.dart';
import 'package:main_user_app/Shop/screen.dart';
import 'package:main_user_app/Shop/top_buys/top_buys.dart';

/// Tests for the Top buys section (`lib/Shop/top_buys/top_buys.dart`) —
/// the exact copy of the Shop Home Screen's "Indulgent ice-cream you must
/// try" section (`lib/Shop/recommendations/…`, Figma file `bottom_data`,
/// page `Page 2`, root frame `5:2`).
///
/// Covers:
/// - local repository content (heading, the six exact Figma cards, absent
///   fields staying absent),
/// - Figma geometry tracking (section height 1910, card width 326),
/// - injectable repository (loading / empty / error states with retry),
/// - exact parity with the original IceCreamRecommendationSection,
/// - Shop screen category integration (shown when a non-All category is
///   selected, hidden again on All).
const String _assetImage = 'assets/shop/recommendations/rec_lotte_popsicle.png';

/// Fake repository returning a fixed set of recommendations.
class _FixedRepository implements TopBuysRepository {
  const _FixedRepository(this.recommendations);

  final List<TopBuysRecommendation> recommendations;

  @override
  Future<List<TopBuysRecommendation>> loadRecommendations() async =>
      recommendations;

  @override
  Future<TopBuysRecommendation?> loadRecommendation(String sectionId) async {
    for (final TopBuysRecommendation recommendation in recommendations) {
      if (recommendation.id == sectionId) {
        return recommendation;
      }
    }
    return null;
  }
}

/// Repository that fails the first [loadRecommendation] call, then
/// succeeds — drives the error state and the retry path.
class _FlakyRepository implements TopBuysRepository {
  int calls = 0;

  @override
  Future<List<TopBuysRecommendation>> loadRecommendations() async =>
      const <TopBuysRecommendation>[];

  @override
  Future<TopBuysRecommendation?> loadRecommendation(String sectionId) async {
    calls++;
    if (calls == 1) {
      throw const TopBuysLoadException('offline');
    }
    return LocalTopBuysRepository.kTopBuysRecommendation;
  }
}

TopBuysProduct _productWith(int index, {bool visible = true}) {
  return TopBuysProduct(
    id: 'product-$index',
    name: 'Product $index',
    image: _assetImage,
    photoBox: const Rect.fromLTWH(26, 99, 267, 175),
    quantity: '100 ml',
    price: '₹$index 00',
    delivery: '25 mins',
    visible: visible,
  );
}

TopBuysRecommendation _sectionWith(
  int count, {
  String id = 'top-buys',
  String title = 'Indulgent ice-cream you must try',
  String subtitle = 'Because you bought ice cream tub',
}) {
  return TopBuysRecommendation(
    id: id,
    title: title,
    subtitle: subtitle,
    products: <TopBuysProduct>[
      for (int i = 0; i < count; i++) _productWith(i),
    ],
    footerLabel: 'See all products',
  );
}

Future<void> _pumpSection(
  WidgetTester tester,
  Widget section, {
  double width = 400.0,
}) async {
  // Tall enough for the two-row section at the default width and for the
  // full 1910-unit height at the 1080px reference width; top-aligned so
  // global Y positions match section-relative ones.
  tester.view.physicalSize = Size(
    width * tester.view.devicePixelRatio,
    2200 * tester.view.devicePixelRatio,
  );
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: Align(
          alignment: Alignment.topLeft,
          child: SizedBox(width: width, child: section),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

/// All visible texts of a fully rendered section, in widget order.
List<String> _renderedTexts(WidgetTester tester, Type sectionType) {
  final Finder sectionFinder = find.byType(sectionType);
  return tester
      .widgetList<Text>(find.descendant(of: sectionFinder, matching: find.byType(Text)))
      .map((Text text) => text.data ?? '')
      .where((String data) => data.isNotEmpty)
      .toList();
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();

    // Widget tests do not load pubspec fonts automatically; the card line
    // measurement and price width depend on real Poppins metrics.
    final FontLoader poppins = FontLoader('Poppins')
      ..addFont(rootBundle.load('assets/fonts/Poppins-Regular.ttf'))
      ..addFont(rootBundle.load('assets/fonts/Poppins-Medium.ttf'))
      ..addFont(rootBundle.load('assets/fonts/Poppins-SemiBold.ttf'))
      ..addFont(rootBundle.load('assets/fonts/Poppins-Bold.ttf'));
    await poppins.load();
  });

  // ── Local repository content ───────────────────────────────────────────────

  testWidgets('renders the Figma heading and all six product cards', (
    tester,
  ) async {
    await _pumpSection(tester, const TopBuysSection());

    expect(find.text('Indulgent ice-cream you must try'), findsOneWidget);
    expect(find.text('Because you bought ice cream tub'), findsOneWidget);
    expect(find.byType(TopBuysProductCard), findsNWidgets(6));
    expect(find.text('See all products'), findsOneWidget);
  });

  testWidgets('renders the exact Figma product strings', (tester) async {
    await _pumpSection(tester, const TopBuysSection());

    // Names with the exact Figma line breaks (5:32 et al.).
    expect(find.text('Get-A-Way Black\nForest Ice Cream\nCake Slice'),
        findsOneWidget);
    expect(find.text('Get-A-Way Death\nBy Chocolate Cake\nJar'), findsOneWidget);
    expect(find.text('Lotte Orange &\nStrawberry Ice\nCream Popsicle'),
        findsOneWidget);
    expect(find.text('Get-A-Way Tiramisu\nJar'), findsOneWidget);
    expect(find.text('Get-A-Way\nBlueberry\nCheesecake Jar'), findsOneWidget);
    expect(find.text('Get-A-Way Dark\nTruffle Ice Cream\nStick'), findsOneWidget);

    // Prices (5:29 et al.). "₹120" appears twice: card 5:4's price and
    // card 5:9's struck-through MRP.
    expect(find.text('₹120'), findsNWidgets(2));
    expect(find.text('₹80'), findsOneWidget);
    expect(find.text('₹150'), findsOneWidget);
    expect(find.text('₹188'), findsOneWidget);
    expect(find.text('₹89'), findsOneWidget);

    // Discounts (5:31 et al.) — including the Price Drop on 5:7.
    expect(find.text('Price Drop'), findsOneWidget);
    expect(find.text('25% OFF on MRP'), findsOneWidget);

    // Delivery estimates (5:38 et al.).
    expect(find.text('25 mins'), findsNWidgets(6));

    // Low stock (5:166) — card 5:9 only.
    expect(find.text('2 left'), findsOneWidget);
  });

  testWidgets('the ADD button exists on every card and no old Top Buys '
      'carousel content remains', (tester) async {
    await _pumpSection(tester, const TopBuysSection());

    expect(find.text('ADD'), findsNWidgets(6));
    // The previous Top Buys design's content is gone.
    expect(find.text('Top buys'), findsNothing);
    expect(find.text('All Coffee Mugs ▸'), findsNothing);
  });

  // ── Figma geometry tracking ────────────────────────────────────────────────

  testWidgets('section height tracks the Figma reference height', (tester) async {
    await _pumpSection(tester, const TopBuysSection());
    final Size size = tester.getSize(find.byType(TopBuysSection));
    expect(size.width, closeTo(400, 0.5));
    expect(size.height, closeTo(1910 * 400 / 1080, 1.0));
  });

  testWidgets('cards keep the Figma card width at any width', (tester) async {
    await _pumpSection(tester, const TopBuysSection());
    final Size card = tester.getSize(find.byType(TopBuysProductCard).first);
    expect(card.width, closeTo(326 * 400 / 1080, 0.5));
    expect(card.height, closeTo(780 * 400 / 1080, 0.5));
  });

  testWidgets('row 2 sits 959 design units from the section top', (tester) async {
    await _pumpSection(
      tester,
      const TopBuysSection(),
      width: 1080,
    );
    final Rect row2 = tester.getRect(
      find.byWidgetPredicate(
        (Widget widget) =>
            widget is TopBuysProductCard && widget.product.id == '5:7',
      ),
    );
    expect(row2.left, closeTo(33, 0.5)); // first column of row 2
    expect(row2.top, closeTo(959, 0.5));
  });

  // ── Injectable repository & async states ──────────────────────────────────

  testWidgets('swapping the repository re-renders content without changing '
      'the widget tree', (tester) async {
    tester.view.physicalSize = Size(
      400 * tester.view.devicePixelRatio,
      2200 * tester.view.devicePixelRatio,
    );
    addTearDown(tester.view.reset);

    Widget host(TopBuysRepository repository) {
      return MaterialApp(
        home: Scaffold(
          body: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(width: 400, child: TopBuysSection(repository: repository)),
          ),
        ),
      );
    }

    await tester.pumpWidget(host(const LocalTopBuysRepository()));
    await tester.pumpAndSettle();
    expect(find.text('Indulgent ice-cream you must try'), findsOneWidget);
    expect(find.byType(TopBuysProductCard), findsNWidgets(6));

    await tester.pumpWidget(
      host(
        _FixedRepository(<TopBuysRecommendation>[
          _sectionWith(2, title: 'From Repository'),
        ]),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('From Repository'), findsOneWidget);
    expect(find.byType(TopBuysProductCard), findsNWidgets(2));
  });

  testWidgets('hidden products are not rendered', (tester) async {
    final TopBuysRecommendation section = TopBuysRecommendation(
      id: 'top-buys',
      title: 'Indulgent ice-cream you must try',
      subtitle: 'Because you bought ice cream tub',
      products: <TopBuysProduct>[
        _productWith(0, visible: true),
        _productWith(1, visible: false),
      ],
      footerLabel: 'See all products',
    );
    await _pumpSection(
      tester,
      TopBuysSection(repository: _FixedRepository(<TopBuysRecommendation>[section])),
    );

    expect(find.text('Product 0'), findsOneWidget);
    expect(find.text('Product 1'), findsNothing);
  });

  testWidgets('empty section renders the empty state', (tester) async {
    await _pumpSection(
      tester,
      TopBuysSection(
        repository: _FixedRepository(<TopBuysRecommendation>[_sectionWith(0)]),
      ),
    );

    expect(find.text('No recommendations available'), findsOneWidget);
  });

  testWidgets('unknown section id renders the not-available state', (
    tester,
  ) async {
    await _pumpSection(
      tester,
      TopBuysSection(
        repository: _FixedRepository(
          <TopBuysRecommendation>[_sectionWith(2, id: 'some-other-section')],
        ),
      ),
    );
    expect(find.text('Section not available'), findsOneWidget);
  });

  testWidgets('error state offers retry and recovers on tap', (tester) async {
    final _FlakyRepository flaky = _FlakyRepository();
    await _pumpSection(tester, TopBuysSection(repository: flaky));

    expect(find.text("Couldn't load recommendations"), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
    expect(flaky.calls, 1);

    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();

    expect(find.byType(TopBuysProductCard), findsNWidgets(6));
    expect(find.text("Couldn't load recommendations"), findsNothing);
  });

  // ── Model JSON round trip ─────────────────────────────────────────────────

  test('top buys product survives a JSON round trip', () {
    final TopBuysProduct product =
        LocalTopBuysRepository.blackForestCakeSlice;
    final TopBuysProduct restored = TopBuysProduct.fromJson(product.toJson());
    expect(restored, product);
    expect(restored.photoBox, product.photoBox);
    expect(restored.mrp, '₹155');
    expect(restored.optionsCount, 2);
    expect(restored.badge, 'No Added Sugar');
  });

  test('top buys recommendation survives a JSON round trip', () {
    final TopBuysRecommendation section =
        LocalTopBuysRepository.kTopBuysRecommendation;
    final TopBuysRecommendation restored =
        TopBuysRecommendation.fromJson(section.toJson());
    expect(restored.id, 'top-buys');
    expect(restored.title, section.title);
    expect(restored.subtitle, section.subtitle);
    expect(restored.products, section.products);
    expect(restored.footerLabel, section.footerLabel);
    expect(restored.footerPreviews, section.footerPreviews);
    expect(restored.bottomPadding, section.bottomPadding);
  });

  test('local repository data is an exact copy of the ice-cream section', () {
    // Same heading, footer and product content as
    // LocalProductRecommendationRepository.kIceCreamRecommendation — only
    // the section id differs, keeping the two sections independent.
    expect(
      LocalTopBuysRepository.kTopBuysRecommendation.title,
      'Indulgent ice-cream you must try',
    );
    expect(LocalTopBuysRepository.kTopBuysRecommendation.subtitle,
        'Because you bought ice cream tub');
    expect(LocalTopBuysRepository.kTopBuysProducts.length, 6);
    expect(LocalTopBuysRepository.kTopBuysRecommendation.footerLabel,
        'See all products');
    expect(
      LocalTopBuysRepository.kTopBuysRecommendation.id,
      isNot('ice-cream-recommendations'),
    );
  });

  // ── Exact parity with the original ice-cream section ──────────────────────

  testWidgets('renders the same texts and size as the original ice-cream '
      'section', (tester) async {
    tester.view.physicalSize = Size(
      400 * tester.view.devicePixelRatio,
      2200 * tester.view.devicePixelRatio,
    );
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              SizedBox(width: 400, child: const TopBuysSection()),
              SizedBox(width: 400, child: const IceCreamRecommendationSection()),
            ],
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      _renderedTexts(tester, TopBuysSection),
      _renderedTexts(tester, IceCreamRecommendationSection),
    );
    expect(
      tester.getSize(find.byType(TopBuysSection)).height,
      closeTo(
        tester.getSize(find.byType(IceCreamRecommendationSection)).height,
        0.01,
      ),
    );
  });

  // ── Shop screen integration ───────────────────────────────────────────────

  testWidgets('Shop screen shows the section with the exact ice-cream content '
      'when Party is selected, and hides it again on All', (tester) async {
    tester.view.physicalSize = Size(
      400 * tester.view.devicePixelRatio,
      900 * tester.view.devicePixelRatio,
    );
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MaterialApp(home: ShopScreen()));
    await tester.pumpAndSettle();

    expect(find.byType(TopBuysSection), findsNothing);
    // Home shows the title once now. It used to appear twice — the original
    // band and its duplicate — but `home_ice_cream_recommendations` was
    // retired into a `product_rail` (doc 12 G4, §8 step G), leaving only
    // `home_ice_cream_recommendations_encore`, which is a separate widget.
    expect(find.text('Indulgent ice-cream you must try'), findsOneWidget);

    await tester.tap(find.text('Party').first);
    await tester.pumpAndSettle();

    expect(find.byType(TopBuysSection), findsOneWidget);
    expect(find.text('Indulgent ice-cream you must try'), findsOneWidget);
    expect(find.byType(TopBuysProductCard), findsNWidgets(6));
    expect(find.text('See all products'), findsOneWidget);

    await tester.tap(find.text('All').first);
    await tester.pumpAndSettle();

    expect(find.byType(TopBuysSection), findsNothing);
    expect(find.text('Indulgent ice-cream you must try'), findsOneWidget);
  });
}
