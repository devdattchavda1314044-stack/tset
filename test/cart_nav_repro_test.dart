import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/app_shell.dart';
import 'package:main_user_app/Shop/cart/cart_screen.dart';
import 'package:main_user_app/Shop/cart_state/cart_scope.dart';
import 'package:main_user_app/Shop/product_screen/product_detail.dart';
import 'package:main_user_app/Shop/product_screen/widgets/product_floating_cart.dart';
import 'package:main_user_app/Shop/screen.dart';
import 'package:main_user_app/Shop/widgets/floating_view_cart/floating_view_cart.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('compare shell cart vs product cart navigation', (tester) async {
    final List<String> errors = <String>[];
    FlutterError.onError = (FlutterErrorDetails details) {
      errors.add(details.exceptionAsString());
    };
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: AppShell()));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    tester
        .widget<CartScope>(find.byType(CartScope).first)
        .notifier!
        .addProduct('p1', name: 'S', price: '₹1', mrp: '₹2');
    await tester.pump();

    debugPrint('HOME carts=${find.byType(FloatingViewCart).evaluate().length}');

    // Test B: shell floating cart.
    await tester.tap(find.byType(FloatingViewCart));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    debugPrint(
      'B cart=${find.byType(CartScreen).evaluate().length} '
      'checkout=${find.text("Checkout").evaluate().length} '
      'errors=${errors.length}',
    );
    for (final String e in errors) {
      debugPrint('ERR $e');
    }

    Navigator.of(tester.element(find.byType(CartScreen))).pop();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    debugPrint(
      'B back cart=${find.byType(CartScreen).evaluate().length} '
      'shop=${find.byType(ShopScreen).evaluate().length} '
      'float=${find.byType(FloatingViewCart).evaluate().length}',
    );

    // Test A: product detail floating cart.
    openProductDetailScreen(tester.element(find.byType(ShopScreen)));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    debugPrint(
      'DETAIL float=${find.byType(ProductFloatingCart).evaluate().length}',
    );
    await tester.tap(
      find.descendant(
        of: find.byType(ProductFloatingCart),
        matching: find.byType(FloatingViewCart),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    debugPrint(
      'A cart=${find.byType(CartScreen).evaluate().length} '
      'checkout=${find.text("Checkout").evaluate().length} '
      'detail=${find.byType(ProductDetailScreen).evaluate().length}',
    );
  });
}
