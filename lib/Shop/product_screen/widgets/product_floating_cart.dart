import 'package:flutter/material.dart';

import '../../cart/cart_screen.dart';
import '../../cart_state/cart_controller.dart';
import '../../cart_state/cart_scope.dart';
import '../../widgets/floating_view_cart/floating_view_cart.dart';

/// Canonical shared floating View Cart button.
///
/// Used by every screen that shows the floating cart overlay. Reads the
/// shared [CartController] via [CartScope] and rebuilds when cart contents
/// change. Only one instance should be visible at a time; callers must
/// ensure no duplicate floating cart is mounted alongside this one.
///
/// The [bottomOffset] may change on every frame (e.g. animated with the
/// bottom navigation bar). When it does, [didUpdateWidget] notifies the
/// state so the position updates without rebuilding unrelated widgets.
class ProductFloatingCart extends StatefulWidget {
  const ProductFloatingCart({
    super.key,
    required this.bottomOffset,
    this.onTap,
    this.shine = false,
  });

  /// Distance from the bottom of the screen to the bottom edge of the cart.
  final double bottomOffset;

  /// Optional tap override. When omitted, opens the canonical Cart Screen.
  final VoidCallback? onTap;

  /// Enables a subtle animated shine sweeping across the bar surface.
  final bool shine;

  @override
  State<ProductFloatingCart> createState() => _ProductFloatingCartState();
}

class _ProductFloatingCartState extends State<ProductFloatingCart> {
  static const String _fallbackThumbnail =
      'assets/shop/product_list/products/product_1.png';

  bool _opening = false;

  @override
  Widget build(BuildContext context) {
    final CartController? cart = CartScope.read(context);
    if (cart == null) {
      return const Positioned(
        left: 0,
        right: 0,
        bottom: 0,
        child: SizedBox.shrink(),
      );
    }

    return AnimatedBuilder(
      animation: cart,
      builder: (BuildContext context, Widget? child) {
        if (cart.isCartEmpty) {
          return const Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: SizedBox.shrink(),
          );
        }

        return Positioned(
          left: 0,
          right: 0,
          bottom: widget.bottomOffset,
          child: Center(
            child: FloatingViewCart(
              shine: widget.shine,
              subtitle: cart.itemCountLabel,
              thumbnailAsset: cart.latestThumbnailAsset ?? _fallbackThumbnail,
              onTap: widget.onTap ?? () => _openCart(context),
            ),
          ),
        );
      },
    );
  }

  void _openCart(BuildContext context) {
    if (_opening) return;
    _opening = true;
    openCartScreen<void>(context).whenComplete(() => _opening = false);
  }
}
