import 'package:flutter/material.dart';

import '../cart_controller.dart';
import '../data/cart_tokens.dart';
import '../models/cart_line_item.dart';
import '../widgets/cart_quantity_control.dart';
import '../widgets/cart_section_card.dart';

class CartItemsSection extends StatelessWidget {
  const CartItemsSection({
    super.key,
    required this.scale,
    required this.cart,
  });

  final double scale;
  final CartController cart;

  @override
  Widget build(BuildContext context) {
    final List<CartLineItem> items = cart.items;
    final int count = items.length;
    final double rowsHeight = count == 0 ? 220.0 : (276.0 * count) - 2;
    final double height = 154 + rowsHeight;

    return CartSectionCard(
      scale: scale,
      height: height,
      child: Column(
        children: <Widget>[
          SizedBox(
            height: 154 * scale,
            child: Stack(
              children: <Widget>[
                Positioned(
                  left: 33 * scale,
                  top: 34 * scale,
                  child: Container(
                    width: 90 * scale,
                    height: 88 * scale,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF7F8FC),
                      borderRadius: BorderRadius.circular(24 * scale),
                    ),
                    alignment: Alignment.center,
                    child: Icon(
                      Icons.access_time_filled_rounded,
                      color: const Color(0xFFA77818),
                      size: 40 * scale,
                    ),
                  ),
                ),
                Positioned(
                  left: 157 * scale,
                  top: 36 * scale,
                  child: Text(
                    'Delivery in 22 minutes',
                    style: CartTokens.textStyle(
                      size: 36,
                      weight: FontWeight.w800,
                      color: CartTokens.text,
                      heightPx: 51.2,
                      scale: scale,
                    ),
                  ),
                ),
                Positioned(
                  left: 157 * scale,
                  top: 92 * scale,
                  child: Text(
                    count == 1
                        ? 'Shipment of 1 item'
                        : 'Shipment of $count items',
                    style: CartTokens.textStyle(
                      size: 26,
                      weight: FontWeight.w400,
                      color: CartTokens.muted,
                      heightPx: 33.28,
                      scale: scale,
                    ),
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  top: 154 * scale - 2 * scale,
                  child: Container(height: 2 * scale, color: CartTokens.divider),
                ),
              ],
            ),
          ),
          if (items.isEmpty)
            SizedBox(
              height: 220 * scale,
              child: Center(
                child: Text(
                  'Your cart is empty',
                  style: CartTokens.textStyle(
                    size: 28,
                    weight: FontWeight.w500,
                    color: CartTokens.muted,
                    heightPx: 36,
                    scale: scale,
                  ),
                ),
              ),
            )
          else
            for (int i = 0; i < items.length; i++) ...<Widget>[
              _CartItemRow(
                scale: scale,
                item: items[i],
                cart: cart,
              ),
              if (i != items.length - 1)
                Container(height: 2 * scale, color: CartTokens.divider),
            ],
        ],
      ),
    );
  }
}

class _CartItemRow extends StatelessWidget {
  const _CartItemRow({
    required this.scale,
    required this.item,
    required this.cart,
  });

  final double scale;
  final CartLineItem item;
  final CartController cart;

  @override
  Widget build(BuildContext context) {
    final String name = (item.name ?? 'Product').replaceAll('\n', ' ');
    final String? unit = item.unit;
    final String? price = item.price;
    final String? mrp = item.mrp;
    final String image = item.thumbnailAsset ??
        'assets/shop/product_list/products/product_1.png';

    return SizedBox(
      height: 274 * scale,
      child: Stack(
        children: <Widget>[
          Positioned(
            left: 33 * scale,
            top: 36 * scale,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(36 * scale),
              child: Image.asset(
                image,
                width: 208 * scale,
                height: 208 * scale,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  width: 208 * scale,
                  height: 208 * scale,
                  color: const Color(0xFFF0F0F2),
                ),
              ),
            ),
          ),
          Positioned(
            left: 275 * scale,
            top: 70 * scale,
            width: 490 * scale,
            child: Text(
              name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: CartTokens.textStyle(
                size: 28,
                weight: FontWeight.w600,
                color: CartTokens.text,
                heightPx: 40,
                scale: scale,
              ),
            ),
          ),
          if (unit != null && unit.isNotEmpty)
            Positioned(
              left: 275 * scale,
              top: 152 * scale,
              child: Text(
                unit.replaceAll('\n', ' '),
                style: CartTokens.textStyle(
                  size: 28,
                  weight: FontWeight.w400,
                  color: CartTokens.muted,
                  heightPx: 35.84,
                  scale: scale,
                ),
              ),
            ),
          Positioned(
            left: 275 * scale,
            top: 186 * scale,
            child: Text(
              'Move to wishlist',
              style: CartTokens.textStyle(
                size: 26,
                weight: FontWeight.w500,
                color: CartTokens.muted,
                heightPx: 34.56,
                scale: scale,
              ),
            ),
          ),
          Positioned(
            left: 814 * scale,
            top: 70 * scale,
            child: CartQuantityControl(
              quantity: item.quantity,
              scale: scale,
              onIncrement: () => cart.incrementQuantity(
                item.productId,
                thumbnailAsset: item.thumbnailAsset,
                name: item.name,
                price: item.price,
                mrp: item.mrp,
                unit: item.unit,
              ),
              onDecrement: () => cart.decrementQuantity(item.productId),
            ),
          ),
          if (mrp != null)
            Positioned(
              right: 33 * scale + ((price?.length ?? 0) > 0 ? 90 : 0) * scale,
              top: 172 * scale,
              child: Text(
                mrp,
                style: CartTokens.textStyle(
                  size: 26,
                  weight: FontWeight.w400,
                  color: CartTokens.muted,
                  heightPx: 33.28,
                  scale: scale,
                ).copyWith(decoration: TextDecoration.lineThrough),
              ),
            ),
          if (price != null)
            Positioned(
              right: 33 * scale,
              top: 172 * scale,
              child: Text(
                price,
                style: CartTokens.textStyle(
                  size: 28,
                  weight: FontWeight.w700,
                  color: CartTokens.text,
                  heightPx: 35.84,
                  scale: scale,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
