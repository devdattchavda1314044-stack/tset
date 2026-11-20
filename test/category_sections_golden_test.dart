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
/// reference width with a 1× device pixel ratio, so the golden PNGs can be
/// pixel-diffed against the Figma section exports:
/// `2:3` Grocery & Kitchen (1080 × 833), `2:4` Snacks & Drinks (1080 × 833)
/// and `2:5` Beauty & Personal Care (1080 × 398).
void main() {
  /// All category crops, precached before golden capture so the async image
  /// decodes complete inside the test's real async context.
  const List<String> allAssets = <String>[
    'assets/shop/category_sections/category_vegetables_fruits.png',
    'assets/shop/category_sections/category_atta_rice_dal.png',
    'assets/shop/category_sections/category_oil_ghee_masala.png',
    'assets/shop/category_sections/category_dairy_bread_eggs.png',
    'assets/shop/category_sections/category_bakery_biscuits.png',
    'assets/shop/category_sections/category_dry_fruits_cereals.png',
    'assets/shop/category_sections/category_chicken_meat_fish.png',
    'assets/shop/category_sections/category_kitchenware_appliances.png',
    'assets/shop/category_sections/category_chips_namkeen.png',
    'assets/shop/category_sections/category_sweets_chocolates.png',
    'assets/shop/category_sections/category_drinks_juices.png',
    'assets/shop/category_sections/category_tea_coffee_milk_drinks.png',
    'assets/shop/category_sections/category_instant_food.png',
    'assets/shop/category_sections/category_sauces_spreads.png',
    'assets/shop/category_sections/category_paan_corner.png',
    'assets/shop/category_sections/category_ice_creams_more.png',
    'assets/shop/category_sections/category_bath_body.png',
    'assets/shop/category_sections/category_hair.png',
    'assets/shop/category_sections/category_skin_face.png',
    'assets/shop/category_sections/category_beauty.png',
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

    // Force the async image decodes to complete inside the test's real
    // async context, then rebuild so every Image renders decoded pixels.
    final BuildContext context = tester.element(find.byType(sectionType));
    await tester.runAsync(() async {
      for (final String asset in allAssets) {
        await precacheImage(AssetImage(asset), context);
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
