import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/category_section_duplicates/duplicate_beauty_personal_care_section.dart';
import 'package:main_user_app/Shop/category_section_duplicates/data/local_duplicate_category_section_repository.dart';
import 'package:main_user_app/Shop/category_section_duplicates/duplicate_grocery_kitchen_section.dart';
import 'package:main_user_app/Shop/category_section_duplicates/duplicate_snacks_drinks_section.dart';
import 'package:main_user_app/Shop/category_sections/beauty_personal_care_section.dart';
import 'package:main_user_app/Shop/category_sections/data/category_section.dart';
import 'package:main_user_app/Shop/category_sections/data/category_section_repository.dart';
import 'package:main_user_app/Shop/category_sections/data/local_category_section_repository.dart';
import 'package:main_user_app/Shop/category_sections/data/shop_category.dart';
import 'package:main_user_app/Shop/category_sections/grocery_kitchen_section.dart';
import 'package:main_user_app/Shop/category_sections/snacks_drinks_section.dart';
import 'package:main_user_app/Shop/recommendation_duplicates/duplicate_ice_cream_recommendation_section.dart';
import 'package:main_user_app/Shop/screen.dart';

/// Tests for the duplicated Shop category sections (Grocery & Kitchen,
/// Snacks & Drinks, Beauty & Personal Care) rendered after the "Ice-cream
/// product recommendations" section.
///
/// Covers:
/// - the duplicate repository serving the identical original content under
///   distinct section ids,
/// - each duplicate widget rendering exactly the original strings and
///   original section height (833 / 833 / 398 at the 1080px reference),
/// - data-driven behavior (injectable repository, swap, unknown id),
/// - Shop screen placement directly after the ice-cream section.

/// Fake repository returning fixed sections — drives the injectability and
/// the unknown-id state of the duplicate widgets.
class _FixedRepository implements CategorySectionRepository {
  const _FixedRepository(this.sections);

  final List<CategorySection> sections;

  @override
  Future<List<CategorySection>> loadSections() async => sections;

  @override
  Future<CategorySection?> loadSection(String sectionId) async {
    for (final CategorySection section in sections) {
      if (section.id == sectionId) {
        return section;
      }
    }
    return null;
  }
}

