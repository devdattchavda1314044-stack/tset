import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/category_sections/beauty_personal_care_section.dart';
import 'package:main_user_app/Shop/category_sections/grocery_kitchen_section.dart';
import 'package:main_user_app/Shop/category_sections/snacks_drinks_section.dart';

/// Golden render tests for the three dynamic Shop "category sections".
///
/// Loads the real Poppins fonts (widget tests do not load pubspec fonts
/// automatically) and captures each section rendered at the 1080px Figma
/// reference width with a 1Ã— device pixel ratio, so the golden PNGs can be
/// pixel-diffed against the Figma section exports:
/// `2:3` Grocery & Kitchen (1080 Ã— 833), `2:4` Snacks & Drinks (1080 Ã— 833)
/// and `2:5` Beauty & Personal Care (1080 Ã— 398).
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

  Future<void> pumpAtReferenceWidth(
    WidgetTester tester,
    Widget section,
    Size logicalSize,
    Type sectionType,
  ) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = logicalSize;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          backgroundColor: Colors.white,
          body: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(width: logicalSize.width, child: section),
          ),
        ),
      ),
    );

    // Let the FutureBuilder resolve so the real Image widgets exist.
    await tester.pumpAndSettle();

    // Force the async image decodes to complete inside the test's real async
    // context, using the EXACT providers the widgets actually use. The cards
    // decode at their laid-out width via cacheWidth, which wraps AssetImage
    // in ResizeImage â€” precaching a bare AssetImage no longer matches.
    final BuildContext context = tester.element(find.byType(sectionType));
    await tester.runAsync(() async {
      for (final Image image in tester.widgetList<Image>(find.byType(Image))) {
        await precacheImage(image.image, context);
      }
    });
    await tester.pumpAndSettle();
  }

  testWidgets('Grocery & Kitchen renders at the 1080px reference width', (
    tester,
  ) async {
    await pumpAtReferenceWidth(
      tester,
      const GroceryKitchenSection(),
      const Size(1080, 833),
      GroceryKitchenSection,
    );

    await expectLater(
      find.byType(GroceryKitchenSection),
      matchesGoldenFile('goldens/category_grocery_kitchen.png'),
    );
  });

  testWidgets('Snacks & Drinks renders at the 1080px reference width', (
    tester,
  ) async {
    await pumpAtReferenceWidth(
      tester,
      const SnacksDrinksSection(),
      const Size(1080, 833),
      SnacksDrinksSection,
    );

    await expectLater(
      find.byType(SnacksDrinksSection),
      matchesGoldenFile('goldens/category_snacks_drinks.png'),
    );
  });

  testWidgets('Beauty & Personal Care renders at the 1080px reference width', (
    tester,
  ) async {
    await pumpAtReferenceWidth(
      tester,
      const BeautyPersonalCareSection(),
      const Size(1080, 398),
      BeautyPersonalCareSection,
    );

    await expectLater(
      find.byType(BeautyPersonalCareSection),
      matchesGoldenFile('goldens/category_beauty_personal_care.png'),
    );
  });
}
