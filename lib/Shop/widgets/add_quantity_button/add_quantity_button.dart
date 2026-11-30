import 'package:flutter/material.dart';

import '../../cart_state/cart_controller.dart';
import '../../cart_state/cart_scope.dart';

/// Shared ADD / − quantity + control used by Shop Home product cards.
///
/// Preserves the caller's button geometry. When [quantity] is 0 (or driven by
/// [CartScope]), shows ADD; otherwise shows minus, quantity, and plus.
class AddQuantityButton extends StatelessWidget {
  const AddQuantityButton({
    super.key,
    required this.productId,
    this.thumbnailAsset,
    this.productName,
    this.productPrice,
    this.productMrp,
    this.productUnit,
    this.width,
    this.height,
    this.borderColor = const Color(0xFF328617),
    this.textColor = const Color(0xFF328617),
    this.backgroundColor = Colors.white,
    this.borderWidth = 1,
    this.borderRadius = 8,
    this.fontFamily = 'Inter',
    this.fontSize = 12,
    this.fontWeight = FontWeight.w700,
    this.lineHeight,
    this.optionsCount,
    this.optionsFontSize,
    this.optionsLineHeight,
    this.addLabelTopInset,
    this.optionsTopInset,
    this.optionsHeight,
    this.optionsHorizontalInset = 3,
    this.optionsTint = const Color(0xFFEAFFEE),
    this.optionsTextColor = const Color(0xFF596477),
    this.optionsRadius = 19,
    this.optionsText,
    this.onAddTap,
    this.controller,
  });

  final String productId;
  final String? thumbnailAsset;
  final String? productName;
  final String? productPrice;
  final String? productMrp;
  final String? productUnit;
  final double? width;
  final double? height;
  final Color borderColor;
  final Color textColor;
  final Color backgroundColor;
  final double borderWidth;
  final double borderRadius;
  final String fontFamily;
  final double fontSize;
  final FontWeight fontWeight;
  final double? lineHeight;
  final int? optionsCount;
  final double? optionsFontSize;
  final double? optionsLineHeight;
  final double? addLabelTopInset;
  final double? optionsTopInset;
  final double? optionsHeight;
  final double optionsHorizontalInset;
  final Color optionsTint;
  final Color optionsTextColor;
  final double optionsRadius;
  final String? optionsText;
  final VoidCallback? onAddTap;
  final CartController? controller;

  @override
  Widget build(BuildContext context) {
    final CartController? cart = controller ?? CartScope.read(context);
    if (cart == null) {
      return _buildShell(
        quantity: 0,
        onAdd: onAddTap,
        onIncrement: null,
        onDecrement: null,
      );
    }
    return ValueListenableBuilder<int>(
      valueListenable: cart.quantityListenable(productId),
      builder: (BuildContext context, int cartQuantity, Widget? child) {
        return _buildShell(
          quantity: cartQuantity,
          onAdd: () {
            cart.addProduct(
              productId,
              thumbnailAsset: thumbnailAsset,
              name: productName,
              price: productPrice,
              mrp: productMrp,
              unit: productUnit,
            );
            onAddTap?.call();
          },
          onIncrement: () => cart.incrementQuantity(
            productId,
            thumbnailAsset: thumbnailAsset,
            name: productName,
            price: productPrice,
            mrp: productMrp,
            unit: productUnit,
          ),
          onDecrement: () => cart.decrementQuantity(productId),
        );
      },
    );
  }

  Widget _buildShell({
    required int quantity,
    required VoidCallback? onAdd,
    required VoidCallback? onIncrement,
    required VoidCallback? onDecrement,
  }) {
    final bool showQuantity = quantity > 0;
    final String? resolvedOptions =
        optionsText ?? (optionsCount != null ? '$optionsCount options' : null);
    final bool showOptions = !showQuantity && resolvedOptions != null;

    final Widget buttonBox = Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: borderColor, width: borderWidth),
      ),
      clipBehavior: Clip.hardEdge,
      child: showQuantity
          ? _QuantityControls(
              quantity: quantity,
              textColor: textColor,
              fontFamily: fontFamily,
              fontSize: fontSize,
              fontWeight: fontWeight,
              lineHeight: lineHeight,
              onIncrement: onIncrement,
              onDecrement: onDecrement,
            )
          : _AddContent(
              textColor: textColor,
              fontFamily: fontFamily,
              fontSize: fontSize,
              fontWeight: fontWeight,
              lineHeight: lineHeight,
              optionsText: showOptions ? resolvedOptions : null,
              optionsFontSize: optionsFontSize ?? (fontSize * 0.67),
              optionsLineHeight: optionsLineHeight,
              addLabelTopInset: addLabelTopInset,
              optionsTopInset: optionsTopInset,
              optionsHeight: optionsHeight,
              optionsHorizontalInset: optionsHorizontalInset,
              optionsTint: optionsTint,
              optionsTextColor: optionsTextColor,
              optionsRadius: optionsRadius,
              onAdd: onAdd,
            ),
    );

    if (!showQuantity && onAdd != null) {
      return GestureDetector(
        onTap: onAdd,
        behavior: HitTestBehavior.opaque,
        child: buttonBox,
      );
    }
    return buttonBox;
  }
}

