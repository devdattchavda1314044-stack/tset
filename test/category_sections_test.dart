import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/category_sections/beauty_personal_care_section.dart';
import 'package:main_user_app/Shop/category_sections/data/category_section.dart';
import 'package:main_user_app/Shop/category_sections/data/category_section_repository.dart';
import 'package:main_user_app/Shop/category_sections/data/local_category_section_repository.dart';
import 'package:main_user_app/Shop/category_sections/data/shop_category.dart';
import 'package:main_user_app/Shop/category_sections/grocery_kitchen_section.dart';
import 'package:main_user_app/Shop/category_sections/snacks_drinks_section.dart';
import 'package:main_user_app/Shop/category_sections/widgets/category_card.dart';
import 'package:main_user_app/Shop/featured_this_week/featured_this_week_section.dart';
import 'package:main_user_app/Shop/festive_season_essentials/festive_season_essentials_section.dart';
import 'package:main_user_app/Shop/screen.dart';

/// Tests for the three dynamic Shop "category sections" (Grocery & Kitchen,
/// Snacks & Drinks, Beauty & Personal Care — Figma file `bottom_data`,
/// page `Page 1`, root frame `2:2`).
///
/// Covers:
/// - local repository content (headings, counts, verbatim labels),
/// - Figma geometry tracking (section height, card size, order),
/// - data-driven rendering (any count, any order, visibility, image source),
/// - injectable repository (swapping local → other source without UI
///   changes, loading / empty / error states with retry),
/// - Shop screen placement after the Festive Season section.

const String _assetImage = 'assets/shop/category_sections/category_hair.png';

/// Unwraps the decode-size wrapper added by `cacheWidth` so assertions can
/// check the actual image source without depending on decode optimization.
ImageProvider _sourceProvider(ImageProvider provider) =>
    provider is ResizeImage ? provider.imageProvider : provider;

/// Fake repository returning a fixed set of sections.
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

/// Repository that fails the first [loadSection] call, then succeeds —
/// drives the error state and the retry path.
class _FlakyRepository implements CategorySectionRepository {
  int calls = 0;

  @override
  Future<List<CategorySection>> loadSections() async => const <CategorySection>[];

  @override
  Future<CategorySection?> loadSection(String sectionId) async {
    calls++;
    if (calls == 1) {
      throw const CategorySectionLoadException('offline');
    }
    return LocalCategorySectionRepository.kShopCategorySections.first;
  }
}

CategorySection _sectionWith(
  int count, {
  String id = 'grocery-kitchen',
  String title = 'Grocery & Kitchen',
  double bottomPadding = 58.0,
}) {
  return CategorySection(
    id: id,
    title: title,
    bottomPadding: bottomPadding,
    categories: <ShopCategory>[
      for (int i = 0; i < count; i++)
        ShopCategory(id: 'category-$i', name: 'Category $i', image: _assetImage),
    ],
  );
}

