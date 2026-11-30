import 'package:flutter_test/flutter_test.dart';
import 'package:main_user_app/Shop/cart_state/cart_controller.dart';

void main() {
  group('CartController', () {
    late CartController cart;

    setUp(() {
      cart = CartController();
    });

    tearDown(() {
      cart.dispose();
    });

    test('empty cart initially', () {
      expect(cart.isCartEmpty, isTrue);
      expect(cart.totalQuantity, 0);
      expect(cart.totalDistinctProducts, 0);
      expect(cart.getQuantity('a'), 0);
      expect(cart.itemCountLabel, '0 items');
    });

    test('addProduct sets quantity to 1 and updates totals', () {
      cart.addProduct('a', thumbnailAsset: 'assets/a.png');
      expect(cart.getQuantity('a'), 1);
      expect(cart.totalQuantity, 1);
      expect(cart.totalDistinctProducts, 1);
      expect(cart.isCartEmpty, isFalse);
      expect(cart.itemCountLabel, '1 item');
      expect(cart.latestThumbnailAsset, 'assets/a.png');
    });

    test('incrementQuantity increases only that product', () {
      cart.addProduct('a');
      cart.addProduct('b');
      cart.incrementQuantity('a');
      expect(cart.getQuantity('a'), 2);
      expect(cart.getQuantity('b'), 1);
      expect(cart.totalQuantity, 3);
      expect(cart.itemCountLabel, '3 items');
    });

    test('decrementQuantity never goes negative and removes at zero', () {
      cart.addProduct('a');
      cart.incrementQuantity('a');
      cart.decrementQuantity('a');
      expect(cart.getQuantity('a'), 1);
      cart.decrementQuantity('a');
      expect(cart.getQuantity('a'), 0);
      expect(cart.isCartEmpty, isTrue);
      cart.decrementQuantity('a');
      expect(cart.getQuantity('a'), 0);
    });

    test('cart stays visible when another product remains', () {
      cart.addProduct('a');
      cart.addProduct('b');
      cart.decrementQuantity('a');
      expect(cart.isCartEmpty, isFalse);
      expect(cart.totalQuantity, 1);
      expect(cart.getQuantity('b'), 1);
    });

    test('two products maintain independent quantities', () {
      cart.addProduct('a');
      cart.addProduct('b');
      cart.incrementQuantity('a');
      cart.incrementQuantity('a');
      cart.incrementQuantity('b');
      expect(cart.getQuantity('a'), 3);
      expect(cart.getQuantity('b'), 2);
      expect(cart.totalQuantity, 5);
    });

    test('latest thumbnail prefers most recently added product', () {
      cart.addProduct('a', thumbnailAsset: 'assets/a.png');
      cart.addProduct('b', thumbnailAsset: 'assets/b.png');
      expect(cart.latestThumbnailAsset, 'assets/b.png');
      cart.decrementQuantity('b');
      expect(cart.latestThumbnailAsset, 'assets/a.png');
    });
  });
}