class _AddContent extends StatelessWidget {
  const _AddContent({
    required this.textColor,
    required this.fontFamily,
    required this.fontSize,
    required this.fontWeight,
    required this.lineHeight,
    required this.optionsText,
    required this.optionsFontSize,
    required this.optionsLineHeight,
    required this.addLabelTopInset,
    required this.optionsTopInset,
    required this.optionsHeight,
    required this.optionsHorizontalInset,
    required this.optionsTint,
    required this.optionsTextColor,
    required this.optionsRadius,
    required this.onAdd,
  });

  final Color textColor;
  final String fontFamily;
  final double fontSize;
  final FontWeight fontWeight;
  final double? lineHeight;
  final String? optionsText;
  final double optionsFontSize;
  final double? optionsLineHeight;
  final double? addLabelTopInset;
  final double? optionsTopInset;
  final double? optionsHeight;
  final double optionsHorizontalInset;
  final Color optionsTint;
  final Color optionsTextColor;
  final double optionsRadius;
  final VoidCallback? onAdd;

  @override
  Widget build(BuildContext context) {
    final TextStyle addStyle = TextStyle(
      fontFamily: fontFamily,
      fontSize: fontSize,
      fontWeight: fontWeight,
      height: lineHeight == null ? null : lineHeight! / fontSize,
      color: textColor,
    );

    if (optionsText == null && addLabelTopInset == null && optionsTopInset == null) {
      return GestureDetector(
        onTap: onAdd,
        behavior: HitTestBehavior.opaque,
        child: Center(
          child: Text('ADD', style: addStyle),
        ),
      );
    }

    return GestureDetector(
      onTap: onAdd,
      behavior: HitTestBehavior.opaque,
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          if (addLabelTopInset != null)
            Positioned(
              left: 0,
              right: 0,
              top: addLabelTopInset,
              child: Text(
                'ADD',
                textAlign: TextAlign.center,
                style: addStyle,
              ),
            )
          else if (optionsTopInset != null)
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              height: optionsTopInset,
              child: Center(
                child: Text(
                  'ADD',
                  style: addStyle,
                ),
              ),
            )
          else
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Text('ADD', style: addStyle),
                  if (optionsText != null) ...<Widget>[
                    const SizedBox(height: 1),
                    Text(
                      optionsText!,
                      maxLines: 1,
                      softWrap: false,
                      style: TextStyle(
                        fontFamily: fontFamily,
                        fontSize: optionsFontSize,
                        fontWeight: FontWeight.w400,
                        height: optionsLineHeight == null
                            ? null
                            : optionsLineHeight! / optionsFontSize,
                        color: textColor,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          if (optionsText != null &&
              optionsTopInset != null &&
              optionsHeight != null)
            Positioned(
              left: optionsHorizontalInset,
              right: optionsHorizontalInset,
              top: optionsTopInset,
              height: optionsHeight,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: optionsTint,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(optionsRadius),
                    bottomRight: Radius.circular(optionsRadius),
                  ),
                ),
                child: Center(
                  child: Text(
                    optionsText!,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: fontFamily,
                      fontSize: optionsFontSize,
                      fontWeight: FontWeight.w400,
                      color: optionsTextColor,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _QuantityControls extends StatelessWidget {
  const _QuantityControls({
    required this.quantity,
    required this.textColor,
    required this.fontFamily,
    required this.fontSize,
    required this.fontWeight,
    required this.lineHeight,
    required this.onIncrement,
    required this.onDecrement,
  });

  final int quantity;
  final Color textColor;
  final String fontFamily;
  final double fontSize;
  final FontWeight fontWeight;
  final double? lineHeight;
  final VoidCallback? onIncrement;
  final VoidCallback? onDecrement;

  @override
  Widget build(BuildContext context) {
    final TextStyle style = TextStyle(
      fontFamily: fontFamily,
      fontSize: fontSize,
      fontWeight: fontWeight,
      height: lineHeight == null ? null : lineHeight! / fontSize,
      color: textColor,
    );

    return Row(
      children: <Widget>[
        Expanded(
          child: GestureDetector(
            onTap: onDecrement,
            behavior: HitTestBehavior.opaque,
            child: Center(
              child: Text('−', style: style),
            ),
          ),
        ),
        Expanded(
          child: Center(
            child: Text('$quantity', style: style),
          ),
        ),
        Expanded(
          child: GestureDetector(
            onTap: onIncrement,
            behavior: HitTestBehavior.opaque,
            child: Center(
              child: Text('+', style: style),
            ),
          ),
        ),
      ],
    );
  }
}
