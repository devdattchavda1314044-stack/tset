import 'package:flutter/widgets.dart';

class ProductDetailsVisibility extends InheritedNotifier<ValueNotifier<bool>> {
  const ProductDetailsVisibility({
    super.key,
    required ValueNotifier<bool> controller,
    required super.child,
  }) : super(notifier: controller);

  static ValueNotifier<bool>? maybeOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<ProductDetailsVisibility>()
        ?.notifier;
  }
}
