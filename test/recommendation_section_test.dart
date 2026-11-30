import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/category_section_duplicates/duplicate_grocery_kitchen_section.dart';
import 'package:main_user_app/Shop/category_sections/beauty_personal_care_section.dart';
import 'package:main_user_app/Shop/recommendations/data/local_product_recommendation_repository.dart';
import 'package:main_user_app/Shop/recommendations/data/product_recommendation.dart';
import 'package:main_user_app/Shop/recommendations/data/product_recommendation_repository.dart';
import 'package:main_user_app/Shop/recommendations/data/recommendation_product.dart';
import 'package:main_user_app/Shop/recommendations/ice_cream_recommendation_section.dart';
import 'package:main_user_app/Shop/recommendations/widgets/recommendation_product_card.dart';
import 'package:main_user_app/Shop/screen.dart';

/// Tests for the Shop "Ice-cream product recommendations" section
/// (Figma file `bottom_data`, page `Page 2`, root frame `5:2`).
///
/// Covers:
/// - local repository content (heading, the six exact Figma cards,
///   absent fields staying absent),
/// - Figma geometry tracking (section height 1910, card width 326,
///   derived per-card text positions),
/// - data-driven rendering (any count, any order, visibility),
/// - injectable repository (swapping local → other source without UI
///   changes, loading / empty / error states with retry),
/// - Shop screen placement after Beauty & Personal Care.

const String _assetImage = 'assets/shop/recommendations/rec_lotte_popsicle.png';

/// Fake repository returning a fixed set of recommendations.
class _FixedRepository implements ProductRecommendationRepository {
  const _FixedRepository(this.recommendations);

  final List<ProductRecommendation> recommendations;

  @override
  Future<List<ProductRecommendation>> loadRecommendations() async =>
      recommendations;

  @override
  Future<ProductRecommendation?> loadRecommendation(String sectionId) async {
    for (final ProductRecommendation recommendation in recommendations) {
      if (recommendation.id == sectionId) {
        return recommendation;
      }
    }
    return null;
  }
}

/// Repository that fails the first [loadRecommendation] call, then
/// succeeds — drives the error state and the retry path.
class _FlakyRepository implements ProductRecommendationRepository {
  int calls = 0;

  @override
  Future<List<ProductRecommendation>> loadRecommendations() async =>
      const <ProductRecommendation>[];

  @override
  Future<ProductRecommendation?> loadRecommendation(String sectionId) async {
    calls++;
    if (calls == 1) {
      throw const ProductRecommendationLoadException('offline');
    }
    return LocalProductRecommendationRepository.kIceCreamRecommendation;
  }
}

RecommendationProduct _productWith(
  int index, {
  String? name,
  bool visible = true,
}) {
  return RecommendationProduct(
    id: 'product-$index',
    name: name ?? 'Product $index',
    image: _assetImage,
    photoBox: Rect.fromLTWH(26, 99, 267, 175),
    quantity: '100 ml',
    price: '₹$index 00',
    delivery: '25 mins',
    visible: visible,
  );
}

