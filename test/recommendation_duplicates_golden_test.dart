import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/recommendation_duplicates/duplicate_ice_cream_recommendation_section.dart';

/// Golden render test proving the duplicated "Ice-cream product
/// recommendations" section (the independent second occurrence of the
/// Figma `bottom_data` â†’ Page 2 frame `5:2` UI) is pixel-for-pixel
/// identical to the first occurrence.
///
/// The duplicate section is captured with the exact same setup as
/// `recommendation_section_golden_test.dart` (real Poppins fonts, 1080px
/// Figma reference width, 1Ã— device pixel ratio) â€” but matched against the
/// FIRST occurrence's golden file. A passing comparison means the separate
/// implementation rasterizes bit-for-bit the same image as the original:
/// `goldens/recommendation_ice_cream.png` (1080 Ã— 1910).
void main() {

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();

    final FontLoader poppins = FontLoader('Poppins')
      ..addFont(rootBundle.load('assets/fonts/Poppins-Regular.ttf'))
      ..addFont(rootBundle.load('assets/fonts/Poppins-Medium.ttf'))
      ..addFont(rootBundle.load('assets/fonts/Poppins-SemiBold.ttf'))
      ..addFont(rootBundle.load('assets/fonts/Poppins-Bold.ttf'));
    await poppins.load();
  });

  testWidgets(
    'duplicate ice-cream section matches the first occurrence golden',
    (tester) async {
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
                child: const DuplicateIceCreamRecommendationSection(),
              ),
            ),
          ),
        ),
      );

      // Let the FutureBuilder resolve so the real Image widgets exist.
      await tester.pumpAndSettle();

      // Precache the EXACT providers the widgets use. cacheWidth wraps each
      // source in ResizeImage so a bare AssetImage cannot warm the right cache.
      final BuildContext context =
          tester.element(find.byType(DuplicateIceCreamRecommendationSection));
      await tester.runAsync(() async {
        for (final Image image in tester.widgetList<Image>(find.byType(Image))) {
          await precacheImage(image.image, context);
        }
      });
      await tester.pumpAndSettle();

      await expectLater(
        find.byType(DuplicateIceCreamRecommendationSection),
        matchesGoldenFile('goldens/recommendation_ice_cream.png'),
      );
    },
  );
}
