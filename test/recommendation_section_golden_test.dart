import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/recommendations/ice_cream_recommendation_section.dart';

/// Golden render test for the "Ice-cream product recommendations" section.
///
/// Loads the real Poppins fonts (widget tests do not load pubspec fonts
/// automatically) and captures the section rendered at the 1080px Figma
/// reference width with a 1× device pixel ratio, so the golden PNG can be
/// pixel-diffed against the Figma section export: `5:2`
/// "Ice-cream product recommendations" (1080 × 1910).
void main() {
  /// All recommendation assets, precached before golden capture so the
  /// async image decodes complete inside the test's real async context.
  const List<String> allAssets = <String>[
    'assets/shop/recommendations/rec_black_forest_cake_slice.png',
    'assets/shop/recommendations/rec_death_by_chocolate_cake_jar.png',
    'assets/shop/recommendations/rec_lotte_popsicle.png',
    'assets/shop/recommendations/rec_tiramisu_jar.png',
    'assets/shop/recommendations/rec_blueberry_cheesecake_jar.png',
    'assets/shop/recommendations/rec_dark_truffle_stick.png',
    'assets/shop/recommendations/rec_preview_1.png',
    'assets/shop/recommendations/rec_preview_2.png',
    'assets/shop/recommendations/rec_preview_3.png',
    'assets/shop/recommendations/rec_wishlist_heart.png',
    'assets/shop/recommendations/rec_delivery_clock.png',
    'assets/shop/recommendations/rec_low_stock.png',
    'assets/shop/recommendations/rec_see_all_arrow.png',
    'assets/shop/recommendations/rec_price_drop_highlight.png',
  ];

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();

    final FontLoader poppins = FontLoader('Poppins')
      ..addFont(rootBundle.load('assets/fonts/Poppins-Regular.ttf'))
      ..addFont(rootBundle.load('assets/fonts/Poppins-Medium.ttf'))
      ..addFont(rootBundle.load('assets/fonts/Poppins-SemiBold.ttf'))
      ..addFont(rootBundle.load('assets/fonts/Poppins-Bold.ttf'));
    await poppins.load();
  });

  testWidgets('renders at the 1080px reference width', (tester) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(1080, 1910);
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          backgroundColor: Colors.white,
          body: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(
              width: 1080,
              child: const IceCreamRecommendationSection(),
            ),
          ),
        ),
      ),
    );

    // Force the async image decodes to complete inside the test's real
    // async context, then rebuild so every Image renders decoded pixels.
    final BuildContext context =
        tester.element(find.byType(IceCreamRecommendationSection));
    await tester.runAsync(() async {
      for (final String asset in allAssets) {
        await precacheImage(AssetImage(asset), context);
      }
    });
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(IceCreamRecommendationSection),
      matchesGoldenFile('goldens/recommendation_ice_cream.png'),
    );
  });
}
