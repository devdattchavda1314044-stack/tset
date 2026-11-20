import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/featured_this_week/featured_this_week_section.dart';

void main() {
  /// Pumps [FeaturedThisWeekSection] in an isolated [MaterialApp] with [TestFlutterBinding].
  Future<void> pumpSection(
    WidgetTester tester, {
    double width = 400,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  width: width,
                  child: const FeaturedThisWeekSection(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  group('FeaturedThisWeekSection — Task 3.6', () {
    // ── Heading ───────────────────────────────────────────────────────────────

    testWidgets('renders the section heading text', (tester) async {
      await pumpSection(tester);
      expect(find.text('Featured this week'), findsOneWidget);
    });

    testWidgets('heading has Inter Bold 15px style at reference width',
        (tester) async {
      await pumpSection(tester);
      final text = tester.widget<Text>(find.text('Featured this week'));
      final style = text.style!;
      expect(style.fontFamily, 'Inter');
      expect(style.fontWeight, FontWeight.w700);
      expect(style.fontSize, closeTo(15.0, 0.01));
      expect(style.color, const Color(0xFF36363D));
    });

    // ── Carousel ──────────────────────────────────────────────────────────────

    testWidgets('contains a horizontal SingleChildScrollView (carousel)',
        (tester) async {
      await pumpSection(tester);
      final scrollViews = tester.widgetList<SingleChildScrollView>(
        find.byType(SingleChildScrollView),
      );
      final hasHorizontal = scrollViews.any(
        (sv) => sv.scrollDirection == Axis.horizontal,
      );
      expect(hasHorizontal, isTrue);
    });

    // ── Four brand cards ─────────────────────────────────────────────────────

    testWidgets('renders exactly four Image.asset card widgets',
        (tester) async {
      await pumpSection(tester);
      expect(find.byType(Image), findsNWidgets(4));
    });

    testWidgets('card images load from the expected asset paths',
        (tester) async {
      await pumpSection(tester);
      final images =
          tester.widgetList<Image>(find.byType(Image)).toList();
      final assetImages =
          images.map((img) => img.image).whereType<AssetImage>().toList();
      expect(
        assetImages.map((a) => a.assetName),
        containsAll([
          'assets/shop/featured_this_week/lifelong_brand_in_focus.png',
          'assets/shop/featured_this_week/google_play_ecard.png',
          'assets/shop/featured_this_week/portronics_brand_in_focus.png',
          'assets/shop/featured_this_week/featured_promotion.png',
        ]),
      );
    });

    testWidgets('card images use BoxFit.fill', (tester) async {
      await pumpSection(tester);
      final images = tester.widgetList<Image>(find.byType(Image));
      for (final img in images) {
        expect(img.fit, BoxFit.fill);
      }
    });

    // ── Overall dimensions ────────────────────────────────────────────────────

    testWidgets('section has correct height at reference width 400',
        (tester) async {
      await pumpSection(tester, width: 400);
      await tester.pump();

      final size = tester.getSize(find.byType(FeaturedThisWeekSection));
      expect(size.width, closeTo(400.0, 0.5));
      expect(size.height, closeTo(210.0, 0.5));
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
        tester.view.physicalSize =
            Size(viewport.w * tester.view.devicePixelRatio,
                viewport.h * tester.view.devicePixelRatio);
        addTearDown(tester.view.reset);

        await pumpSection(tester, width: viewport.w);
        await tester.pump();

        // Section must still render (no overflow exception, no blank)
        expect(find.byType(FeaturedThisWeekSection), findsOneWidget);
        expect(find.text('Featured this week'), findsOneWidget);
        expect(find.byType(Image), findsNWidgets(4));
      });
    }
  });
}

