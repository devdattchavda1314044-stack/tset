import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/category_section_duplicates/duplicate_beauty_personal_care_section.dart';
import 'package:main_user_app/Shop/category_section_duplicates/duplicate_grocery_kitchen_section.dart';
import 'package:main_user_app/Shop/category_section_duplicates/duplicate_snacks_drinks_section.dart';

/// Golden render tests proving the duplicated category sections are
/// pixel-for-pixel identical to the originals.
///
/// Each duplicate section is captured with the exact same setup as
/// `category_sections_golden_test.dart` (real Poppins fonts, 1080px Figma
/// reference width, 1× device pixel ratio) — but matched against the
/// ORIGINAL sections' golden files. A passing comparison means the duplicate
/// rasterizes bit-for-bit the same image as the original section:
/// `goldens/category_grocery_kitchen.png` (1080 × 833),
/// `goldens/category_snacks_drinks.png` (1080 × 833) and
/// `goldens/category_beauty_personal_care.png` (1080 × 398).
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

  testWidgets('duplicate Grocery & Kitchen matches the original golden', (
    tester,
  ) async {
    await pumpAtReferenceWidth(
      tester,
      const DuplicateGroceryKitchenSection(),
      const Size(1080, 833),
      DuplicateGroceryKitchenSection,
    );

    await expectLater(
      find.byType(DuplicateGroceryKitchenSection),
      matchesGoldenFile('goldens/category_grocery_kitchen.png'),
    );
  });

  testWidgets('duplicate Snacks & Drinks matches the original golden', (
    tester,
  ) async {
    await pumpAtReferenceWidth(
      tester,
      const DuplicateSnacksDrinksSection(),
      const Size(1080, 833),
      DuplicateSnacksDrinksSection,
    );

    await expectLater(
      find.byType(DuplicateSnacksDrinksSection),
      matchesGoldenFile('goldens/category_snacks_drinks.png'),
    );
  });

  testWidgets('duplicate Beauty & Personal Care matches the original golden', (
    tester,
  ) async {
    await pumpAtReferenceWidth(
      tester,
      const DuplicateBeautyPersonalCareSection(),
      const Size(1080, 398),
      DuplicateBeautyPersonalCareSection,
    );

    await expectLater(
      find.byType(DuplicateBeautyPersonalCareSection),
      matchesGoldenFile('goldens/category_beauty_personal_care.png'),
    );
  });
}
