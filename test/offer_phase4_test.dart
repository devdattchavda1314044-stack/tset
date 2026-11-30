import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:main_user_app/Shop/Offer/models/offer_product.dart';
import 'package:main_user_app/Shop/Offer/widgets/festive_hero_section.dart';
import 'package:main_user_app/Shop/Offer/widgets/offer_product_card.dart';
import 'package:main_user_app/Shop/Offer/widgets/product_grid_section.dart';

void main() {
  testWidgets('Festive hero renders the Figma copy and action', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: FestiveHeroSection())),
    );

    expect(find.text('Make every\ncorner festive'), findsOneWidget);
    expect(find.text('Fragrant decor\ngifts from Iris'), findsOneWidget);
    expect(find.text('Shop now'), findsOneWidget);
  });

  testWidgets('Product grid renders exactly the four Figma products', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(child: ProductGridSection()),
        ),
      ),
    );

    expect(find.byType(OfferProductCard), findsNWidgets(4));
    for (final OfferProduct product in OfferProduct.catalog) {
      expect(find.text(product.salePrice), findsWidgets);
      expect(
        find.textContaining(product.name.split('\n').first),
        findsOneWidget,
      );
    }
  });

  testWidgets('ADD and wishlist taps do not trigger product tap', (
    WidgetTester tester,
  ) async {
    int productTaps = 0;
    int addTaps = 0;
    int wishlistTaps = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: OfferProductCard(
            product: OfferProduct.catalog.first,
            scaleOverride: 0.25,
            onProductTap: () => productTaps++,
            onAddTap: () => addTaps++,
            onWishlistTap: () => wishlistTaps++,
          ),
        ),
      ),
    );

    await tester.tap(find.text('ADD'));
    await tester.tap(find.byIcon(Icons.favorite_border));
    expect(addTaps, 1);
    expect(wishlistTaps, 1);
    expect(productTaps, 0);
  });
}
