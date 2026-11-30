import 'package:flutter/widgets.dart';

import 'wishlist_controller.dart';

/// Provides the shared [WishlistController] below the AppShell, matching the
/// existing [CartScope] pattern used for cart state.
class WishlistScope extends InheritedNotifier<WishlistController> {
  const WishlistScope({
    super.key,
    required WishlistController controller,
    required super.child,
  }) : super(notifier: controller);

  static WishlistController? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<WishlistScope>()?.notifier;
  }

  /// Reads the controller without subscribing the caller to wishlist changes.
  /// See [CartScope.read] for the rationale.
  static WishlistController? read(BuildContext context) {
    return context.getInheritedWidgetOfExactType<WishlistScope>()?.notifier;
  }

  static WishlistController of(BuildContext context) {
    final WishlistController? controller = maybeOf(context);
    assert(controller != null, 'WishlistScope not found in widget tree');
    return controller!;
  }
}
