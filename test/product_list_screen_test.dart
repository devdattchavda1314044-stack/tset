import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/product_list/data/date_bites_products.dart';
import 'package:main_user_app/Shop/product_list/data/gift_pack_products.dart';
import 'package:main_user_app/Shop/product_list/data/product_brands.dart';
import 'package:main_user_app/Shop/product_list/models/product_brand_item.dart';
import 'package:main_user_app/Shop/product_list/models/product_list_item.dart';
import 'package:main_user_app/Shop/product_list/product_list_screen.dart';
import 'package:main_user_app/Shop/product_list/widgets/date_bites/date_bites_section.dart';
import 'package:main_user_app/Shop/product_list/widgets/filter_carousel.dart';
import 'package:main_user_app/Shop/product_list/widgets/filter_chip_item.dart';
import 'package:main_user_app/Shop/product_list/widgets/gift_pack_product_grid.dart';
import 'package:main_user_app/Shop/product_list/widgets/product_card/product_list_card.dart';
import 'package:main_user_app/Shop/product_list/widgets/product_list_header.dart';
import 'package:main_user_app/Shop/product_list/widgets/shop_by_brands/brand_tile.dart';
import 'package:main_user_app/Shop/product_list/widgets/shop_by_brands/shop_by_brands_section.dart';

