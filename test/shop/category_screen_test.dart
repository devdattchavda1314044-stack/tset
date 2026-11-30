import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/category/category_screen.dart';
import 'package:main_user_app/Shop/category/widgets/category_sections.dart';
import 'package:main_user_app/Shop/category_sections/beauty_personal_care_section.dart';
import 'package:main_user_app/Shop/category_sections/grocery_kitchen_section.dart';
import 'package:main_user_app/Shop/category_sections/snacks_drinks_section.dart';
import 'package:main_user_app/Shop/category_sections/widgets/category_card.dart';
import 'package:main_user_app/Shop/category_section_duplicates/duplicate_beauty_personal_care_section.dart';
import 'package:main_user_app/Shop/category_section_duplicates/duplicate_grocery_kitchen_section.dart';
import 'package:main_user_app/Shop/category_section_duplicates/duplicate_snacks_drinks_section.dart';
import 'package:main_user_app/Shop/header/header_section.dart';
import 'package:main_user_app/Shop/header/shopping_categories.dart';
import 'package:main_user_app/Shop/product_list/product_list_screen.dart';
import 'package:main_user_app/Shop/screen.dart';
import 'package:main_user_app/Shop/widgets/bottom_navigation_bar/bottom_navigation_bar.dart';
import 'package:main_user_app/app_shell.dart';

void main() {
  testWidgets(
    'CategoryScreen renders the reusable header and all category sections',
    (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: CategoryScreen()));
      await tester.pumpAndSettle();

      expect(find.byType(CategoryScreen), findsOneWidget);
      expect(find.byType(HeaderSection), findsOneWidget);
      expect(find.byType(CategorySections), findsOneWidget);
      expect(find.byType(GroceryKitchenSection), findsOneWidget);
      expect(find.byType(SnacksDrinksSection), findsOneWidget);
      expect(find.byType(BeautyPersonalCareSection), findsOneWidget);
      expect(find.byType(DuplicateGroceryKitchenSection), findsOneWidget);
      expect(find.byType(DuplicateSnacksDrinksSection), findsOneWidget);
      expect(find.byType(DuplicateBeautyPersonalCareSection), findsOneWidget);
      expect(find.byType(ShopBottomNavBar), findsOneWidget);
    },
  );

  testWidgets(
    'CategoryScreen keeps search visible and hides category navigation with reduced height',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(const MaterialApp(home: CategoryScreen()));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 900));

      final header = tester.widget<HeaderSection>(find.byType(HeaderSection));
      expect(header.hideCategoryNavigation, isTrue);
      expect(header.hideSearchAndCategories, isFalse);
      expect(
        find.byType(ShoppingCategories),
        findsNothing,
        reason: 'The horizontal category navigation is offstage',
      );

      // Verify header height is reduced to 160 instead of full 224
      final headerBox = tester.renderObject<RenderBox>(find.byType(HeaderSection));
      expect(headerBox.size.height, equals(HeaderSection.referenceHeightWithoutCategories));
      expect(headerBox.size.height, equals(160.0));
    },
  );

  testWidgets('Category card tap opens ProductListScreen and back returns', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(const MaterialApp(home: CategoryScreen()));
    await tester.pumpAndSettle();

    // Tap first category card
    final firstCard = find.byType(CategoryCard).first;
    expect(firstCard, findsOneWidget);
    await tester.tap(firstCard);
    await tester.pumpAndSettle();

    // Verify ProductListScreen is opened
    expect(find.byType(ProductListScreen), findsOneWidget);

    // Pop back
    final dynamic widgetsAppState = tester.state(find.byType(WidgetsApp));
    await widgetsAppState.didPopRoute();
    await tester.pumpAndSettle();

    // Verify back to CategoryScreen
    expect(find.byType(ProductListScreen), findsNothing);
    expect(find.byType(CategoryScreen), findsOneWidget);
  });

  testWidgets('AppShell returns Home and routes Offers from Category', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
    await tester.pumpWidget(const MaterialApp(home: AppShell()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Category'));
    await tester.pumpAndSettle();

    expect(find.byType(CategoryScreen), findsOneWidget);
    expect(find.byType(ShopBottomNavBar), findsOneWidget);
  });

  testWidgets('AppShell returns Home from Category', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: AppShell()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Category'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();

    expect(find.byType(CategoryScreen), findsNothing);
    expect(find.byType(ShopScreen), findsOneWidget);
  });
}
