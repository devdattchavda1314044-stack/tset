import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/frequently_bought/browse_frequent_purchases.dart';

void main() {
  testWidgets('BrowseFrequentPurchases renders button elements correctly', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    bool tapped = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: BrowseFrequentPurchases(
            onTap: () {
              tapped = true;
            },
          ),
        ),
      ),
    );

    expect(find.byType(BrowseFrequentPurchases), findsOneWidget);
    expect(find.text('See all products'), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);

    await tester.tap(find.byType(InkWell));
    expect(tapped, isTrue);
  });
}