ProductRecommendation _sectionWith(
  int count, {
  String id = 'ice-cream-recommendations',
  String title = 'Indulgent ice-cream you must try',
  String subtitle = 'Because you bought ice cream tub',
}) {
  return ProductRecommendation(
    id: id,
    title: title,
    subtitle: subtitle,
    products: <RecommendationProduct>[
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
  // Tall enough for a 3-row section (7 products) at the default width;
  // top-aligned so global Y positions match section-relative ones.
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
    await _pumpSection(tester, const IceCreamRecommendationSection());

    expect(find.text('Indulgent ice-cream you must try'), findsOneWidget);
    expect(find.text('Because you bought ice cream tub'), findsOneWidget);
    expect(find.byType(RecommendationProductCard), findsNWidgets(6));
    expect(find.text('See all products'), findsOneWidget);
  });

  testWidgets('renders the exact Figma product strings', (tester) async {
    await _pumpSection(tester, const IceCreamRecommendationSection());

    // Names with the exact Figma line breaks (5:32 et al.).
    expect(find.text('Get-A-Way Black\nForest Ice Cream\nCake Slice'),
        findsOneWidget);
    expect(find.text('Get-A-Way Death\nBy Chocolate Cake\nJar'), findsOneWidget);
    expect(find.text('Lotte Orange &\nStrawberry Ice\nCream Popsicle'),
        findsOneWidget);
    expect(find.text('Get-A-Way Tiramisu\nJar'), findsOneWidget);
    expect(find.text('Get-A-Way\nBlueberry\nCheesecake Jar'), findsOneWidget);
    expect(find.text('Get-A-Way Dark\nTruffle Ice Cream\nStick'), findsOneWidget);

    // Quantities (5:24 et al.), including the two-line one on 5:6.
    expect(find.text('150 ml'), findsOneWidget);
    expect(find.text('75 ml\nPack of 4'), findsOneWidget);
    expect(find.text('70 ml'), findsOneWidget);

    // Prices (5:29 et al.). "₹120" appears twice: card 5:4's price and
    // card 5:9's struck-through MRP.
    expect(find.text('₹120'), findsNWidgets(2));
    expect(find.text('₹173'), findsOneWidget);
    expect(find.text('₹80'), findsOneWidget);
    expect(find.text('₹150'), findsOneWidget);
    expect(find.text('₹188'), findsOneWidget);
    expect(find.text('₹89'), findsOneWidget);

    // MRP strikethroughs (5:30 et al.) — 5:6 has none.
    expect(find.text('₹155'), findsOneWidget);
    expect(find.text('₹230'), findsOneWidget);
    expect(find.text('₹200'), findsOneWidget);
    expect(find.text('₹250'), findsOneWidget);

    // Discounts (5:31 et al.) — including the Price Drop on 5:7.
    expect(find.text('22% OFF on MRP'), findsOneWidget);
    expect(find.text('24% OFF on MRP'), findsNWidgets(2));
    expect(find.text('Price Drop'), findsOneWidget);
    expect(find.text('25% OFF on MRP'), findsOneWidget);

    // Options trays (5:27 et al.).
    expect(find.text('2 options'), findsNWidgets(4));

    // Badges (5:34 et al.) — cards 5:4 and 5:9 only.
    expect(find.text('No Added Sugar'), findsNWidgets(2));

    // Delivery estimates (5:38 et al.).
    expect(find.text('25 mins'), findsNWidgets(6));

    // Low stock (5:166) — card 5:9 only.
    expect(find.text('2 left'), findsOneWidget);
  });

  testWidgets('absent Figma fields are not invented', (tester) async {
    await _pumpSection(tester, const IceCreamRecommendationSection());

    // Card 5:6 has no MRP and no discount → the six prices carry only five
    // struck-through MRPs (all except ₹80's card).
    expect(find.text('₹80'), findsOneWidget);
    // Card 5:5 has no badge → only two badges exist in total (5:4, 5:9).
    expect(find.text('No Added Sugar'), findsNWidgets(2));
    // Only card 5:7 carries the price-drop highlight image.
    final Finder highlight = find.byWidgetPredicate(
      (Widget widget) =>
          widget is Image &&
          widget.image is AssetImage &&
          (widget.image as AssetImage).assetName ==
              'assets/shop/recommendations/rec_price_drop_highlight.png',
    );
    expect(highlight, findsOneWidget);
    // The ADD button exists on every card.
    expect(find.text('ADD'), findsNWidgets(6));
  });

  // ── Figma geometry tracking ────────────────────────────────────────────────

  testWidgets('section height tracks the Figma reference height', (tester) async {
    await _pumpSection(tester, const IceCreamRecommendationSection());
    final Size size = tester.getSize(find.byType(IceCreamRecommendationSection));
    expect(size.width, closeTo(400, 0.5));
    expect(size.height, closeTo(1910 * 400 / 1080, 1.0));
  });

  testWidgets('cards keep the Figma card width at any width', (tester) async {
    await _pumpSection(tester, const IceCreamRecommendationSection());
    final Size card = tester.getSize(find.byType(RecommendationProductCard).first);
    expect(card.width, closeTo(326 * 400 / 1080, 0.5));
    expect(card.height, closeTo(780 * 400 / 1080, 0.5));
  });

  testWidgets('cards are laid out left-to-right in repository order', (
    tester,
  ) async {
    await _pumpSection(
      tester,
      IceCreamRecommendationSection(
        repository: _FixedRepository(<ProductRecommendation>[_sectionWith(3)]),
      ),
    );

    // Three products fill exactly one row, so each card sits further right
    // than the previous one.
    final List<Rect> cardRects = <Rect>[
      for (int i = 0; i < 3; i++)
        tester.getRect(find.byType(RecommendationProductCard).at(i)),
    ];
    for (int i = 1; i < cardRects.length; i++) {
      expect(cardRects[i].left, greaterThan(cardRects[i - 1].left));
    }
  });

  testWidgets('row 2 sits 959 design units from the section top', (tester) async {
    await _pumpSection(
      tester,
      const IceCreamRecommendationSection(),
      width: 1080,
    );
    final Rect row2 = tester.getRect(
      find.byWidgetPredicate(
        (Widget widget) =>
            widget is RecommendationProductCard &&
            widget.product.id == '5:7',
      ),
    );
    expect(row2.left, closeTo(33, 0.5));
    expect(row2.top, closeTo(959, 0.5));
  });

  // ── Derived per-card positions (exact Figma rules) ────────────────────────

  testWidgets('card 5:4 derives the Figma positions', (tester) async {
    const RecommendationProductCard card = RecommendationProductCard(
      product: LocalProductRecommendationRepository.blackForestCakeSlice,
      scale: 1,
    );
    expect(card.quantityTop, 390); // one-line quantity, centered in 87px zone
    expect(card.addLabelTop, 372); // options tray present
    expect(card.nameTop, 565); // price row present
    expect(card.deliveryTextTop, 745); // badge present
    expect(card.priceLeft, 0);
    expect(card.mrpLeft, closeTo(109, 2)); // price right edge (103) + 6
  });

  testWidgets('card 5:6 derives the Figma positions (no MRP/discount/options)',
      (tester) async {
    const RecommendationProductCard card = RecommendationProductCard(
      product: LocalProductRecommendationRepository.lottePopsicle,
      scale: 1,
    );
    expect(card.quantityTop, 374); // two-line quantity
    expect(card.addLabelTop, 390); // no options tray
    expect(card.nameTop, 527); // no price row
    expect(card.deliveryTextTop, 656); // no badge, three-line name
  });

  testWidgets('card 5:7 derives the Figma positions (price drop over '
      'highlight)', (tester) async {
    const RecommendationProductCard card = RecommendationProductCard(
      product: LocalProductRecommendationRepository.tiramisuJar,
      scale: 1,
    );
    expect(card.priceLeft, 10); // shifted onto the highlight
    expect(card.mrpLeft, closeTo(122, 2)); // price right edge (116) + 6
    expect(card.addLabelTop, 390); // no options tray
    expect(card.nameTop, 565); // Price Drop counts as a price row
    expect(card.deliveryTextTop, 664); // two-line name gap 23
  });

  testWidgets('card 5:9 derives the Figma positions (badge + low stock)',
      (tester) async {
    const RecommendationProductCard card = RecommendationProductCard(
      product: LocalProductRecommendationRepository.darkTruffleIceCreamStick,
      scale: 1,
    );
    expect(card.deliveryTextTop, 745); // badge present
  });

  // ── Data-driven rendering (repository is the only content source) ─────────

  testWidgets('renders any product count from the repository (7 → 3 rows)', (
    tester,
  ) async {
    await _pumpSection(
      tester,
      IceCreamRecommendationSection(
        repository: _FixedRepository(<ProductRecommendation>[_sectionWith(7)]),
      ),
    );

    expect(find.byType(RecommendationProductCard), findsNWidgets(7));
    expect(find.text('Product 0'), findsOneWidget);
    expect(find.text('Product 6'), findsOneWidget);
  });

  testWidgets('hidden products are not rendered', (tester) async {
    final ProductRecommendation section = ProductRecommendation(
      id: 'ice-cream-recommendations',
      title: 'Indulgent ice-cream you must try',
      subtitle: 'Because you bought ice cream tub',
      products: <RecommendationProduct>[
        _productWith(0, name: 'Visible'),
        _productWith(1, name: 'Hidden', visible: false),
      ],
      footerLabel: 'See all products',
    );
    await _pumpSection(
      tester,
      IceCreamRecommendationSection(
        repository: _FixedRepository(<ProductRecommendation>[section]),
      ),
    );

    expect(find.text('Visible'), findsOneWidget);
    expect(find.text('Hidden'), findsNothing);
  });

  testWidgets('titles and product fields come from the repository, not the '
      'widget', (tester) async {
    await _pumpSection(
      tester,
      IceCreamRecommendationSection(
        repository: _FixedRepository(
          <ProductRecommendation>[
            _sectionWith(2, title: 'From Repository'),
          ],
        ),
      ),
    );

    expect(find.text('From Repository'), findsOneWidget);
    expect(find.text('Indulgent ice-cream you must try'), findsNothing);
    expect(find.text('Product 1'), findsOneWidget);
  });

  // ── Injectable repository & async states ──────────────────────────────────

  testWidgets('swapping the repository re-renders content without changing '
      'the widget tree', (tester) async {
    tester.view.physicalSize = Size(
      400 * tester.view.devicePixelRatio,
      2200 * tester.view.devicePixelRatio,
    );
    addTearDown(tester.view.reset);

    Widget host(ProductRecommendationRepository repository) {
      return MaterialApp(
        home: Scaffold(
          body: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(
              width: 400,
              child: IceCreamRecommendationSection(repository: repository),
            ),
          ),
        ),
      );
    }

    await tester.pumpWidget(host(const LocalProductRecommendationRepository()));
    await tester.pumpAndSettle();
    expect(find.text('Indulgent ice-cream you must try'), findsOneWidget);
    expect(find.byType(RecommendationProductCard), findsNWidgets(6));

    await tester.pumpWidget(
      host(
        _FixedRepository(
          <ProductRecommendation>[_sectionWith(2, title: 'From API')],
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('From API'), findsOneWidget);
    expect(find.byType(RecommendationProductCard), findsNWidgets(2));
  });

  testWidgets('empty section renders the empty state', (tester) async {
    await _pumpSection(
      tester,
      IceCreamRecommendationSection(
        repository: _FixedRepository(<ProductRecommendation>[_sectionWith(0)]),
      ),
    );

    expect(find.text('No recommendations available'), findsOneWidget);
  });

  testWidgets('unknown section id renders the not-available state', (
    tester,
  ) async {
    await _pumpSection(
      tester,
      IceCreamRecommendationSection(
        repository: _FixedRepository(
          <ProductRecommendation>[_sectionWith(2, id: 'some-other-section')],
        ),
      ),
    );
    expect(find.text('Section not available'), findsOneWidget);
  });

  testWidgets('error state offers retry and recovers on tap', (tester) async {
    final _FlakyRepository flaky = _FlakyRepository();
    await _pumpSection(tester, IceCreamRecommendationSection(repository: flaky));

    expect(find.text("Couldn't load recommendations"), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
    expect(flaky.calls, 1);

    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();

    expect(find.byType(RecommendationProductCard), findsNWidgets(6));
    expect(find.text("Couldn't load recommendations"), findsNothing);
  });

  // ── Image source compatibility ────────────────────────────────────────────

  testWidgets('product image switches between asset and network rendering', (
    tester,
  ) async {
    final ProductRecommendation section = ProductRecommendation(
      id: 'ice-cream-recommendations',
      title: 'Indulgent ice-cream you must try',
      subtitle: 'Because you bought ice cream tub',
      products: <RecommendationProduct>[
        _productWith(0, name: 'Asset product'),
        _productWith(1, name: 'Network product'),
      ],
      footerLabel: 'See all products',
    );
    // Give the network card a network source.
    final ProductRecommendation withNetwork = section.copyWith(
      products: <RecommendationProduct>[
        section.products[0],
        section.products[1].copyWith(
          image: 'https://cdn.example.com/product.png',
        ),
      ],
    );
    await _pumpSection(
      tester,
      IceCreamRecommendationSection(
        repository: _FixedRepository(<ProductRecommendation>[withNetwork]),
      ),
    );

    // cacheWidth wraps the source provider in ResizeImage; unwrap it so the
    // assertion checks the image source rather than the decode-size wrapper.
    ImageProvider source(ImageProvider p) =>
        p is ResizeImage ? p.imageProvider : p;
    bool matches(Image image) {
      final ImageProvider provider = source(image.image);
      return (provider is AssetImage && provider.assetName == _assetImage) ||
          provider is NetworkImage;
    }

    final List<Image> images = tester
        .widgetList<Image>(find.byType(Image))
        .where(matches)
        .toList();
    expect(images, hasLength(2));
    expect(source(images[0].image), isA<AssetImage>());
    expect(source(images[1].image), isA<NetworkImage>());
  });

  // ── Model JSON round trip ─────────────────────────────────────────────────

  test('recommendation product survives a JSON round trip', () {
    final RecommendationProduct product =
        LocalProductRecommendationRepository.blackForestCakeSlice;
    final RecommendationProduct restored =
        RecommendationProduct.fromJson(product.toJson());
    expect(restored, product);
    expect(restored.photoBox, product.photoBox);
    expect(restored.mrp, '₹155');
    expect(restored.optionsCount, 2);
    expect(restored.badge, 'No Added Sugar');
  });

  test('section survives a JSON round trip', () {
    final ProductRecommendation section =
        LocalProductRecommendationRepository.kIceCreamRecommendation;
    final ProductRecommendation restored =
        ProductRecommendation.fromJson(section.toJson());
    expect(restored.id, section.id);
    expect(restored.title, section.title);
    expect(restored.subtitle, section.subtitle);
    expect(restored.products, section.products);
    expect(restored.footerLabel, section.footerLabel);
    expect(restored.footerPreviews, section.footerPreviews);
    expect(restored.bottomPadding, section.bottomPadding);
  });

  // ── Shop screen placement ─────────────────────────────────────────────────

  testWidgets('the recommendation section renders after Beauty & Personal '
      'Care on the Shop screen', (tester) async {
    tester.view.physicalSize = Size(
      400 * tester.view.devicePixelRatio,
      900 * tester.view.devicePixelRatio,
    );
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MaterialApp(home: ShopScreen()));
    await tester.pump();

    // The Shop screen's own scroll view is the outermost one; its child is
    // the column holding every completed Shop section in order.
    final Finder scrollFinder = find
        .descendant(
          of: find.byType(ShopScreen),
          matching: find.byType(SingleChildScrollView),
        )
        .first;
    final SingleChildScrollView scroll =
        tester.widget<SingleChildScrollView>(scrollFinder);
    final List<Widget> shopChildren = (scroll.child! as Column).children;

    final int beautyIndex = shopChildren.indexWhere(
      (Widget w) => w is BeautyPersonalCareSection,
    );
    expect(beautyIndex, greaterThanOrEqualTo(0));
    expect(
      shopChildren.indexWhere((Widget w) => w is IceCreamRecommendationSection),
      beautyIndex + 1,
    );
    // The duplicated category sections now follow the ice-cream section
    // (duplicate Grocery & Kitchen is the immediate successor), so the
    // ice-cream section is no longer the last child of the scroll column.
    expect(shopChildren[beautyIndex + 2], isA<DuplicateGroceryKitchenSection>());
  });
}