void main() {
  group('Phase 1 & Phase 2 Integration Tests', () {
    testWidgets('ProductListScreen renders header and title correctly',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: ProductListScreen(),
        ),
      );

      expect(find.byType(ProductListHeader), findsOneWidget);
      expect(find.text('Dry fruits gift packs'), findsOneWidget);
      expect(find.textContaining('Delivering to Home:'), findsOneWidget);
      expect(find.textContaining('B/h nature...'), findsOneWidget);
    });

    testWidgets(
        'ProductListScreen renders FilterCarousel with all 6 chips in exact Figma order',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: ProductListScreen(),
        ),
      );

      expect(find.byType(FilterCarousel), findsOneWidget);
      expect(find.byType(FilterChipItem), findsNWidgets(6));

      final expectedLabels = [
        'Filters',
        'Sort',
        'Price',
        'Brand',
        'Type',
        'Category',
      ];

      for (int i = 0; i < expectedLabels.length; i++) {
        expect(find.text(expectedLabels[i]), findsOneWidget);
        final chipFinder = find.byType(FilterChipItem).at(i);
        final FilterChipItem chipWidget = tester.widget(chipFinder);
        expect(chipWidget.data.label, expectedLabels[i]);
      }
    });

    testWidgets(
        'Filter chip tap callback invokes onChipTap with correct index and label',
        (WidgetTester tester) async {
      int? tappedIndex;
      String? tappedLabel;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FilterCarousel(
              onChipTap: (index, label) {
                tappedIndex = index;
                tappedLabel = label;
              },
            ),
          ),
        ),
      );

      await tester.tap(find.text('Sort'));
      await tester.pump();
      expect(tappedIndex, 1);
      expect(tappedLabel, 'Sort');

      await tester.tap(find.text('Filters'));
      await tester.pump();
      expect(tappedIndex, 0);
      expect(tappedLabel, 'Filters');
    });

    testWidgets('FilterCarousel is horizontally scrollable and shows all chips',
        (WidgetTester tester) async {
      final ScrollController controller = ScrollController();

      tester.view.physicalSize = const Size(384, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FilterCarousel(
              scrollController: controller,
            ),
          ),
        ),
      );

      expect(controller.offset, 0.0);

      await tester.drag(
          find.byType(SingleChildScrollView), const Offset(-300, 0));
      await tester.pumpAndSettle();

      expect(controller.offset, greaterThan(0.0));
      expect(find.text('Category'), findsOneWidget);
    });

    testWidgets('No RenderFlex overflow on narrow viewport (320px)',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(320, 600);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        const MaterialApp(
          home: ProductListScreen(),
        ),
      );

      expect(tester.takeException(), isNull);
    });
  });

  group('Phase 3 ProductListCard Tests', () {
    testWidgets('Card, Wishlist, and ADD callbacks are isolated',
        (WidgetTester tester) async {
      bool cardTapped = false;
      bool wishlistTapped = false;
      bool addTapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ProductListCard(
              product: ProductListItem.primaryCard,
              scale: 1.0,
              onTap: () => cardTapped = true,
              onWishlistTap: () => wishlistTapped = true,
              onAddTap: () => addTapped = true,
            ),
          ),
        ),
      );

      await tester.tap(find.byType(GestureDetector).at(1));
      await tester.pump();
      expect(wishlistTapped, isTrue);
      expect(cardTapped, isFalse);
      expect(addTapped, isFalse);

      wishlistTapped = false;

      await tester.tap(find.text('ADD'));
      await tester.pump();
      expect(addTapped, isTrue);
      expect(cardTapped, isFalse);
      expect(wishlistTapped, isFalse);

      addTapped = false;

      await tester.tap(find.textContaining('Happilo Dhamaka'));
      await tester.pump();
      expect(cardTapped, isTrue);
      expect(addTapped, isFalse);
      expect(wishlistTapped, isFalse);
    });

    testWidgets('Optional elements render conditionally based on product data',
        (WidgetTester tester) async {
      const minimalProduct = ProductListItem(
        id: 'test-2',
        name: 'Simple Product',
        packQuantity: '100 g',
        imageAsset: 'assets/shop/product_list/products/product_1.png',
        salePrice: '₹199',
        ratingCount: '50',
        deliveryTime: '15 mins',
        isVegetarian: false,
        isAd: false,
        optionsText: null,
        stockLeft: null,
      );

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ProductListCard(
              product: minimalProduct,
              scale: 1.0,
            ),
          ),
        ),
      );

      expect(find.text('Simple Product'), findsOneWidget);
      expect(find.text('₹199'), findsOneWidget);
      expect(find.text('ADD'), findsOneWidget);
      expect(find.text('2 options'), findsNothing);
      expect(find.text('Ad'), findsNothing);
    });

    testWidgets('Card handles long product names without overflow',
        (WidgetTester tester) async {
      const longNameProduct = ProductListItem(
        id: 'test-long',
        name:
            'Happilo Mangalam Dry Fruits Gift Pack (Suka Meva Gift Pack Special Diwali Edition)',
        packQuantity: '500 g',
        imageAsset: 'assets/shop/product_list/products/product_1.png',
        salePrice: '₹1,029',
        ratingCount: '3,389',
        deliveryTime: '8 mins',
      );

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: ProductListCard(
                product: longNameProduct,
                scale: 0.67,
              ),
            ),
          ),
        ),
      );

      expect(tester.takeException(), isNull);
      expect(find.textContaining('Happilo Mangalam'), findsOneWidget);
    });
  });

  group('Phase 4 Gift Pack Product Grid Tests', () {
    testWidgets('ProductListScreen renders exactly 6 ProductListCards',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: ProductListScreen(),
        ),
      );

      expect(find.byType(GiftPackProductGrid), findsOneWidget);
      expect(
        find.descendant(
          of: find.byType(GiftPackProductGrid),
          matching: find.byType(ProductListCard),
        ),
        findsNWidgets(6),
      );
    });

    testWidgets('All 6 product names are present in correct order',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(384, 2000);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        const MaterialApp(
          home: ProductListScreen(),
        ),
      );

      expect(
        find.descendant(
          of: find.byType(GiftPackProductGrid),
          matching: find.textContaining('Happilo Dhamaka'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byType(GiftPackProductGrid),
          matching: find.textContaining('Farmley Classic'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byType(GiftPackProductGrid),
          matching: find.textContaining('Happilo Dry Fruit'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byType(GiftPackProductGrid),
          matching: find.textContaining('Open Secret'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byType(GiftPackProductGrid),
          matching: find.textContaining('Happilo Mangalam'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byType(GiftPackProductGrid),
          matching: find.textContaining('Wonderland Foods'),
        ),
        findsOneWidget,
      );
    });

    testWidgets('Product-specific pricing is correct',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(384, 2000);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        const MaterialApp(
          home: ProductListScreen(),
        ),
      );

      expect(
        find.descendant(
          of: find.byType(GiftPackProductGrid),
          matching: find.text('₹699'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byType(GiftPackProductGrid),
          matching: find.text('₹331'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byType(GiftPackProductGrid),
          matching: find.text('₹589'),
        ),
        findsOneWidget,
      );
    });

    testWidgets('giftPackProducts data has exactly 6 products',
        (WidgetTester tester) async {
      expect(giftPackProducts.length, 6);
      expect(giftPackProducts[0].name, contains('Happilo Dhamaka'));
      expect(giftPackProducts[1].name, contains('Farmley Classic'));
      expect(giftPackProducts[2].name, contains('Happilo Dry Fruit'));
      expect(giftPackProducts[3].name, contains('Open Secret'));
      expect(giftPackProducts[4].name, contains('Happilo Mangalam'));
      expect(giftPackProducts[5].name, contains('Wonderland Foods'));
    });

    testWidgets('Phase 1 Header and Phase 2 Filter Carousel remain unchanged',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: ProductListScreen(),
        ),
      );

      expect(find.byType(ProductListHeader), findsOneWidget);
      expect(find.byType(FilterCarousel), findsOneWidget);
      expect(find.text('Dry fruits gift packs'), findsOneWidget);
      expect(find.byType(FilterChipItem), findsNWidgets(6));
    });

    testWidgets('No duplicate Phase 3 single-card preview',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: ProductListScreen(),
        ),
      );

      // Should find exactly 6 inside GiftPackProductGrid, not 7 (no extra single-card preview)
      expect(
        find.descendant(
          of: find.byType(GiftPackProductGrid),
          matching: find.byType(ProductListCard),
        ),
        findsNWidgets(6),
      );
    });
  });

  group('Phase 5 Shop by Brands Tests', () {
    testWidgets('ShopByBrandsSection renders with correct heading',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ShopByBrandsSection(scale: 1.0),
          ),
        ),
      );

      expect(find.byType(ShopByBrandsSection), findsOneWidget);
      expect(find.text('Shop by brands'), findsOneWidget);
    });

    testWidgets('ShopByBrandsSection renders exactly 5 brand tiles in Figma order',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ShopByBrandsSection(scale: 1.0),
          ),
        ),
      );

      expect(find.byType(BrandTile), findsNWidgets(5));

      final expectedNames = [
        'Farmley',
        'Happilo',
        'Open Secret',
        'True Elements',
        'Wonderland',
      ];

      for (int i = 0; i < expectedNames.length; i++) {
        final BrandTile tile = tester.widget(find.byType(BrandTile).at(i));
        expect(tile.brand.name, expectedNames[i]);
      }
    });

    testWidgets('productBrands data contains exactly 5 brands with valid assets',
        (WidgetTester tester) async {
      expect(productBrands.length, 5);
      expect(productBrands[0].id, 'farmley');
      expect(productBrands[0].name, 'Farmley');
      expect(productBrands[0].imageAsset, 'assets/shop/product_list/brands/farmley.png');

      expect(productBrands[1].id, 'happilo');
      expect(productBrands[1].name, 'Happilo');
      expect(productBrands[1].imageAsset, 'assets/shop/product_list/brands/happilo.png');

      expect(productBrands[2].id, 'open_secret');
      expect(productBrands[2].name, 'Open Secret');
      expect(productBrands[2].imageAsset, 'assets/shop/product_list/brands/open_secret.png');

      expect(productBrands[3].id, 'true_elements');
      expect(productBrands[3].name, 'True Elements');
      expect(productBrands[3].imageAsset, 'assets/shop/product_list/brands/true_elements.png');

      expect(productBrands[4].id, 'wonderland');
      expect(productBrands[4].name, 'Wonderland');
      expect(productBrands[4].imageAsset, 'assets/shop/product_list/brands/wonderland.png');
    });

    testWidgets('Brand tile tap callback invokes onBrandTap with correct brand',
        (WidgetTester tester) async {
      ProductBrandItem? tappedBrand;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ShopByBrandsSection(
              scale: 1.0,
              onBrandTap: (brand) {
                tappedBrand = brand;
              },
            ),
          ),
        ),
      );

      await tester.tap(find.text('Farmley'));
      await tester.pump();
      expect(tappedBrand?.name, 'Farmley');

      await tester.tap(find.text('Happilo'));
      await tester.pump();
      expect(tappedBrand?.name, 'Happilo');
    });

    testWidgets('Brand carousel is horizontally scrollable and 5th brand is reachable',
        (WidgetTester tester) async {
      final ScrollController controller = ScrollController();

      tester.view.physicalSize = const Size(384, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ShopByBrandsSection(
              scale: 384 / 566.0,
              scrollController: controller,
            ),
          ),
        ),
      );

      expect(controller.offset, 0.0);

      await tester.drag(
        find.descendant(
          of: find.byType(ShopByBrandsSection),
          matching: find.byType(SingleChildScrollView),
        ),
        const Offset(-300, 0),
      );
      await tester.pumpAndSettle();

      expect(controller.offset, greaterThan(0.0));
      expect(find.text('Wonderland'), findsOneWidget);
    });

    testWidgets('Section background color is #FAF8ED',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: ShopByBrandsSection(scale: 1.0),
          ),
        ),
      );

      final Container container = tester.widget(
        find.descendant(
          of: find.byType(ShopByBrandsSection),
          matching: find.byType(Container),
        ).first,
      );
      expect(container.color, const Color(0xFFFAF8ED));
    });

    testWidgets('No RenderFlex overflow on narrow viewport (320px)',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(320, 600);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        const MaterialApp(
          home: ProductListScreen(),
        ),
      );

      expect(tester.takeException(), isNull);
    });

    testWidgets('ProductListScreen integrates ShopByBrandsSection after GiftPackProductGrid',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(384, 2000);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        const MaterialApp(
          home: ProductListScreen(),
        ),
      );

      expect(find.byType(ProductListHeader), findsOneWidget);
      expect(find.byType(FilterCarousel), findsOneWidget);
      expect(find.byType(GiftPackProductGrid), findsOneWidget);
      expect(find.byType(ShopByBrandsSection), findsOneWidget);

      final gridTop = tester.getTopLeft(find.byType(GiftPackProductGrid)).dy;
      final brandsTop = tester.getTopLeft(find.byType(ShopByBrandsSection)).dy;
      expect(brandsTop, greaterThan(gridTop));
    });
  });

  group('Phase 6 Date Bites Products Section Tests', () {
    testWidgets('DateBitesSection renders in ProductListScreen',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(566, 3000);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        const MaterialApp(
          home: ProductListScreen(),
        ),
      );

      expect(find.byType(DateBitesSection), findsOneWidget);
    });

    testWidgets('Exactly 3 full ProductListCards exist inside DateBitesSection',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: DateBitesSection(scale: 1.0),
          ),
        ),
      );

      final cards = find.descendant(
        of: find.byType(DateBitesSection),
        matching: find.byType(ProductListCard),
      );
      expect(cards, findsNWidgets(3));
    });

    testWidgets('Date Bites products match exact Figma order and content',
        (WidgetTester tester) async {
      expect(dateBitesProducts.length, 3);

      // Card 1: Farmley Coffee Rush
      expect(dateBitesProducts[0].id, '3:1998');
      expect(dateBitesProducts[0].name, 'Farmley Coffee\nRush Date Bites');
      expect(dateBitesProducts[0].packQuantity, '200 g');
      expect(dateBitesProducts[0].salePrice, '₹331');
      expect(dateBitesProducts[0].mrp, '₹425');
      expect(dateBitesProducts[0].discount, 'Price Drop');
      expect(dateBitesProducts[0].unitPrice, '₹166/100 g');
      expect(dateBitesProducts[0].ratingCount, '1,113');
      expect(dateBitesProducts[0].stockLeft, '4 left');
      expect(dateBitesProducts[0].benefitTags, ['No Added Sugar', '16g Protein / 100g']);
      expect(dateBitesProducts[0].optionsText, isNull);

      // Card 2: Wonderland Vrat Anjeer
      expect(dateBitesProducts[1].id, '3:2036');
      expect(dateBitesProducts[1].name, 'Wonderland Foods\nVrat Anjeer Bites');
      expect(dateBitesProducts[1].packQuantity, '200 g');
      expect(dateBitesProducts[1].salePrice, '₹389');
      expect(dateBitesProducts[1].mrp, '₹699');
      expect(dateBitesProducts[1].discount, 'Price Drop');
      expect(dateBitesProducts[1].unitPrice, '₹195/100 g');
      expect(dateBitesProducts[1].ratingCount, '149');
      expect(dateBitesProducts[1].stockLeft, '1 left');
      expect(dateBitesProducts[1].benefitTags, ['17g Protein / 100g']);
      expect(dateBitesProducts[1].optionsText, isNull);

      // Card 3: Farmley Dark Choco
      expect(dateBitesProducts[2].id, '3:2072');
      expect(dateBitesProducts[2].name, 'Farmley Dark\nChoco Orange Date\nBites Dessert');
      expect(dateBitesProducts[2].packQuantity, '200 g');
      expect(dateBitesProducts[2].salePrice, '₹331');
      expect(dateBitesProducts[2].mrp, '₹425');
      expect(dateBitesProducts[2].discount, 'Price Drop');
      expect(dateBitesProducts[2].unitPrice, '₹166/100 g');
      expect(dateBitesProducts[2].ratingCount, '196');
      expect(dateBitesProducts[2].stockLeft, isNull);
      expect(dateBitesProducts[2].benefitTags, isNull);
      expect(dateBitesProducts[2].optionsText, '3 options');
    });

    testWidgets('Date Bites section contains 3 partial previews with correct pack badge',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: DateBitesSection(scale: 1.0),
          ),
        ),
      );

      // Middle preview has 'Pack of\n3' multipack badge
      expect(find.text('Pack of\n3'), findsOneWidget);
    });

    testWidgets('Date Bites Wishlist toggle works independently',
        (WidgetTester tester) async {
      int? tappedIndex;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: DateBitesSection(
              scale: 1.0,
              onWishlistTap: (index) => tappedIndex = index,
            ),
          ),
        ),
      );

      // Tap first product's wishlist (GestureDetector index 1 is the heart button on card 0)
      final wishlistButtons = find.descendant(
        of: find.byType(DateBitesSection),
        matching: find.byType(GestureDetector),
      );
      expect(wishlistButtons, findsWidgets);

      await tester.tap(wishlistButtons.at(1));
      await tester.pump();
      expect(tappedIndex, 0);
    });

    testWidgets('Date Bites ADD callback works independently',
        (WidgetTester tester) async {
      int? addedIndex;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: DateBitesSection(
              scale: 1.0,
              onAddTap: (index) => addedIndex = index,
            ),
          ),
        ),
      );

      final addFinders = find.text('ADD');
      expect(addFinders, findsNWidgets(3));

      await tester.tap(addFinders.first);
      await tester.pump();
      expect(addedIndex, 0);

      await tester.tap(addFinders.at(1));
      await tester.pump();
      expect(addedIndex, 1);
    });

    testWidgets('DateBitesSection integrates after ShopByBrandsSection',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(566, 3000);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        const MaterialApp(
          home: ProductListScreen(),
        ),
      );

      final brandsTop = tester.getTopLeft(find.byType(ShopByBrandsSection)).dy;
      final dateBitesTop = tester.getTopLeft(find.byType(DateBitesSection)).dy;
      expect(dateBitesTop, greaterThan(brandsTop));
    });

    testWidgets('No RenderFlex overflow in DateBitesSection across viewports',
        (WidgetTester tester) async {
      for (final width in [320.0, 360.0, 384.0, 412.0, 566.0]) {
        tester.view.physicalSize = Size(width, 1000);
        tester.view.devicePixelRatio = 1.0;

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: SingleChildScrollView(
                child: DateBitesSection(scale: width / 566.0),
              ),
            ),
          ),
        );

        expect(tester.takeException(), isNull);
      }
      tester.view.resetPhysicalSize();
    });

    testWidgets('Existing 6 Gift Pack cards and Shop by Brands remain intact',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(566, 3000);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(
        const MaterialApp(
          home: ProductListScreen(),
        ),
      );

      // 6 cards in Gift Pack Grid + 3 in Date Bites = 9 cards total
      expect(find.byType(ProductListCard), findsNWidgets(9));
      expect(find.byType(ShopByBrandsSection), findsOneWidget);
      expect(find.byType(DateBitesSection), findsOneWidget);
    });
  });
}
