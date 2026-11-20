import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/weekend_party_deals/party_product_card.dart';
import 'package:main_user_app/Shop/weekend_party_deals/party_product_carousel.dart';
import 'package:main_user_app/Shop/weekend_party_deals/party_product_groups.dart';

void main() {
  testWidgets('PartyProductCarousel renders all three cards correctly', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 850);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: PartyProductCarousel(
              products: PartyProductGroups.groupA,
            ),
          ),
        ),
      ),
    );

    expect(find.byType(PartyProductCard), findsNWidgets(3));

    expect(find.text('Fake Blood (Red) - Toyshine'), findsOneWidget);
    expect(find.text('50 ml'), findsOneWidget);
    expect(find.text('₹49'), findsOneWidget);
    expect(find.text('₹299'), findsOneWidget);
    expect(find.text('₹250 OFF'), findsOneWidget);
    expect(find.text('1.18" x 1.18" x 3.20"'), findsOneWidget);
    expect(find.text('▣ 1 left'), findsNWidgets(2));

    expect(find.text('Picfest Fake Currency For Game Set'), findsOneWidget);
    expect(find.text('1 pack'), findsOneWidget);
    expect(find.text('₹99'), findsOneWidget);
    expect(find.text('₹450'), findsOneWidget);
    expect(find.text('Paper'), findsOneWidget);
    expect(find.text('★★★★☆'), findsOneWidget);
    expect(find.text('4,009'), findsOneWidget);
    expect(find.text('▣ 3 left'), findsOneWidget);

    expect(
      find.text('Parax Halloween Skeleton Costume (Large)'),
      findsOneWidget,
    );
    expect(find.text('1 pc'), findsOneWidget);
    expect(find.text('₹229'), findsOneWidget);
    expect(find.text('₹749'), findsOneWidget);
    expect(find.text('₹520 OFF'), findsOneWidget);
    expect(find.text('Fleece'), findsOneWidget);
    expect(find.text('16 years'), findsOneWidget);
    expect(find.text("All Kid's Costumes ›"), findsOneWidget);

    expect(find.text('ADD'), findsNWidgets(3));
    expect(find.text('◉ 8 mins'), findsNWidgets(3));
    expect(find.text('See more like this ›'), findsNWidgets(2));
  });
}