CategorySection _sectionWith(
  String id,
  String title,
  int categoryCount,
) {
  return CategorySection(
    id: id,
    title: title,
    categories: <ShopCategory>[
      for (int i = 0; i < categoryCount; i++)
        ShopCategory(
          id: 'dup-fake-$i',
          name: 'Category $i',
          image: 'assets/shop/category_sections/category_hair.png',
        ),
    ],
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
        body: Align(alignment: Alignment.topLeft, child: SizedBox(width: 400, child: section)),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();

    // Widget tests do not load pubspec fonts automatically; the card label
    // line counting depends on real Poppins metrics.
    final FontLoader poppins = FontLoader('Poppins')
      ..addFont(rootBundle.load('assets/fonts/Poppins-Regular.ttf'))
      ..addFont(rootBundle.load('assets/fonts/Poppins-Medium.ttf'))
      ..addFont(rootBundle.load('assets/fonts/Poppins-SemiBold.ttf'))
      ..addFont(rootBundle.load('assets/fonts/Poppins-Bold.ttf'));
    await poppins.load();
  });

  // ── Duplicate repository content ──────────────────────────────────────────

  test('duplicate repository serves the originals under distinct ids', () async {
    final List<CategorySection> originals =
        await const LocalCategorySectionRepository().loadSections();
    final List<CategorySection> duplicates =
        await const LocalDuplicateCategorySectionRepository().loadSections();

    expect(duplicates, hasLength(originals.length));
    for (int i = 0; i < originals.length; i++) {
      expect(duplicates[i].id, isNot(originals[i].id));
      expect(duplicates[i].title, originals[i].title);
      expect(duplicates[i].categories, originals[i].categories);
      expect(duplicates[i].bottomPadding, originals[i].bottomPadding);
    }
    expect(duplicates[0].id, 'grocery-kitchen-duplicate');
    expect(duplicates[1].id, 'snacks-drinks-duplicate');
    expect(duplicates[2].id, 'beauty-personal-care-duplicate');
  });

  test('duplicate repository resolves each duplicate id', () async {
    const LocalDuplicateCategorySectionRepository repository =
        LocalDuplicateCategorySectionRepository();

    final CategorySection? grocery = await repository
        .loadSection(DuplicateGroceryKitchenSection.sectionId);
    expect(grocery?.title, 'Grocery & Kitchen');
    expect(grocery?.categories, hasLength(8));

    final CategorySection? snacks = await repository
        .loadSection(DuplicateSnacksDrinksSection.sectionId);
    expect(snacks?.title, 'Snacks & Drinks');
    expect(snacks?.categories, hasLength(8));

    final CategorySection? beauty = await repository
        .loadSection(DuplicateBeautyPersonalCareSection.sectionId);
    expect(beauty?.title, 'Beauty & Personal Care');
    expect(beauty?.categories, hasLength(4));

    // The originals' ids must NOT resolve through the duplicate repository.
    expect(await repository.loadSection('grocery-kitchen'), isNull);
    expect(await repository.loadSection('beauty-personal-care'), isNull);
    // And unknown ids resolve to null either way.
    expect(await repository.loadSection('nope'), isNull);
  });

  test('duplicate ids differ from the original widget ids', () {
    expect(DuplicateGroceryKitchenSection.sectionId,
        isNot(GroceryKitchenSection.sectionId));
    expect(DuplicateSnacksDrinksSection.sectionId,
        isNot(SnacksDrinksSection.sectionId));
    expect(DuplicateBeautyPersonalCareSection.sectionId,
        isNot(BeautyPersonalCareSection.sectionId));
  });

  // ── Rendering: identical strings, identical heights ───────────────────────

  testWidgets('duplicate Grocery & Kitchen renders the original content',
      (tester) async {
    await _pumpSection(tester, const DuplicateGroceryKitchenSection());

    expect(find.text('Grocery & Kitchen'), findsOneWidget);
    expect(find.text('Vegetables &\nFruits'), findsOneWidget);
    expect(find.text('Atta, Rice & Dal'), findsOneWidget);
    expect(find.text('Oil, Ghee &\nMasala'), findsOneWidget);
    expect(find.text('Dairy, Bread &\nEggs'), findsOneWidget);
    expect(find.text('Bakery &\nBiscuits'), findsOneWidget);
    expect(find.text('Dry Fruits &\nCereals'), findsOneWidget);
    expect(find.text('Chicken, Meat\n& Fish'), findsOneWidget);
    expect(find.text('Kitchenware &\nAppliances'), findsOneWidget);

    // Same rendered height as the original section at the same width.
    final Size size = tester.getSize(find.byType(DuplicateGroceryKitchenSection));
    expect(size.width, closeTo(400, 0.5));
    expect(size.height, closeTo(833 * 400 / 1080, 1.0));
  });

  testWidgets('duplicate Snacks & Drinks renders the original content',
      (tester) async {
    await _pumpSection(tester, const DuplicateSnacksDrinksSection());

    expect(find.text('Snacks & Drinks'), findsOneWidget);
    expect(find.text('Chips &\nNamkeen'), findsOneWidget);
    expect(find.text('Sweets &\nChocolates'), findsOneWidget);
    expect(find.text('Drinks & Juices'), findsOneWidget);
    expect(find.text('Tea, Coffee &\nMilk Drinks'), findsOneWidget);
    expect(find.text('Instant Food'), findsOneWidget);
    expect(find.text('Sauces &\nSpreads'), findsOneWidget);
    expect(find.text('Paan Corner'), findsOneWidget);
    expect(find.text('Ice Creams &\nMore'), findsOneWidget);

    final Size size = tester.getSize(find.byType(DuplicateSnacksDrinksSection));
    expect(size.height, closeTo(833 * 400 / 1080, 1.0));
  });

  testWidgets('duplicate Beauty & Personal Care renders the original content',
      (tester) async {
    await _pumpSection(tester, const DuplicateBeautyPersonalCareSection());

    expect(find.text('Beauty & Personal Care'), findsOneWidget);
    expect(find.text('Bath & Body'), findsOneWidget);
    expect(find.text('Hair'), findsOneWidget);
    expect(find.text('Skin & Face'), findsOneWidget);
    // Verbatim Figma label of card 2:76 — must not be "fixed up".
    expect(find.text('Beauty &'), findsOneWidget);

    final Size size =
        tester.getSize(find.byType(DuplicateBeautyPersonalCareSection));
    expect(size.height, closeTo(398 * 400 / 1080, 1.0));
  });

  testWidgets('duplicates reuse the same image assets as the originals',
      (tester) async {
    await _pumpSection(tester, const DuplicateGroceryKitchenSection());

    final Set<String> assetNames = tester
        .widgetList<Image>(find.byType(Image))
        .whereType<Image>()
        .map((Image image) =>
            image.image is AssetImage ? (image.image as AssetImage).assetName : '')
        .toSet();

    expect(
      assetNames,
      containsAll(<String>[
        'assets/shop/category_sections/category_vegetables_fruits.png',
        'assets/shop/category_sections/category_kitchenware_appliances.png',
      ]),
    );
    // 8 category crops, no duplicates.
    expect(assetNames.where((String name) => name.isNotEmpty), hasLength(8));
  });

  // ── Data-driven behavior ──────────────────────────────────────────────────

  testWidgets('duplicate section renders repository data, not widget data',
      (tester) async {
    final CategorySection custom = CategorySection(
      id: DuplicateGroceryKitchenSection.sectionId,
      title: 'From Repository',
      categories: const <ShopCategory>[
        ShopCategory(id: 'x:1', name: 'One Line', image: 'assets/shop/category_sections/category_hair.png'),
        ShopCategory(id: 'x:2', name: 'Two\nLines', image: 'assets/shop/category_sections/category_bath_body.png'),
      ],
    );
    await _pumpSection(
      tester,
      DuplicateGroceryKitchenSection(
        repository: _FixedRepository(<CategorySection>[custom]),
      ),
    );

    expect(find.text('From Repository'), findsOneWidget);
    expect(find.text('One Line'), findsOneWidget);
    expect(find.text('Two\nLines'), findsOneWidget);
    expect(find.text('Grocery & Kitchen'), findsNothing);
  });

  testWidgets('swapping the repository re-renders a duplicate section',
      (tester) async {
    tester.view.physicalSize = Size(
      400 * tester.view.devicePixelRatio,
      2200 * tester.view.devicePixelRatio,
    );
    addTearDown(tester.view.reset);

    Widget host(CategorySectionRepository repository) {
      return MaterialApp(
        home: Scaffold(
          body: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(
              width: 400,
              child: DuplicateSnacksDrinksSection(repository: repository),
            ),
          ),
        ),
      );
    }

    await tester.pumpWidget(host(const LocalDuplicateCategorySectionRepository()));
    await tester.pumpAndSettle();
    expect(find.text('Snacks & Drinks'), findsOneWidget);

    await tester.pumpWidget(
      host(
        _FixedRepository(<CategorySection>[
          _sectionWith(
            DuplicateSnacksDrinksSection.sectionId,
            'From API',
            2,
          ),
        ]),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('From API'), findsOneWidget);
    expect(find.text('Snacks & Drinks'), findsNothing);
  });

  testWidgets('unknown section id renders the not-available state',
      (tester) async {
    await _pumpSection(
      tester,
      DuplicateGroceryKitchenSection(
        repository: _FixedRepository(<CategorySection>[
          _sectionWith('some-other-id', 'Other', 2),
        ]),
      ),
    );
    expect(find.text('Section not available'), findsOneWidget);
  });

  // ── Shop screen placement ─────────────────────────────────────────────────

  testWidgets('the three duplicates render after the ice-cream section on '
      'the Shop screen', (tester) async {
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
      shopChildren.indexWhere((Widget w) => w is DuplicateBeautyPersonalCareSection),
      iceCreamIndex + 3,
    );
    // The duplicated ice-cream section (separate implementation of the same
    // Page 2 UI) now follows the duplicated category sections, so the
    // duplicate Beauty & Personal Care section is no longer the last child.
    expect(shopChildren.last, isA<DuplicateIceCreamRecommendationSection>());

    // The originals stay in place before the ice-cream section.
    expect(
      shopChildren.indexWhere((Widget w) => w is GroceryKitchenSection),
      lessThan(iceCreamIndex),
    );
    expect(
      shopChildren.indexWhere((Widget w) => w is SnacksDrinksSection),
      lessThan(iceCreamIndex),
    );
    // BeautyPersonalCare *is* the anchor now, so it closes the first run
    // rather than preceding it.
    expect(
      shopChildren.indexWhere((Widget w) => w is BeautyPersonalCareSection),
      iceCreamIndex,
    );
  });
}
