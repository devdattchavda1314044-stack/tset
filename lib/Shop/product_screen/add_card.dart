import 'package:flutter/material.dart';

import '../cart_state/cart_controller.dart';
import '../cart_state/cart_scope.dart';

class AddCard extends StatefulWidget {
  const AddCard({
    super.key,
    required this.scale,
    this.onAdd,
    this.productId,
    this.productName,
    this.price,
    this.mrp,
    this.thumbnailAsset,
    this.unit,
  });

  final double scale;
  final VoidCallback? onAdd;
  final String? productId;
  final String? productName;
  final String? price;
  final String? mrp;
  final String? thumbnailAsset;
  final String? unit;

  /// Height of the action bar at the 1080 px reference width.
  static const double barHeight = 187.59;

  @override
  State<AddCard> createState() => _AddCardState();
}

class _AddCardState extends State<AddCard> {
  int _localQuantity = 0;

  static const double _barHeight = AddCard.barHeight;
  static const Color _barFill = Color(0xFFFFFFFF);
  static const Color _priceColor = Color(0xFF333333);
  static const Color _mutedColor = Color(0xFF566079);
  static const Color _greenButton = Color(0xFF2D860D);
  static const Color _buttonText = Color(0xFFFFFFFF);
  static const double _buttonRadius = 23.65;

  double s(double v) => v * widget.scale;

  String get _effectiveProductId =>
      widget.productId ?? 'parax_halloween_lantern';
  String get _effectiveName =>
      widget.productName ??
      'Yellow Halloween Jack-o\'-Lantern LED Trick Toy - Parax';
  String get _effectivePrice => widget.price ?? '₹109';
  String get _effectiveMrp => widget.mrp ?? '₹249';
  String get _effectiveThumb =>
      widget.thumbnailAsset ??
      'assets/shop/product_screen/product_main_photo.png';
  String get _effectiveUnit => widget.unit ?? '1 unit';

  int _getQuantity(CartController? cart) {
    if (cart != null) {
      return cart.getQuantity(_effectiveProductId);
    }
    return _localQuantity;
  }

  void _onIncrement(CartController? cart) {
    if (cart != null) {
      cart.addProduct(
        _effectiveProductId,
        name: _effectiveName,
        price: _effectivePrice,
        mrp: _effectiveMrp,
        thumbnailAsset: _effectiveThumb,
        unit: _effectiveUnit,
      );
    } else {
      setState(() {
        _localQuantity++;
      });
    }
    widget.onAdd?.call();
  }

  void _onDecrement(CartController? cart) {
    if (cart != null) {
      cart.decrementQuantity(_effectiveProductId);
    } else {
      setState(() {
        if (_localQuantity > 0) _localQuantity--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final CartController? cart = CartScope.maybeOf(context);
    final int quantity = _getQuantity(cart);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: _barFill,
        boxShadow: [
          BoxShadow(
            color: const Color(0x0F000000),
            blurRadius: s(15.77),
            offset: Offset(0, s(-5.91)),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          width: s(1080),
          height: s(_barHeight),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(left: s(31.53)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _effectiveUnit,
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w600,
                          fontSize: s(33.5),
                          height: 1.3,
                          color: _priceColor,
                        ),
                      ),
                      SizedBox(height: s(5)),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            _buildPriceText(_effectivePrice),
                            SizedBox(width: s(10.0)),
                            Text(
                              'MRP',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w500,
                                fontSize: s(28.0),
                                height: 1.3,
                                color: _mutedColor,
                              ),
                            ),
                            SizedBox(width: s(8.0)),
                            Text(
                              _effectiveMrp,
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w500,
                                fontSize: s(28.0),
                                color: _mutedColor,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: s(4)),
                      Text(
                        'Inclusive of all taxes',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400,
                          fontSize: s(28.0),
                          height: 1.3,
                          color: _mutedColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(right: s(29.56)),
                child: Container(
                  width: s(335.04),
                  height: s(124.16),
                  decoration: BoxDecoration(
                    color: _greenButton,
                    borderRadius: BorderRadius.circular(s(_buttonRadius)),
                  ),
                  child: quantity == 0
                      ? GestureDetector(
                          onTap: () => _onIncrement(cart),
                          behavior: HitTestBehavior.opaque,
                          child: Center(
                            child: Text(
                              'Add to cart',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w700,
                                fontSize: s(35.0),
                                color: _buttonText,
                              ),
                            ),
                          ),
                        )
                      : Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () => _onDecrement(cart),
                                behavior: HitTestBehavior.opaque,
                                child: Container(
                                  height: double.infinity,
                                  alignment: Alignment.center,
                                  child: Icon(
                                    Icons.remove_rounded,
                                    size: s(36.0),
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: s(12.0),
                              ),
                              child: Text(
                                '$quantity',
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontWeight: FontWeight.w700,
                                  fontSize: s(36.0),
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            Expanded(
                              child: GestureDetector(
                                onTap: () => _onIncrement(cart),
                                behavior: HitTestBehavior.opaque,
                                child: Container(
                                  height: double.infinity,
                                  alignment: Alignment.center,
                                  child: Icon(
                                    Icons.add_rounded,
                                    size: s(36.0),
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPriceText(String amount) {
    return Text(
      amount,
      style: TextStyle(
        fontFamily: 'Inter',
        fontWeight: FontWeight.w700,
        fontSize: s(46.0),
        height: 1.2,
        color: _priceColor,
      ),
    );
  }
}
