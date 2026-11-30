import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/cart/cart_screen.dart';
import 'package:main_user_app/Shop/cart/payment_footer/payment_footer_section.dart';
import 'package:main_user_app/Shop/cart_state/cart_controller.dart';
import 'package:main_user_app/Shop/cart_state/cart_scope.dart';
import 'package:main_user_app/Shop/orders/bottom_actions/bottom_actions_section.dart';
import 'package:main_user_app/Shop/orders/order_conform_screen.dart';
import 'package:main_user_app/Shop/orders/track_your_order_screen.dart';
import 'package:main_user_app/Shop/screen.dart';
import 'package:main_user_app/Shop/widgets/bottom_navigation_bar/bottom_navigation_bar.dart';
import 'package:main_user_app/Shop/widgets/floating_view_cart/floating_view_cart.dart';
import 'package:main_user_app/app_shell.dart';
import 'package:main_user_app/main.dart';

void _ignoreRenderFlexOverflows() {
  final oldHandler = FlutterError.onError;
  FlutterError.onError = (FlutterErrorDetails details) {
    if (details.exceptionAsString().contains('A RenderFlex overflowed')) {
      return;
    }
    oldHandler?.call(details);
  };
}

void main() {
  testWidgets('App launches with Shop Home screen and Home tab selected', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.byType(AppShell), findsOneWidget);
    expect(find.byType(ShopScreen), findsOneWidget);
    expect(find.byType(CartScreen), findsNothing);

    final ShopBottomNavBar bottomNav = tester.widget(
      find.byType(ShopBottomNavBar),
    );
    expect(bottomNav.currentIndex, 0);
  });

  testWidgets(
    'Tapping FloatingViewCart in AppShell navigates to CartScreen and back',
    (WidgetTester tester) async {
      _ignoreRenderFlexOverflows();
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      expect(find.byType(FloatingViewCart), findsNothing);

      final CartScope scope =
          tester.widget<CartScope>(find.byType(CartScope).first);
      final CartController shellCart = scope.notifier!;
      shellCart.addProduct(
        'p1',
        name: 'Sample Item',
        price: '₹120',
        mrp: '₹155',
      );
      await tester.pumpAndSettle();

      expect(find.byType(FloatingViewCart), findsOneWidget);
      await tester.tap(find.byType(FloatingViewCart));
      await tester.pumpAndSettle();

      expect(find.byType(CartScreen), findsOneWidget);
      expect(find.text('Checkout'), findsOneWidget);
      expect(find.byType(FloatingViewCart), findsNothing);

      Navigator.of(tester.element(find.byType(CartScreen))).pop();
      await tester.pumpAndSettle();

      expect(find.byType(CartScreen), findsNothing);
      expect(find.byType(ShopScreen), findsOneWidget);
      expect(find.byType(FloatingViewCart), findsOneWidget);
    },
  );

  testWidgets(
    'CartScreen navigates to Order Confirmation and Track Your Order',
    (WidgetTester tester) async {
      _ignoreRenderFlexOverflows();
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(
        MaterialApp(
          home: CartScope(
            controller: CartController(),
            child: const CartScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final PaymentFooterSection footer = tester.widget(
        find.byType(PaymentFooterSection),
      );
      expect(footer.onPlaceOrder, isNotNull);
      footer.onPlaceOrder!();
      await tester.pumpAndSettle();

      expect(find.byType(OrderConformScreen), findsOneWidget);

      final BottomActionsSection bottomActions = tester.widget(
        find.byType(BottomActionsSection),
      );
      expect(bottomActions.onTrackOrder, isNotNull);
      bottomActions.onTrackOrder!();
      await tester.pumpAndSettle();

      expect(find.byType(TrackYourOrderScreen), findsOneWidget);
    },
  );
}
