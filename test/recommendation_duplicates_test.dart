import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/category_sections/beauty_personal_care_section.dart';
import 'package:main_user_app/Shop/category_section_duplicates/duplicate_beauty_personal_care_section.dart';
import 'package:main_user_app/Shop/category_section_duplicates/duplicate_grocery_kitchen_section.dart';
import 'package:main_user_app/Shop/category_section_duplicates/duplicate_snacks_drinks_section.dart';
import 'package:main_user_app/Shop/recommendation_duplicates/data/duplicate_product_recommendation.dart';
import 'package:main_user_app/Shop/recommendation_duplicates/data/duplicate_product_recommendation_repository.dart';
import 'package:main_user_app/Shop/recommendation_duplicates/data/duplicate_recommendation_product.dart';
import 'package:main_user_app/Shop/recommendation_duplicates/data/local_duplicate_product_recommendation_repository.dart';
import 'package:main_user_app/Shop/recommendation_duplicates/duplicate_ice_cream_recommendation_section.dart';
import 'package:main_user_app/Shop/recommendations/ice_cream_recommendation_section.dart';
import 'package:main_user_app/Shop/screen.dart';

/// Tests for the duplicated "Ice-cream product recommendations" section —
/// the independent second occurrence of the Figma `bottom_data` → Page 2
/// frame `5:2` UI at the absolute end of the Shop screen.
///
/// Covers:
/// - the separate local repository serving the exact Figma data under the
///   distinct section id `ice-cream-recommendations-duplicate`,
/// - the per-card data integrity (heights, flags, absent fields),
/// - data-driven behavior (injectable repository, swap, unknown id),
/// - Shop screen placement as the absolute last section.
class _FixedRepository implements DuplicateProductRecommendationRepository {
  const _FixedRepository(this.sections);

  final List<DuplicateProductRecommendation> sections;

  @override
  Future<List<DuplicateProductRecommendation>> loadRecommendations() async =>
      sections;

  @override
  Future<DuplicateProductRecommendation?> loadRecommendation(
    String sectionId,
  ) async {
    for (final DuplicateProductRecommendation section in sections) {
      if (section.id == sectionId) {
        return section;
      }
    }
    return null;
  }
}

DuplicateProductRecommendation _sectionWith(
  String id,
  String title, {
  List<DuplicateRecommendationProduct> products = const <DuplicateRecommendationProduct>[],
}) {
  return DuplicateProductRecommendation(
    id: id,
    title: title,
    subtitle: 'Because you bought ice cream tub',
    products: products,
    footerLabel: 'See all products',
  );
}

DuplicateRecommendationProduct _productWith(String id, String name) {
  return DuplicateRecommendationProduct(
    id: id,
    name: name,
    image: 'assets/shop/recommendations/rec_tiramisu_jar.png',
    photoBox: Rect.fromLTWH(27, 77, 266, 200),
    quantity: '80 g',
    price: '₹150',
    delivery: '25 mins',
  );
}

