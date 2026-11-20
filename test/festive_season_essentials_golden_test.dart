import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/festive_season_essentials/festive_season_essentials_section.dart';

/// Golden render test for the "Festive Season Essentials" section.
///
/// Loads the real Montserrat / DM Serif Display fonts (widget tests do not
/// load pubspec fonts automatically) and captures the section rendered at
/// the 400px Figma reference width with a 2× device pixel ratio, so the
/// golden PNG can be pixel-diffed against the Figma frame 60:2 export.
void main() {
  /// All section assets, precached before golden capture so the async image
  /// decodes complete inside the test's real async context.
  const allAssets = <String>[
    'assets/shop/festive_season_essentials/left_ornament_2x.png',
    'assets/shop/festive_season_essentials/right_ornament_2x.png',
    'assets/shop/festive_season_essentials/product_get_ready_2x.png',
    'assets/shop/festive_season_essentials/product_home_cleaning_2x.png',
    'assets/shop/festive_season_essentials/product_cooking_essentials_2x.png',
    'assets/shop/festive_season_essentials/product_house_party_2x.png',
  ];

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();

    final montserrat = FontLoader('Montserrat')
      ..addFont(rootBundle.load('assets/fonts/Montserrat-Medium.ttf'))
      ..addFont(rootBundle.load('assets/fonts/Montserrat-SemiBold.ttf'));
    await montserrat.load();

    final dmSerifDisplay = FontLoader('DM Serif Display')
      ..addFont(rootBundle.load('assets/fonts/DMSerifDisplay-Regular.ttf'));
    await dmSerifDisplay.load();
  });

  testWidgets('renders the section at the 400px reference width (2× golden)', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 2.0;
    tester.view.physicalSize = const Size(800, 412);
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          backgroundColor: Color(0xFFAAAAAA),
          body: Center(
            child: SizedBox(
              width: 400,
              child: FestiveSeasonEssentialsSection(),
            ),
          ),
        ),
      ),
    );

    // Force the async image decodes to complete inside the test's real
    // async context, then rebuild so every Image renders decoded pixels.
    final context = tester.element(find.byType(FestiveSeasonEssentialsSection));
    await tester.runAsync(() async {
      for (final asset in allAssets) {
        await precacheImage(AssetImage(asset), context);
      }
    });
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(FestiveSeasonEssentialsSection),
      matchesGoldenFile('goldens/festive_season_essentials.png'),
    );
  });

  testWidgets(
    'renders the section at 2× scale (800px logical width) for Figma diff',
    (tester) async {
      tester.view.devicePixelRatio = 1.0;
      tester.view.physicalSize = const Size(800, 412);
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            backgroundColor: Color(0xFFAAAAAA),
            body: Center(
              child: SizedBox(
                width: 800,
                child: FestiveSeasonEssentialsSection(),
              ),
            ),
          ),
        ),
      );

      // Force the async image decodes to complete inside the test's real
      // async context, then rebuild so every Image renders decoded pixels.
      final context = tester.element(
        find.byType(FestiveSeasonEssentialsSection),
      );
      await tester.runAsync(() async {
        for (final asset in allAssets) {
          await precacheImage(AssetImage(asset), context);
        }
      });
      await tester.pumpAndSettle();

      await expectLater(
        find.byType(FestiveSeasonEssentialsSection),
        matchesGoldenFile('goldens/festive_season_essentials_2x.png'),
      );
    },
  );
}
