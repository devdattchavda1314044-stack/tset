import 'package:flutter/foundation.dart';

import 'cart_line_item.dart';

/// In-memory cart quantity state shared by Shop Home product cards and the
/// Floating View Cart overlay.
class CartController extends ChangeNotifier {
  final Map<String, CartLineItem> _lines = <String, CartLineItem>{};
  final List<String> _recency = <String>[];

  /// One notifier per product id, so an ADD/quantity button rebuilds only
  /// when *its own* product changes instead of on every cart mutation.
  final Map<String, ValueNotifier<int>> _quantityNotifiers =
      <String, ValueNotifier<int>>{};

  /// Quantity of [productId] as a listenable scoped to that product only.
  ValueListenable<int> quantityListenable(String productId) {
    return _quantityNotifiers.putIfAbsent(
      productId,
      () => ValueNotifier<int>(_lines[productId]?.quantity ?? 0),
    );
  }

  void _publishQuantity(String productId) {
    final ValueNotifier<int>? notifier = _quantityNotifiers[productId];
    if (notifier != null) {
      notifier.value = _lines[productId]?.quantity ?? 0;
    }
  }

  @override
  void dispose() {
    for (final ValueNotifier<int> notifier in _quantityNotifiers.values) {
      notifier.dispose();
    }
    _quantityNotifiers.clear();
    super.dispose();
  }

  Map<String, int> get quantities => Map<String, int>.unmodifiable(
        <String, int>{
          for (final MapEntry<String, CartLineItem> entry in _lines.entries)
            entry.key: entry.value.quantity,
        },
      );

  List<CartLineItem> get items => List<CartLineItem>.unmodifiable(
        _recency
            .where(_lines.containsKey)
            .map((String id) => _lines[id]!)
            .toList(growable: false),
      );

  int getQuantity(String productId) => _lines[productId]?.quantity ?? 0;

  CartLineItem? lineFor(String productId) => _lines[productId];

  int get totalQuantity {
    var total = 0;
    for (final CartLineItem line in _lines.values) {
      total += line.quantity;
    }
    return total;
  }

  int get totalDistinctProducts => _lines.length;

  bool get isCartEmpty => _lines.isEmpty;

  String get itemCountLabel {
    final int total = totalQuantity;
    return total == 1 ? '1 item' : '$total items';
  }

  /// Thumbnail of the most recently added/updated active product, if known.
  String? get latestThumbnailAsset {
    for (int i = _recency.length - 1; i >= 0; i--) {
      final String id = _recency[i];
      final CartLineItem? line = _lines[id];
      if (line != null &&
          line.quantity > 0 &&
          line.thumbnailAsset != null &&
          line.thumbnailAsset!.isNotEmpty) {
        return line.thumbnailAsset;
      }
    }
    return null;
  }

  void addProduct(
    String productId, {
    String? thumbnailAsset,
    String? name,
    String? price,
    String? mrp,
    String? unit,
  }) {
    if (productId.isEmpty) {
      return;
    }
    final CartLineItem? current = _lines[productId];
    if (current != null && current.quantity > 0) {
      incrementQuantity(
        productId,
        thumbnailAsset: thumbnailAsset,
        name: name,
        price: price,
        mrp: mrp,
        unit: unit,
      );
      return;
    }
    _lines[productId] = CartLineItem(
      productId: productId,
      quantity: 1,
      thumbnailAsset: thumbnailAsset,
      name: name,
      price: price,
      mrp: mrp,
      unit: unit,
    );
    _touchRecency(productId);
    _publishQuantity(productId);
    notifyListeners();
  }

  void incrementQuantity(
    String productId, {
    String? thumbnailAsset,
    String? name,
    String? price,
    String? mrp,
    String? unit,
  }) {
    if (productId.isEmpty) {
      return;
    }
    final CartLineItem? current = _lines[productId];
    if (current == null || current.quantity <= 0) {
      _lines[productId] = CartLineItem(
        productId: productId,
        quantity: 1,
        thumbnailAsset: thumbnailAsset,
        name: name,
        price: price,
        mrp: mrp,
        unit: unit,
      );
    } else {
      _lines[productId] = current.copyWith(
        quantity: current.quantity + 1,
        thumbnailAsset: thumbnailAsset ?? current.thumbnailAsset,
        name: name ?? current.name,
        price: price ?? current.price,
        mrp: mrp ?? current.mrp,
        unit: unit ?? current.unit,
      );
    }
    _touchRecency(productId);
    _publishQuantity(productId);
    notifyListeners();
  }

  void decrementQuantity(String productId) {
    if (productId.isEmpty) {
      return;
    }
    final CartLineItem? current = _lines[productId];
    if (current == null || current.quantity <= 0) {
      return;
    }
    if (current.quantity == 1) {
      _lines.remove(productId);
      _recency.remove(productId);
    } else {
      _lines[productId] = current.copyWith(quantity: current.quantity - 1);
    }
    _publishQuantity(productId);
    notifyListeners();
  }

  void _touchRecency(String productId) {
    _recency.remove(productId);
    _recency.add(productId);
  }
}