Future<void> _pumpSection(WidgetTester tester, Widget section) async {
  tester.view.physicalSize = Size(
    400 * tester.view.devicePixelRatio,
    2200 * tester.view.devicePixelRatio,
  );
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: Align(
          alignment: Alignment.topLeft,
          child: SizedBox(width: 400, child: section),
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
    // counting and price width measuring depend on real Poppins metrics.
    final FontLoader poppins = FontLoader('Poppins')
      ..addFont(rootBundle.load('assets/fonts/Poppins-Regular.ttf'))
      ..addFont(rootBundle.load('assets/fonts/Poppins-Medium.ttf'))
      ..addFont(rootBundle.load('assets/fonts/Poppins-SemiBold.ttf'))
      ..addFont(rootBundle.load('assets/fonts/Poppins-Bold.ttf'));
    await poppins.load();
  });

  // ── Separate repository content ───────────────────────────────────────────

  test('duplicate repository serves the exact Figma data under its own id',
      () async {
    const LocalDuplicateProductRecommendationRepository repository =
        LocalDuplicateProductRecommendationRepository();

    final DuplicateProductRecommendation? section = await repository
        .loadRecommendation(DuplicateIceCreamRecommendationSection.sectionId);
    expect(section, isNotNull);
    expect(section!.id, 'ice-cream-recommendations-duplicate');
    expect(
      DuplicateIceCreamRecommendationSection.sectionId,
      isNot(IceCreamRecommendationSection.sectionId),
    );

    // Exact heading and footer content of frame 5:2.
    expect(section.title, 'Indulgent ice-cream you must try');
    expect(section.subtitle, 'Because you bought ice cream tub');
    expect(section.footerLabel, 'See all products');
    expect(section.footerPreviews, hasLength(3));
    expect(section.bottomPadding, 20.0);

    // The six cards 5:4–5:9, in Figma layer order.
    expect(section.products, hasLength(6));
    expect(
      section.products.map((DuplicateRecommendationProduct p) => p.id),
      <String>['5:4', '5:5', '5:6', '5:7', '5:8', '5:9'],
    );
    expect(
      await repository.loadRecommendations(),
      <DuplicateProductRecommendation>[section],
    );
  });

  test('duplicate repository keeps the per-card Figma data intact', () {
    final List<DuplicateRecommendationProduct> cards =
        LocalDuplicateProductRecommendationRepository
            .kDuplicateRecommendationProducts;

    // Row heights: 780 / 780 / 780 / 775 / 775 / 775.
    expect(
      cards.map((DuplicateRecommendationProduct c) => c.cardHeight),
      <double>[780, 780, 780, 775, 775, 775],
    );

    final DuplicateRecommendationProduct blackForest = cards[0];
    expect(blackForest.name, 'Get-A-Way Black\nForest Ice Cream\nCake Slice');
    expect(blackForest.photoBox, Rect.fromLTWH(26, 99, 267, 175));
    expect(blackForest.price, '₹120');
    expect(blackForest.mrp, '₹155');
    expect(blackForest.discount, '22% OFF on MRP');
    expect(blackForest.optionsCount, 2);
    expect(blackForest.badge, 'No Added Sugar');

    final DuplicateRecommendationProduct lotte = cards[2];
    // Absent Figma fields stay absent — nothing invented.
    expect(lotte.mrp, isNull);
    expect(lotte.discount, isNull);
    expect(lotte.optionsCount, isNull);
    expect(lotte.badge, isNull);
    expect(lotte.quantity, '75 ml\nPack of 4');
    expect(lotte.photoBox, Rect.fromLTWH(69, 49, 179, 265));

    final DuplicateRecommendationProduct tiramisu = cards[3];
    expect(tiramisu.discount, 'Price Drop');
    expect(tiramisu.priceDrop, isTrue);
    expect(tiramisu.optionsCount, isNull);

    final DuplicateRecommendationProduct truffle = cards[5];
    expect(truffle.lowStock, '2 left');
    expect(truffle.badge, 'No Added Sugar');

    // Only card 5:7 carries the price-drop highlight; only 5:9 the
    // low-stock label.
    expect(
      cards.where((DuplicateRecommendationProduct c) => c.priceDrop),
      <DuplicateRecommendationProduct>[tiramisu],
    );
    expect(
      cards.where((DuplicateRecommendationProduct c) => c.lowStock != null),
      <DuplicateRecommendationProduct>[truffle],
    );

    // Every card reuses the shared (unchanged) Figma image crops.
    for (final DuplicateRecommendationProduct card in cards) {
      expect(card.image, startsWith('assets/shop/recommendations/'));
    }
  });

  test('duplicate repository does not resolve the original section id',
      () async {
    const LocalDuplicateProductRecommendationRepository repository =
        LocalDuplicateProductRecommendationRepository();

    // The first occurrence's id must NOT resolve through the duplicate
    // repository — the two implementations stay independent.
    expect(
      await repository.loadRecommendation(IceCreamRecommendationSection.sectionId),
      isNull,
    );
    expect(await repository.loadRecommendation('nope'), isNull);
  });

  // ── Rendering ─────────────────────────────────────────────────────────────

  testWidgets('duplicate section renders the full Page 2 content',
      (tester) async {
    await _pumpSection(tester, const DuplicateIceCreamRecommendationSection());

    expect(find.text('Indulgent ice-cream you must try'), findsOneWidget);
    expect(find.text('Because you bought ice cream tub'), findsOneWidget);
    expect(find.text('See all products'), findsOneWidget);

    expect(find.text('Get-A-Way Black\nForest Ice Cream\nCake Slice'),
        findsOneWidget);
    expect(find.text('Get-A-Way Death\nBy Chocolate Cake\nJar'), findsOneWidget);
    expect(find.text('Lotte Orange &\nStrawberry Ice\nCream Popsicle'),
        findsOneWidget);
    expect(find.text('Get-A-Way Tiramisu\nJar'), findsOneWidget);
    expect(find.text('Get-A-Way\nBlueberry\nCheesecake Jar'), findsOneWidget);
    expect(find.text('Get-A-Way Dark\nTruffle Ice Cream\nStick'), findsOneWidget);

    // ₹120 is both the price of card 5:4 and the MRP of card 5:9.
    expect(find.text('₹120'), findsNWidgets(2));
    expect(find.text('₹173'), findsOneWidget);
    expect(find.text('₹80'), findsOneWidget);
    expect(find.text('₹150'), findsOneWidget);
    expect(find.text('₹188'), findsOneWidget);
    expect(find.text('₹89'), findsOneWidget);
    expect(find.text('2 options'), findsNWidgets(4));
    expect(find.text('25 mins'), findsNWidgets(6));
    expect(find.text('2 left'), findsOneWidget);
    expect(find.text('22% OFF on MRP'), findsOneWidget);
    expect(find.text('24% OFF on MRP'), findsNWidgets(2));
    expect(find.text('Price Drop'), findsOneWidget);
    expect(find.text('25% OFF on MRP'), findsOneWidget);
    expect(find.text('No Added Sugar'), findsNWidgets(2));

    // Same rendered height as the first occurrence at the same width.
    final Size size =
        tester.getSize(find.byType(DuplicateIceCreamRecommendationSection));
    expect(size.width, closeTo(400, 0.5));
    expect(size.height, closeTo(1910 * 400 / 1080, 1.0));
  });

  testWidgets('duplicate section renders repository data, not widget data',
      (tester) async {
    await _pumpSection(
      tester,
      DuplicateIceCreamRecommendationSection(
        repository: _FixedRepository(<DuplicateProductRecommendation>[
          _sectionWith(
            DuplicateIceCreamRecommendationSection.sectionId,
            'From Repository',
            products: <DuplicateRecommendationProduct>[
              _productWith('x:1', 'One Line'),
              _productWith('x:2', 'Two\nLines'),
              _productWith('x:3', 'Three'),
            ],
          ),
        ]),
      ),
    );

    expect(find.text('From Repository'), findsOneWidget);
    expect(find.text('One Line'), findsOneWidget);
    expect(find.text('Two\nLines'), findsOneWidget);
    expect(find.text('Indulgent ice-cream you must try'), findsNothing);
  });

  testWidgets('swapping the repository re-renders the duplicate section',
      (tester) async {
    tester.view.physicalSize = Size(
      400 * tester.view.devicePixelRatio,
      2200 * tester.view.devicePixelRatio,
    );
    addTearDown(tester.view.reset);

    Widget host(DuplicateProductRecommendationRepository repository) {
      return MaterialApp(
        home: Scaffold(
          body: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(
              width: 400,
              child: DuplicateIceCreamRecommendationSection(
                repository: repository,
              ),
            ),
          ),
        ),
      );
    }

    await tester.pumpWidget(
      host(const LocalDuplicateProductRecommendationRepository()),
    );
    await tester.pumpAndSettle();
    expect(find.text('Indulgent ice-cream you must try'), findsOneWidget);

    await tester.pumpWidget(
      host(
        _FixedRepository(<DuplicateProductRecommendation>[
          _sectionWith(
            DuplicateIceCreamRecommendationSection.sectionId,
            'From API',
            products: <DuplicateRecommendationProduct>[_productWith('y:1', 'Jar')],
          ),
        ]),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('From API'), findsOneWidget);
    expect(find.text('Indulgent ice-cream you must try'), findsNothing);
  });

  testWidgets('unknown section id renders the not-available state',
      (tester) async {
    await _pumpSection(
      tester,
      DuplicateIceCreamRecommendationSection(
        repository: _FixedRepository(<DuplicateProductRecommendation>[
          _sectionWith('some-other-id', 'Other'),
        ]),
      ),
    );
    expect(find.text('Section not available'), findsOneWidget);
  });

  // ── Shop screen placement: absolute last section ──────────────────────────

  testWidgets('the duplicate ice-cream section is the absolute last section '
      'on the Shop screen', (tester) async {
    tester.view.physicalSize = Size(
      400 * tester.view.devicePixelRatio,
      900 * tester.view.devicePixelRatio,
    );
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MaterialApp(home: ShopScreen()));
    await tester.pump();

    final Finder scrollFinder = find
        .descendant(
          of: find.byType(ShopScreen),
          matching: find.byType(SingleChildScrollView),
        )
        .first;
    final SingleChildScrollView scroll =
        tester.widget<SingleChildScrollView>(scrollFinder);
    final List<Widget> shopChildren = (scroll.child! as Column).children;

    // Absolute last child.
    expect(shopChildren.last, isA<DuplicateIceCreamRecommendationSection>());

    // Full second-occurrence block in order: duplicate categories, then the
    // duplicate ice-cream section.
    // The anchor used to be IceCreamRecommendationSection, retired into a
    // `product_rail` (doc 12 G4, §8 step G). BeautyPersonalCare now closes the
    // first category run, so the duplicates follow it. The ordering this test
    // is about is unchanged.
    final int iceCreamIndex = shopChildren.indexWhere(
      (Widget w) => w is BeautyPersonalCareSection,
    );
    expect(iceCreamIndex, greaterThanOrEqualTo(0));
    expect(
      shopChildren.indexWhere((Widget w) => w is DuplicateGroceryKitchenSection),
      iceCreamIndex + 1,
    );
    expect(
      shopChildren.indexWhere((Widget w) => w is DuplicateSnacksDrinksSection),
      iceCreamIndex + 2,
    );
    expect(
      shopChildren.indexWhere(
        (Widget w) => w is DuplicateBeautyPersonalCareSection,
      ),
      iceCreamIndex + 3,
    );
    expect(
      shopChildren.indexWhere(
        (Widget w) => w is DuplicateIceCreamRecommendationSection,
      ),
      shopChildren.length - 1,
    );

    // The first occurrence stays in place before the duplicates — this task
    // added a second occurrence, it did not move the first one.
    expect(
      shopChildren.indexWhere(
        (Widget w) => w is DuplicateIceCreamRecommendationSection,
      ),
      greaterThan(iceCreamIndex),
    );
  });
}