Future<void> _pumpSection(
  WidgetTester tester,
  Widget section, {
  double width = 400.0,
}) async {
  tester.view.physicalSize = Size(
    width * tester.view.devicePixelRatio,
    900 * tester.view.devicePixelRatio,
  );
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: Center(child: SizedBox(width: width, child: section)),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();

    // Widget tests do not load pubspec fonts automatically; the category
    // card line measurement depends on real Poppins metrics.
    final FontLoader poppins = FontLoader('Poppins')
      ..addFont(rootBundle.load('assets/fonts/Poppins-Regular.ttf'))
      ..addFont(rootBundle.load('assets/fonts/Poppins-Medium.ttf'))
      ..addFont(rootBundle.load('assets/fonts/Poppins-SemiBold.ttf'))
      ..addFont(rootBundle.load('assets/fonts/Poppins-Bold.ttf'));
    await poppins.load();
  });

  // ── Local repository content ───────────────────────────────────────────────

  testWidgets('Grocery & Kitchen renders its Figma heading and 8 categories', (
    tester,
  ) async {
    await _pumpSection(tester, const GroceryKitchenSection());

    expect(find.text('Grocery & Kitchen'), findsOneWidget);
    expect(find.byType(CategoryCard), findsNWidgets(8));
    expect(find.text('Vegetables &\nFruits'), findsOneWidget);
    expect(find.text('Kitchenware &\nAppliances'), findsOneWidget);
  });

  testWidgets('Snacks & Drinks renders its Figma heading and 8 categories', (
    tester,
  ) async {
    await _pumpSection(tester, const SnacksDrinksSection());

    expect(find.text('Snacks & Drinks'), findsOneWidget);
    expect(find.byType(CategoryCard), findsNWidgets(8));
    expect(find.text('Chips &\nNamkeen'), findsOneWidget);
  });

  testWidgets('Beauty & Personal Care renders 4 categories with the '
      'verbatim "Beauty &" label', (tester) async {
    await _pumpSection(tester, const BeautyPersonalCareSection());

    expect(find.text('Beauty & Personal Care'), findsOneWidget);
    expect(find.byType(CategoryCard), findsNWidgets(4));
    // Preserved exactly as authored in Figma (2:76) — not extended or fixed.
    expect(find.text('Beauty &'), findsOneWidget);
    expect(find.text('Beauty & Health'), findsNothing);
  });

  // ── Figma geometry tracking ────────────────────────────────────────────────

  testWidgets('section height tracks the Figma reference height', (tester) async {
    await _pumpSection(tester, const GroceryKitchenSection());
    final Size size = tester.getSize(find.byType(GroceryKitchenSection));
    expect(size.width, closeTo(400, 0.5));
    expect(size.height, closeTo(833 * 400 / 1080, 0.5));
  });

  testWidgets('Beauty section height tracks its cropped Figma reference', (
    tester,
  ) async {
    await _pumpSection(tester, const BeautyPersonalCareSection());
    final Size size = tester.getSize(find.byType(BeautyPersonalCareSection));
    expect(size.height, closeTo(398 * 400 / 1080, 0.5));
  });

  testWidgets('cards keep the Figma card width at any width', (tester) async {
    await _pumpSection(tester, const GroceryKitchenSection());
    final Size card = tester.getSize(find.byType(CategoryCard).first);
    expect(card.width, closeTo(238 * 400 / 1080, 0.5));
  });

  testWidgets('cards are laid out left-to-right in repository order', (
    tester,
  ) async {
    await _pumpSection(
      tester,
      GroceryKitchenSection(
        repository: _FixedRepository(<CategorySection>[_sectionWith(4)]),
      ),
    );

    final List<Rect> cardRects = <Rect>[
      for (int i = 0; i < 4; i++) tester.getRect(find.byType(CategoryCard).at(i)),
    ];
    for (int i = 1; i < cardRects.length; i++) {
      expect(cardRects[i].left, greaterThan(cardRects[i - 1].left));
    }
  });

  // ── Data-driven rendering (repository is the only content source) ─────────

  testWidgets('renders any category count from the repository (5 → 2 rows)', (
    tester,
  ) async {
    await _pumpSection(
      tester,
      GroceryKitchenSection(
        repository: _FixedRepository(<CategorySection>[_sectionWith(5)]),
      ),
    );

    expect(find.byType(CategoryCard), findsNWidgets(5));
    expect(find.text('Category 0'), findsOneWidget);
    expect(find.text('Category 4'), findsOneWidget);
  });

  testWidgets('hidden categories are not rendered', (tester) async {
    final CategorySection section = CategorySection(
      id: 'grocery-kitchen',
      title: 'Grocery & Kitchen',
      categories: <ShopCategory>[
        ShopCategory(id: 'a', name: 'Visible', image: _assetImage),
        ShopCategory(id: 'b', name: 'Hidden', image: _assetImage, visible: false),
      ],
    );
    await _pumpSection(
      tester,
      GroceryKitchenSection(repository: _FixedRepository(<CategorySection>[section])),
    );

    expect(find.text('Visible'), findsOneWidget);
    expect(find.text('Hidden'), findsNothing);
  });

  testWidgets('titles and labels come from the repository, not the widget', (
    tester,
  ) async {
    await _pumpSection(
      tester,
      GroceryKitchenSection(
        repository: _FixedRepository(
          <CategorySection>[_sectionWith(3, title: 'From Repository')],
        ),
      ),
    );

    expect(find.text('From Repository'), findsOneWidget);
    expect(find.text('Grocery & Kitchen'), findsNothing);
    expect(find.text('Category 2'), findsOneWidget);
  });

  // ── Injectable repository & async states ──────────────────────────────────

  testWidgets('swapping the repository re-renders content without changing '
      'the widget tree', (tester) async {
    Widget host(CategorySectionRepository repository) {
      return MaterialApp(
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 400,
              child: GroceryKitchenSection(repository: repository),
            ),
          ),
        ),
      );
    }

    await tester.pumpWidget(host(const LocalCategorySectionRepository()));
    await tester.pumpAndSettle();
    expect(find.text('Grocery & Kitchen'), findsOneWidget);
    expect(find.byType(CategoryCard), findsNWidgets(8));

    await tester.pumpWidget(
      host(
        _FixedRepository(
          <CategorySection>[_sectionWith(3, title: 'From API')],
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('From API'), findsOneWidget);
    expect(find.byType(CategoryCard), findsNWidgets(3));
  });

  testWidgets('empty section renders the empty state', (tester) async {
    await _pumpSection(
      tester,
      GroceryKitchenSection(
        repository: _FixedRepository(<CategorySection>[_sectionWith(0)]),
      ),
    );

    expect(find.text('No categories available'), findsOneWidget);
  });

  testWidgets('unknown section id renders the not-available state', (tester) async {
    await _pumpSection(
      tester,
      GroceryKitchenSection(
        repository: _FixedRepository(
          <CategorySection>[_sectionWith(2, id: 'some-other-section')],
        ),
      ),
    );
    expect(find.text('Section not available'), findsOneWidget);
  });

  testWidgets('error state offers retry and recovers on tap', (tester) async {
    final _FlakyRepository flaky = _FlakyRepository();
    await _pumpSection(tester, GroceryKitchenSection(repository: flaky));

    expect(find.text("Couldn't load categories"), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
    expect(flaky.calls, 1);

    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();

    expect(find.byType(CategoryCard), findsNWidgets(8));
    expect(find.text("Couldn't load categories"), findsNothing);
  });

  // ── Image source compatibility ────────────────────────────────────────────

  testWidgets('card image switches between asset and network rendering', (
    tester,
  ) async {
    final CategorySection section = CategorySection(
      id: 'grocery-kitchen',
      title: 'Grocery & Kitchen',
      categories: <ShopCategory>[
        ShopCategory(id: 'a', name: 'Asset card', image: _assetImage),
        ShopCategory(
          id: 'b',
          name: 'Network card',
          image: 'https://cdn.example.com/category.png',
        ),
      ],
    );
    await _pumpSection(
      tester,
      GroceryKitchenSection(repository: _FixedRepository(<CategorySection>[section])),
    );

    final List<Image> images = tester.widgetList<Image>(find.byType(Image)).toList();
    expect(images, hasLength(2));
    // cacheWidth wraps providers in ResizeImage; unwrap to assert the source.
    expect(_sourceProvider(images[0].image), isA<AssetImage>());
    expect(_sourceProvider(images[1].image), isA<NetworkImage>());
  });

  // ── Shop screen placement ─────────────────────────────────────────────────

  testWidgets('the three sections render after Festive Season on the Shop '
      'screen, in Figma order', (tester) async {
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
    final SingleChildScrollView scroll = tester.widget<SingleChildScrollView>(scrollFinder);
    final List<Widget> shopChildren = (scroll.child! as Column).children;

    final int festiveIndex = shopChildren.indexWhere(
      (Widget w) => w is FestiveSeasonEssentialsSection,
    );
    expect(festiveIndex, greaterThanOrEqualTo(0));
    expect(shopChildren.indexWhere((Widget w) => w is GroceryKitchenSection), festiveIndex + 1);
    expect(shopChildren.indexWhere((Widget w) => w is SnacksDrinksSection), festiveIndex + 2);
    expect(shopChildren.indexWhere((Widget w) => w is BeautyPersonalCareSection), festiveIndex + 3);
    expect(
      shopChildren.indexWhere((Widget w) => w is FeaturedThisWeekSection),
      lessThan(festiveIndex),
    );
  });
}
