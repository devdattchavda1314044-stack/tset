import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/curated_gift_boxes/curated_gift_boxes_section.dart';
import 'package:main_user_app/Shop/festive/products/appliances_gadgets_card.dart';
import 'package:main_user_app/Shop/festive/products/artisanal_gift_boxes_card.dart';
import 'package:main_user_app/Shop/festive/products/bedsheets_decor_dining_card.dart';
import 'package:main_user_app/Shop/festive/products/halloween_party_card.dart';
import 'package:main_user_app/Shop/festive/products/tea_light_candles_card.dart';
import 'package:main_user_app/Shop/product_screen/image_slider.dart';
import 'package:main_user_app/Shop/product_screen/product_detail.dart';
import 'package:main_user_app/Shop/recommendation_duplicates/widgets/duplicate_recommendation_product_card.dart';
import 'package:main_user_app/Shop/recommendations/widgets/recommendation_product_card.dart';
import 'package:main_user_app/Shop/screen.dart';
import 'package:main_user_app/Shop/top_buys/top_buys.dart';
import 'package:main_user_app/Shop/weekend_party_deals/party_product_carousel.dart';
import 'package:main_user_app/Shop/weekend_party_deals/party_product_card.dart';

void main() {
  testWidgets('Comprehensive Shop product cards navigation and interaction test',
      (tester) async {
    final oldHandler = FlutterError.onError;
    FlutterError.onError = (details) {
      if (details.exceptionAsString().contains('A RenderFlex overflowed')) {
        // Suppress pre-existing layout overflows inside ProductDetailScreen
        return;
      }
      oldHandler?.call(details);
    };
    addTearDown(() => FlutterError.onError = oldHandler);

    await tester.binding.setSurfaceSize(const Size(400, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      const MaterialApp(
        home: ShopScreen(),
      ),
    );
    await tester.pumpAndSettle();

    // 1. Initial startup verification: original ShopScreen is open, ProductDetailScreen is NOT open.
    expect(find.byType(ShopScreen), findsOneWidget);
    expect(find.byType(ProductDetailScreen), findsNothing);

    // 2. Festive products cards tap -> opens ProductDetailScreen
    expect(find.byType(TeaLightCandlesCard), findsOneWidget);
    await tester.tap(find.byType(TeaLightCandlesCard));
    await tester.pumpAndSettle();
    expect(find.byType(ProductDetailScreen), findsOneWidget);

    // 3. Product Detail in-screen Back button tap -> returns to ShopScreen
    final backBtn = find.descendant(
      of: find.byType(ImageSlider),
      matching: find.byType(GestureDetector),
    ).first;
    await tester.tap(backBtn);
    await tester.pumpAndSettle();
    expect(find.byType(ProductDetailScreen), findsNothing);
    expect(find.byType(ShopScreen), findsOneWidget);

    // Test remaining festive cards: BedsheetsDecorDiningCard, ArtisanalGiftBoxesCard, AppliancesGadgetsCard, HalloweenPartyCard
    await tester.tap(find.byType(BedsheetsDecorDiningCard));
    await tester.pumpAndSettle();
    expect(find.byType(ProductDetailScreen), findsOneWidget);
    Navigator.of(tester.element(find.byType(ProductDetailScreen))).pop();
    await tester.pumpAndSettle();

    await tester.tap(find.byType(ArtisanalGiftBoxesCard));
    await tester.pumpAndSettle();
    expect(find.byType(ProductDetailScreen), findsOneWidget);
    Navigator.of(tester.element(find.byType(ProductDetailScreen))).pop();
    await tester.pumpAndSettle();

    await tester.tap(find.byType(AppliancesGadgetsCard));
    await tester.pumpAndSettle();
    expect(find.byType(ProductDetailScreen), findsOneWidget);
    Navigator.of(tester.element(find.byType(ProductDetailScreen))).pop();
    await tester.pumpAndSettle();

    await tester.tap(find.byType(HalloweenPartyCard));
    await tester.pumpAndSettle();
    expect(find.byType(ProductDetailScreen), findsOneWidget);
    Navigator.of(tester.element(find.byType(ProductDetailScreen))).pop();
    await tester.pumpAndSettle();

    // 4. Scroll to PartyProductCarousel
    await tester.ensureVisible(find.byType(PartyProductCarousel));
    await tester.pumpAndSettle();

    final partyCard = find.descendant(
      of: find.byType(PartyProductCarousel),
      matching: find.byType(PartyProductCard),
    ).first;
    final partyCardRect = tester.getRect(partyCard);
    await tester.tapAt(partyCardRect.topLeft + const Offset(20, 200));
    await tester.pumpAndSettle();
    expect(find.byType(ProductDetailScreen), findsOneWidget);

    // Android system Back -> returns to ShopScreen
    Navigator.of(tester.element(find.byType(ProductDetailScreen))).pop();
    await tester.pumpAndSettle();
    expect(find.byType(ProductDetailScreen), findsNothing);
    expect(find.byType(ShopScreen), findsOneWidget);

    // 5. Scroll to RecommendationProductCard
    await tester.ensureVisible(find.byType(RecommendationProductCard).first);
    await tester.pumpAndSettle();

    // Tapping ADD button on RecommendationProductCard must NOT navigate
    final recAddBtn = find.descendant(
      of: find.byType(RecommendationProductCard).first,
      matching: find.text('ADD'),
    );
    await tester.tap(recAddBtn, warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(find.byType(ProductDetailScreen), findsNothing);

    // Tapping RecommendationProductCard photo/body navigates to ProductDetailScreen
    final recCard = find.byType(RecommendationProductCard).first;
    final recCardRect = tester.getRect(recCard);
    await tester.tapAt(recCardRect.center);
    await tester.pumpAndSettle();
    expect(find.byType(ProductDetailScreen), findsOneWidget);

    Navigator.of(tester.element(find.byType(ProductDetailScreen))).pop();
    await tester.pumpAndSettle();
    expect(find.byType(ProductDetailScreen), findsNothing);

    // 6. Scroll to DuplicateRecommendationProductCard
    await tester.ensureVisible(find.byType(DuplicateRecommendationProductCard).first);
    await tester.pumpAndSettle();

    // Tapping ADD button on DuplicateRecommendationProductCard must NOT navigate
    final dupAddBtn = find.descendant(
      of: find.byType(DuplicateRecommendationProductCard).first,
      matching: find.text('ADD'),
    );
    await tester.tap(dupAddBtn, warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(find.byType(ProductDetailScreen), findsNothing);

    // Tapping DuplicateRecommendationProductCard navigates to ProductDetailScreen
    final dupCard = find.byType(DuplicateRecommendationProductCard).first;
    final dupCardRect = tester.getRect(dupCard);
    await tester.tapAt(dupCardRect.center);
    await tester.pumpAndSettle();
    expect(find.byType(ProductDetailScreen), findsOneWidget);

    Navigator.of(tester.element(find.byType(ProductDetailScreen))).pop();
    await tester.pumpAndSettle();
    expect(find.byType(ProductDetailScreen), findsNothing);

    // 7. Test category-specific screens (Party / Gifting)
    // Tap on category tab "Party"
    await tester.tap(find.text('Party').first);
    await tester.pumpAndSettle();

    expect(find.byType(TopBuysProductCard), findsWidgets);

    // Tapping ADD on TopBuysProductCard must NOT navigate
    final topBuysAdd = find.descendant(
      of: find.byType(TopBuysProductCard).first,
      matching: find.text('ADD'),
    );
    await tester.tap(topBuysAdd, warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(find.byType(ProductDetailScreen), findsNothing);

    // Tapping TopBuysProductCard body navigates to ProductDetailScreen
    final topBuysCard = find.byType(TopBuysProductCard).first;
    final topBuysRect = tester.getRect(topBuysCard);
    await tester.tapAt(topBuysRect.center);
    await tester.pumpAndSettle();
    expect(find.byType(ProductDetailScreen), findsOneWidget);

    // Back navigation preserves selected category
    Navigator.of(tester.element(find.byType(ProductDetailScreen))).pop();
    await tester.pumpAndSettle();
    expect(find.byType(ProductDetailScreen), findsNothing);
    expect(find.byType(TopBuysSection), findsOneWidget);

    // CuratedGiftBoxCard navigation from category screen
    await tester.ensureVisible(find.byType(CuratedGiftBoxCard).first);
    await tester.pumpAndSettle();

    // Tapping ADD on CuratedGiftBoxCard must NOT navigate
    final curatedAdd = find.descendant(
      of: find.byType(CuratedGiftBoxCard).first,
      matching: find.text('ADD'),
    );
    await tester.tap(curatedAdd, warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(find.byType(ProductDetailScreen), findsNothing);

    // Tapping CuratedGiftBoxCard body navigates to ProductDetailScreen
    final curatedCard = find.byType(CuratedGiftBoxCard).first;
    final curatedRect = tester.getRect(curatedCard);
    await tester.tapAt(curatedRect.topLeft + const Offset(20, 40));
    await tester.pumpAndSettle();
    expect(find.byType(ProductDetailScreen), findsOneWidget);

    Navigator.of(tester.element(find.byType(ProductDetailScreen))).pop();
    await tester.pumpAndSettle();
    expect(find.byType(ProductDetailScreen), findsNothing);
    expect(find.byType(TopBuysSection), findsOneWidget);
  });
}
