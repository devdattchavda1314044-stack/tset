import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/app_shell.dart';
import 'package:main_user_app/Shop/cart/cart_controller.dart';
import 'package:main_user_app/Shop/cart/cart_scope.dart';
import 'package:main_user_app/Shop/cart/cart_screen.dart';
import 'package:main_user_app/Shop/cart/sections/cart_bill_section.dart';
import 'package:main_user_app/Shop/cart/sections/cart_cancellation_section.dart';
import 'package:main_user_app/Shop/cart/sections/cart_coupons_section.dart';
import 'package:main_user_app/Shop/cart/sections/cart_delivery_address_bar.dart';
import 'package:main_user_app/Shop/cart/sections/cart_delivery_instructions_section.dart';
import 'package:main_user_app/Shop/cart/sections/cart_donation_section.dart';
import 'package:main_user_app/Shop/cart/sections/cart_gift_section.dart';
import 'package:main_user_app/Shop/cart/sections/cart_gst_section.dart';
import 'package:main_user_app/Shop/cart/sections/cart_header_section.dart';
import 'package:main_user_app/Shop/cart/sections/cart_items_section.dart';
import 'package:main_user_app/Shop/cart/sections/cart_partner_tip_section.dart';
import 'package:main_user_app/Shop/cart/sections/cart_payment_footer.dart';
import 'package:main_user_app/Shop/cart/sections/cart_recipient_section.dart';
import 'package:main_user_app/Shop/cart/sections/cart_recommendations_section.dart';
import 'package:main_user_app/Shop/cart/sections/cart_special_deal_section.dart';
import 'package:main_user_app/Shop/cart/sections/cart_wishlist_section.dart';
import 'package:main_user_app/Shop/widgets/floating_view_cart/floating_view_cart.dart';

Widget _wrapCart({
  required CartController cart,
  required Widget child,
}) {
  return MaterialApp(
    home: CartScope(
      controller: cart,
      child: child,
    ),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late CartController cart;

  setUp(() {
    cart = CartController();
  });

  tearDown(() {
    cart.dispose();
  });

  testWidgets('CartScreen builds and renders all required sections', (
    WidgetTester tester,
  ) async {
    cart.addProduct(
      'p1',
      name: 'Ajmal Ascend Unisex Perfume\n(Ascend)',
      price: '₹749',
      mrp: '₹1,500',
      unit: '100 ml',
    );
    cart.addProduct(
      'p2',
      name: 'Bla Bli Blu Men Perfume Gift Set',
      price: '₹699',
      mrp: '₹900',
      unit: '3 x 30 ml',
    );

    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      _wrapCart(cart: cart, child: const CartScreen()),
    );
    await tester.pumpAndSettle();

    expect(find.byType(CartHeaderSection), findsOneWidget);
    expect(find.byType(CartRecipientSection), findsOneWidget);
    expect(find.byType(CartSpecialDealSection), findsOneWidget);
    expect(find.byType(CartItemsSection), findsOneWidget);
    expect(find.byType(CartGiftSection), findsOneWidget);
    expect(find.byType(CartRecommendationsSection), findsOneWidget);
    expect(find.byType(CartWishlistSection), findsOneWidget);
    expect(find.byType(CartCouponsSection), findsOneWidget);
    expect(find.byType(CartBillSection), findsOneWidget);
    expect(find.byType(CartGstSection), findsOneWidget);
    expect(find.byType(CartDeliveryInstructionsSection), findsOneWidget);
    expect(find.byType(CartDonationSection), findsOneWidget);
    expect(find.byType(CartPartnerTipSection), findsOneWidget);
    expect(find.byType(CartCancellationSection), findsOneWidget);
    expect(find.byType(CartDeliveryAddressBar), findsOneWidget);
    expect(find.byType(CartPaymentFooter), findsOneWidget);

    expect(find.text('Checkout'), findsOneWidget);
    expect(find.text('Delivery in 22 minutes'), findsOneWidget);
    expect(find.text('Shipment of 2 items'), findsOneWidget);
  });

  testWidgets('CartScreen increments, decrements, and removes items', (
    WidgetTester tester,
  ) async {
    cart.addProduct('p1', name: 'Perfume', price: '₹749');

    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      _wrapCart(cart: cart, child: const CartScreen()),
    );
    await tester.pumpAndSettle();

    expect(cart.getQuantity('p1'), 1);
    await tester.tap(find.text('+').first);
    await tester.pumpAndSettle();
    expect(cart.getQuantity('p1'), 2);

    await tester.tap(find.text('−').first);
    await tester.pumpAndSettle();
    expect(cart.getQuantity('p1'), 1);

    await tester.tap(find.text('−').first);
    await tester.pumpAndSettle();
    expect(cart.getQuantity('p1'), 0);
    expect(cart.isCartEmpty, isTrue);
    expect(find.text('Your cart is empty'), findsOneWidget);
  });

  testWidgets('Tapping FloatingViewCart in AppShell navigates to CartScreen and back', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: AppShell()));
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
    expect(shellCart.getQuantity('p1'), 1);
    expect(find.byType(FloatingViewCart), findsOneWidget);
  });
}
