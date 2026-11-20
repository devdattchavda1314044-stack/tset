import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/featured_this_week/featured_this_week_section.dart';
import 'package:main_user_app/Shop/festive_season_essentials/festive_category_card.dart';
import 'package:main_user_app/Shop/festive_season_essentials/festive_season_essentials_section.dart';
import 'package:main_user_app/Shop/screen.dart';

void main() {
  /// Pumps [FestiveSeasonEssentialsSection] in an isolated [MaterialApp].
  Future<void> pumpSection(
    WidgetTester tester, {
    double width = 400,
    Widget? section,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  width: width,
                  child: section ?? const FestiveSeasonEssentialsSection(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Expected asset paths in Figma card order.
  const expectedArtworks = [
    'assets/shop/festive_season_essentials/product_get_ready_2x.png',
    'assets/shop/festive_season_essentials/product_home_cleaning_2x.png',
    'assets/shop/festive_season_essentials/product_cooking_essentials_2x.png',
    'assets/shop/festive_season_essentials/product_house_party_2x.png',
  ];

  /// Expected card labels with exact Figma line breaks.
  const expectedLabels = [
    'Get\nReady',
    'Home\nCleaning',
    'Cooking\nEssentials',
    'House\nParty',
  ];

  group('FestiveSeasonEssentialsSection — Task 3.7', () {
    // ── Campaign heading ──────────────────────────────────────────────────────

    testWidgets('renders the campaign tagline text', (tester) async {
      await pumpSection(tester);
      expect(find.text('YOUR GO-TO ESSENTIALS FOR THE'), findsOneWidget);
    });

    testWidgets('renders the Festive Season title', (tester) async {
      await pumpSection(tester);
      expect(find.text('Festive Season'), findsOneWidget);
    });

    testWidgets(
      'tagline has Montserrat Medium 9.4px style at reference width',
      (tester) async {
        await pumpSection(tester);
        final text = tester.widget<Text>(
          find.text('YOUR GO-TO ESSENTIALS FOR THE'),
        );
        final style = text.style!;
        expect(style.fontFamily, 'Montserrat');
        expect(style.fontWeight, FontWeight.w500);
        expect(style.fontSize, closeTo(9.4, 0.01));
        expect(style.color, const Color(0xFF3F659C));
      },
    );

    testWidgets(
      'title has DM Serif Display Regular 28.4px style at reference width',
      (tester) async {
        await pumpSection(tester);
        final text = tester.widget<Text>(find.text('Festive Season'));
        final style = text.style!;
        expect(style.fontFamily, 'DM Serif Display');
        expect(style.fontWeight, FontWeight.w400);
        expect(style.fontSize, closeTo(28.4, 0.01));
        expect(style.color, const Color(0xFF153687));
        expect(style.letterSpacing, closeTo(0.05, 0.001));
      },
    );

    // ── Ornaments ────────────────────────────────────────────────────────────

    testWidgets('renders exactly two ornament images with expected assets', (
      tester,
    ) async {
      await pumpSection(tester);
      final ornamentImages = tester
          .widgetList<Image>(find.byType(Image))
          .where(
            (img) =>
                (img.image as AssetImage).assetName.endsWith('ornament_2x.png'),
          )
          .toList();
      expect(ornamentImages.length, 2);
      final assetNames = ornamentImages
          .map((img) => (img.image as AssetImage).assetName)
          .toSet();
      expect(assetNames, {
        'assets/shop/festive_season_essentials/left_ornament_2x.png',
        'assets/shop/festive_season_essentials/right_ornament_2x.png',
      });
    });

    // ── Category cards ────────────────────────────────────────────────────────

    testWidgets('renders exactly four category cards', (tester) async {
      await pumpSection(tester);
      expect(find.byType(FestiveCategoryCard), findsNWidgets(4));
    });

    testWidgets('renders all four labels with exact line breaks', (
      tester,
    ) async {
      await pumpSection(tester);
      for (final label in expectedLabels) {
        expect(find.text(label), findsOneWidget);
      }
    });

    testWidgets('cards appear in the exact Figma order', (tester) async {
      await pumpSection(tester);
      final texts = tester
          .widgetList<Text>(find.byType(Text))
          .where((t) => expectedLabels.contains(t.data))
          .toList();
      expect(texts.map((t) => t.data), expectedLabels);
    });

    testWidgets('card labels have Montserrat SemiBold 12px white style', (
      tester,
    ) async {
      await pumpSection(tester);
      final labels = tester
          .widgetList<Text>(find.byType(Text))
          .where((t) => expectedLabels.contains(t.data))
          .toList();
      expect(labels.length, 4);
      for (final text in labels) {
        final style = text.style!;
        expect(style.fontFamily, 'Montserrat');
        expect(style.fontWeight, FontWeight.w600);
        expect(style.fontSize, closeTo(12.0, 0.01));
        expect(style.height, closeTo(15.7 / 12, 0.001));
        expect(style.color, const Color(0xFFFFFFFF));
      }
    });

    testWidgets('card artwork images load from the expected asset paths', (
      tester,
    ) async {
      await pumpSection(tester);
      final artworkImages = tester
          .widgetList<Image>(find.byType(Image))
          .where(
            (img) => (img.image as AssetImage).assetName.contains('product_'),
          )
          .toList();
      expect(artworkImages.length, 4);
      expect(
        artworkImages.map((img) => (img.image as AssetImage).assetName),
        expectedArtworks,
      );
    });

    testWidgets('card artwork images use BoxFit.fill', (tester) async {
      await pumpSection(tester);
      final artworkImages = tester
          .widgetList<Image>(find.byType(Image))
          .where(
            (img) => (img.image as AssetImage).assetName.contains('product_'),
          );
      for (final img in artworkImages) {
        expect(img.fit, BoxFit.fill);
      }
    });

    testWidgets(
      'cards use the blue vertical gradient (top #375591 → #2A4679)',
      (tester) async {
        await pumpSection(tester);
        final cards = tester.widgetList<FestiveCategoryCard>(
          find.byType(FestiveCategoryCard),
        );
        for (final card in cards) {
          // The card's own build output is a Container carrying the gradient.
          final containers = tester.widgetList<Container>(
            find.descendant(
              of: find.byWidget(card),
              matching: find.byType(Container),
            ),
          );
          final gradients = containers
              .map((c) => c.decoration)
              .whereType<BoxDecoration>()
              .where((d) => d.gradient != null)
              .toList();
          expect(gradients.length, 1);
          final gradient = gradients.first.gradient! as LinearGradient;
          expect(gradient.begin, Alignment.topCenter);
          expect(gradient.end, Alignment.bottomCenter);
          expect(gradient.colors, const [
            Color(0xFF375591),
            Color(0xFF4164A5),
            Color(0xFF2A4679),
          ]);
          expect(gradient.stops, [0.0, 0.45, 1.0]);
        }
      },
    );

    testWidgets('section background uses the cream vertical gradient', (
      tester,
    ) async {
      await pumpSection(tester);
      final container = tester.widget<Container>(
        find
            .ancestor(
              of: find.text('Festive Season'),
              matching: find.byType(Container),
            )
            .first,
      );
      final decoration = container.decoration! as BoxDecoration;
      final gradient = decoration.gradient! as LinearGradient;
      expect(gradient.begin, Alignment.topCenter);
      expect(gradient.end, Alignment.bottomCenter);
      expect(gradient.colors, const [
        Color(0xFFFFFFFF),
        Color(0xFFFEF4DB),
        Color(0xFFFEF4DB),
      ]);
      expect(gradient.stops, [0.0, 0.25, 1.0]);
    });

    // ── Overall dimensions ────────────────────────────────────────────────────

    testWidgets('section has correct height 206 at reference width 400', (
      tester,
    ) async {
      await pumpSection(tester, width: 400);
      await tester.pump();

      final size = tester.getSize(find.byType(FestiveSeasonEssentialsSection));
      expect(size.width, closeTo(400.0, 0.5));
      expect(size.height, closeTo(206.0, 0.5));
    });

    testWidgets('card size is 84.444 × 122.963 at reference width', (
      tester,
    ) async {
      await pumpSection(tester, width: 400);
      await tester.pump();

      final size = tester.getSize(find.byType(FestiveCategoryCard).first);
      expect(size.width, closeTo(84.444, 0.1));
      expect(size.height, closeTo(122.963, 0.1));
    });

    // ── Responsive scaling ────────────────────────────────────────────────────

    for (final viewport in [
      (name: 'Normal portrait (400×850)', w: 400.0, h: 850.0),
      (name: 'Small portrait (360×780)', w: 360.0, h: 780.0),
      (name: 'Large portrait (440×950)', w: 440.0, h: 950.0),
      (name: 'Landscape phone (850×400)', w: 850.0, h: 400.0),
      (name: 'Foldable narrow (320×800)', w: 320.0, h: 800.0),
      (name: 'Foldable wide (680×800)', w: 680.0, h: 800.0),
    ]) {
      testWidgets('responsive: ${viewport.name}', (tester) async {
        tester.view.physicalSize = Size(
          viewport.w * tester.view.devicePixelRatio,
          viewport.h * tester.view.devicePixelRatio,
        );
        addTearDown(tester.view.reset);

        await pumpSection(tester, width: viewport.w);
        await tester.pump();

        // Section must still render (no overflow exception, no blank).
        expect(find.byType(FestiveSeasonEssentialsSection), findsOneWidget);
        expect(find.text('Festive Season'), findsOneWidget);
        expect(find.byType(FestiveCategoryCard), findsNWidgets(4));
        expect(
          find.byType(Image),
          findsNWidgets(6),
        ); // 2 ornaments + 4 artworks
      });

      testWidgets(
        'responsive scaling: ${viewport.name} height tracks reference',
        (tester) async {
          tester.view.physicalSize = Size(
            viewport.w * tester.view.devicePixelRatio,
            viewport.h * tester.view.devicePixelRatio,
          );
          addTearDown(tester.view.reset);

          await pumpSection(tester, width: viewport.w);
          await tester.pump();

          final size = tester.getSize(
            find.byType(FestiveSeasonEssentialsSection),
          );
          expect(size.width, closeTo(viewport.w, 0.5));
          expect(size.height, closeTo(206.0 * viewport.w / 400.0, 0.5));
        },
      );
    }

    // ── Shop screen placement ─────────────────────────────────────────────────

    testWidgets('section renders immediately after FeaturedThisWeekSection '
        'on the Shop screen', (tester) async {
      tester.view.physicalSize = Size(
        400 * tester.view.devicePixelRatio,
        900 * tester.view.devicePixelRatio,
      );
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const MaterialApp(home: ShopScreen()));
      await tester.pump();

      // The Shop screen's own scroll view is the outermost one; its child is
      // the column holding every completed Shop section in order.
      final scrollFinder = find
          .descendant(
            of: find.byType(ShopScreen),
            matching: find.byType(SingleChildScrollView),
          )
          .first;
      final scroll = tester.widget<SingleChildScrollView>(scrollFinder);
      final shopChildren = (scroll.child! as Column).children;
      final featuredIndex = shopChildren.indexWhere(
        (w) => w is FeaturedThisWeekSection,
      );
      final festiveIndex = shopChildren.indexWhere(
        (w) => w is FestiveSeasonEssentialsSection,
      );
      expect(featuredIndex, greaterThanOrEqualTo(0));
      expect(festiveIndex, featuredIndex + 1);
    });
  });
}
