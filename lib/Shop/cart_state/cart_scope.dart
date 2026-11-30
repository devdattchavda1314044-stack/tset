import 'package:flutter/widgets.dart';

import 'cart_controller.dart';

/// Provides a shared [CartController] to Shop Home cards and AppShell.
class CartScope extends InheritedNotifier<CartController> {
  const CartScope({
    super.key,
    required CartController controller,
    required super.child,
  }) : super(notifier: controller);

  static CartController? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<CartScope>()?.notifier;
  }

  /// Reads the controller **without** subscribing the caller to cart changes.
  ///
  /// Use this in widgets that already rebuild explicitly through a
  /// [ListenableBuilder]/[AnimatedBuilder] or that only need the controller
  /// inside callbacks. [maybeOf] registers an [InheritedNotifier] dependency,
  /// which rebuilds the caller on every quantity change — for product cards
  /// and ADD buttons that is pure fan-out.
  static CartController? read(BuildContext context) {
    return context.getInheritedWidgetOfExactType<CartScope>()?.notifier;
  }

  static CartController of(BuildContext context) {
    final CartController? controller = maybeOf(context);
    assert(controller != null, 'CartScope not found in widget tree');
    return controller!;
  }
}
