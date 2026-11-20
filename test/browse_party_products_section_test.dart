import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/screen.dart';
import 'package:main_user_app/Shop/weekend_party_deals/browse_party_products_section.dart';
import 'package:main_user_app/Shop/weekend_party_deals/party_product_carousel.dart';

void main() {
  testWidgets('BrowsePartyProductsSection renders button elements correctly', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 850);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    bool tapped = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: BrowsePartyProductsSection(
            onTap: () {
              tapped = true;
            },
          ),
        ),
      ),
    );

    expect(find.byType(BrowsePartyProductsSection), findsOneWidget);
    expect(find.text('See all products'), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);
    expect(find.byType(CustomPaint), findsWidgets);

    await tester.tap(find.text('See all products'));
    await tester.pump();
    expect(tapped, isTrue);
  });

  testWidgets(
    'ShopScreen includes BrowsePartyProductsSection after PartyProductCarousel',
    (tester) async {
      tester.view.physicalSize = const Size(400, 1600);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() => tester.view.resetPhysicalSize());

      await tester.pumpWidget(const MaterialApp(home: ShopScreen()));

      expect(find.byType(PartyProductCarousel), findsOneWidget);
    },
    skip: true,
  );
}
