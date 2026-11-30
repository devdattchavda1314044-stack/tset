import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/cart_state/cart_controller.dart';
import 'package:main_user_app/Shop/cart_state/cart_scope.dart';
import 'package:main_user_app/Shop/widgets/add_quantity_button/add_quantity_button.dart';
import 'package:main_user_app/Shop/widgets/floating_view_cart/floating_view_cart.dart';

Widget _wrap({
  required CartController cart,
  required Widget child,
}) {
  return MaterialApp(
    home: CartScope(
      controller: cart,
      child: Scaffold(body: child),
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

  testWidgets('ADD sets quantity to 1 and becomes minus/quantity/plus', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      _wrap(
        cart: cart,
        child: const Center(
          child: AddQuantityButton(
            productId: 'p1',
            width: 80,
            height: 40,
          ),
        ),
      ),
    );

    expect(find.text('ADD'), findsOneWidget);
    await tester.tap(find.text('ADD'));
    await tester.pumpAndSettle();

    expect(find.text('ADD'), findsNothing);
    expect(find.text('−'), findsOneWidget);
    expect(find.text('1'), findsOneWidget);
    expect(find.text('+'), findsOneWidget);
    expect(cart.getQuantity('p1'), 1);
  });

  testWidgets('PLUS increments and MINUS returns to ADD', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      _wrap(
        cart: cart,
        child: const Center(
          child: AddQuantityButton(
            productId: 'p1',
            width: 80,
            height: 40,
          ),
        ),
      ),
    );

    await tester.tap(find.text('ADD'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('+'));
    await tester.pumpAndSettle();
    expect(find.text('2'), findsOneWidget);
    expect(cart.getQuantity('p1'), 2);

    await tester.tap(find.text('−'));
    await tester.pumpAndSettle();
    expect(find.text('1'), findsOneWidget);

    await tester.tap(find.text('−'));
    await tester.pumpAndSettle();
    expect(find.text('ADD'), findsOneWidget);
    expect(cart.isCartEmpty, isTrue);
  });

  testWidgets('two product buttons keep independent quantities', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      _wrap(
        cart: cart,
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            AddQuantityButton(productId: 'a', width: 80, height: 40),
            SizedBox(width: 12),
            AddQuantityButton(productId: 'b', width: 80, height: 40),
          ],
        ),
      ),
    );

    await tester.tap(find.text('ADD').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('ADD').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('+').first);
    await tester.pumpAndSettle();

    expect(cart.getQuantity('a'), 2);
    expect(cart.getQuantity('b'), 1);
    expect(find.text('2'), findsOneWidget);
    expect(find.text('1'), findsOneWidget);
  });

  testWidgets('repeated cards with same product id stay synchronized', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      _wrap(
        cart: cart,
        child: const Row(
          children: <Widget>[
            AddQuantityButton(productId: 'same', width: 80, height: 40),
            AddQuantityButton(productId: 'same', width: 80, height: 40),
          ],
        ),
      ),
    );

    await tester.tap(find.text('ADD').first);
    await tester.pumpAndSettle();

    expect(find.text('ADD'), findsNothing);
    expect(find.text('1'), findsNWidgets(2));
  });

  testWidgets('floating cart hidden when empty and visible with grammar', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: CartScope(
          controller: cart,
          child: Scaffold(
            body: ListenableBuilder(
              listenable: cart,
              builder: (BuildContext context, Widget? child) {
                return Column(
                  children: <Widget>[
                    const AddQuantityButton(
                      productId: 'p1',
                      width: 80,
                      height: 40,
                    ),
                    if (!cart.isCartEmpty)
                      FloatingViewCart(
                        subtitle: cart.itemCountLabel,
                        onTap: () {},
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );

    expect(find.byType(FloatingViewCart), findsNothing);

    await tester.tap(find.text('ADD'));
    await tester.pumpAndSettle();
    expect(find.byType(FloatingViewCart), findsOneWidget);
    expect(find.text('1 item'), findsOneWidget);

    await tester.tap(find.text('+'));
    await tester.pumpAndSettle();
    expect(find.text('2 items'), findsOneWidget);

    await tester.tap(find.text('−'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('−'));
    await tester.pumpAndSettle();
    expect(find.byType(FloatingViewCart), findsNothing);
  });

  testWidgets('parent card tap does not intercept PLUS/MINUS', (
    WidgetTester tester,
  ) async {
    var parentTaps = 0;
    await tester.pumpWidget(
      _wrap(
        cart: cart,
        child: GestureDetector(
          onTap: () => parentTaps++,
          behavior: HitTestBehavior.opaque,
          child: const SizedBox(
            width: 200,
            height: 200,
            child: Center(
              child: AddQuantityButton(
                productId: 'p1',
                width: 80,
                height: 40,
              ),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('ADD'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('+'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('−'));
    await tester.pumpAndSettle();

    expect(parentTaps, 0);
    expect(cart.getQuantity('p1'), 1);
  });

  testWidgets('quantity survives rebuild', (WidgetTester tester) async {
    await tester.pumpWidget(
      _wrap(
        cart: cart,
        child: const Center(
          child: AddQuantityButton(
            productId: 'p1',
            width: 80,
            height: 40,
          ),
        ),
      ),
    );

    await tester.tap(find.text('ADD'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('+'));
    await tester.pumpAndSettle();

    await tester.pumpWidget(
      _wrap(
        cart: cart,
        child: const Center(
          child: AddQuantityButton(
            productId: 'p1',
            width: 80,
            height: 40,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('2'), findsOneWidget);
    expect(cart.getQuantity('p1'), 2);
  });
}
