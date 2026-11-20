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

  static CartController of(BuildContext context) {
    final CartController? controller = maybeOf(context);
    assert(controller != null, 'CartScope not found in widget tree');
    return controller!;
  }
}
