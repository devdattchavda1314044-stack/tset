import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/recommendations/ice_cream_recommendation_section.dart';

/// Golden render test for the "Ice-cream product recommendations" section.
///
/// Loads the real Poppins fonts (widget tests do not load pubspec fonts
/// automatically) and captures the section rendered at the 1080px Figma
/// reference width with a 1Ã— device pixel ratio, so the golden PNG can be
/// pixel-diffed against the Figma section export: `5:2`
/// "Ice-cream product recommendations" (1080 Ã— 1910).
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

    // Let the FutureBuilder resolve so the real Image widgets exist.
    await tester.pumpAndSettle();

    // Precache the EXACT providers the widgets use. cacheWidth wraps each
    // source in ResizeImage so a bare AssetImage cannot warm the right cache.
    final BuildContext context =
        tester.element(find.byType(IceCreamRecommendationSection));
    await tester.runAsync(() async {
      for (final Image image in tester.widgetList<Image>(find.byType(Image))) {
        await precacheImage(image.image, context);
      }
    });
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(IceCreamRecommendationSection),
      matchesGoldenFile('goldens/recommendation_ice_cream.png'),
    );
  });
}
