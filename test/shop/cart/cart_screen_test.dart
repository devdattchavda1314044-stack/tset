import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/cart/cart_screen.dart';
import 'package:main_user_app/Shop/cart/coupons/coupon_full_screen.dart';
import 'package:main_user_app/Shop/cart/coupons/coupon_model.dart';
import 'package:main_user_app/Shop/cart/coupons/coupons_section.dart';

void main() {
  testWidgets('cart hides search, share, and special deal', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: CartScreen()));
    tester.takeException();

    expect(find.text('Checkout'), findsOneWidget);
    expect(find.text('Share'), findsNothing);
    expect(find.text('Special deal for you!'), findsNothing);
    expect(find.text('Yay! Special deal unlocked.'), findsNothing);
    expect(find.text('Use Coupons'), findsOneWidget);
    expect(find.text('Delivering to Home'), findsOneWidget);
    expect(find.text('Place Order'), findsOneWidget);
  });

  testWidgets('use coupons opens a full-screen coupon route', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: CartScreen()));
    tester.takeException();
    await tester.ensureVisible(find.byType(CouponsSection));
    await tester.tap(find.byType(CouponsSection));
    await tester.pumpAndSettle();
    tester.takeException();

    expect(find.text('Coupons'), findsOneWidget);
    expect(find.text('No coupons available'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
    expect(find.text('Apply'), findsOneWidget);

    await tester.tap(find.text('Apply'));
    await tester.pump();
    expect(find.text('Enter a coupon code'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'SAVE10');
    await tester.tap(find.text('Apply'));
    await tester.pump();
    expect(find.textContaining('not available'), findsOneWidget);

    final NavigatorState navigator = tester.state(find.byType(Navigator));
    navigator.pop();
    await tester.pumpAndSettle();
    tester.takeException();
    expect(find.text('Checkout'), findsOneWidget);
    expect(find.text('No coupons available'), findsNothing);
  });

  testWidgets('coupon list renders supplied coupons', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (BuildContext context) {
            return Scaffold(
              body: Center(
                child: TextButton(
                  onPressed: () {
                    CouponFullScreen.show(
                      context,
                      coupons: const <Coupon>[
                        Coupon(
                          code: 'SAVE10',
                          title: 'SAVE10',
                          description: 'Sample coupon description',
                        ),
                      ],
                    );
                  },
                  child: const Text('open'),
                ),
              ),
            );
          },
        ),
      ),
    );

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.text('SAVE10'), findsOneWidget);
    expect(find.text('Sample coupon description'), findsOneWidget);
    expect(find.text('No coupons available'), findsNothing);
  });
}
