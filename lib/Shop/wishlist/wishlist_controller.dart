import 'package:flutter/foundation.dart';

/// Single in-memory wishlist state shared by the Product List and Wishlist
/// screens. Mirrors the existing [CartController] pattern so there is only
/// one source of truth for wishlisted product ids.
class WishlistController extends ChangeNotifier {
  final Set<String> _ids = <String>{};

  Set<String> get ids => Set<String>.unmodifiable(_ids);

  int get count => _ids.length;

  bool get isEmpty => _ids.isEmpty;

  bool isWishlisted(String productId) => _ids.contains(productId);

  void add(String productId) {
    if (productId.isEmpty || !_ids.add(productId)) return;
    notifyListeners();
  }

  void remove(String productId) {
    if (!_ids.remove(productId)) return;
    notifyListeners();
  }

  void toggle(String productId, {bool? wishlisted}) {
    if (productId.isEmpty) return;
    final bool next = wishlisted ?? !_ids.contains(productId);
    if (next) {
      add(productId);
    } else {
      remove(productId);
    }
  }
}
