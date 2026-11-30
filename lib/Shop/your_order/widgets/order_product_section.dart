import 'package:flutter/material.dart';

import '../models/order_model.dart';

/// Middle section of the Order History card.
///
/// Features thin horizontal dividers above and below, containing one or more
/// product thumbnails inside light-colored rounded squares.
class OrderProductSection extends StatelessWidget {
  const OrderProductSection({
    super.key,
    required this.products,
  });

  final List<OrderProductItem> products;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        // Thin top divider
        const Divider(
          height: 1.0,
          thickness: 1.0,
          color: Color(0xFFF3F4F6),
        ),
        // Product thumbnails
        Padding(
          padding: const EdgeInsets.fromLTRB(16.0, 14.0, 16.0, 14.0),
          child: Row(
            children: products.map((OrderProductItem item) {
              return Padding(
                padding: const EdgeInsets.only(right: 10.0),
                child: Container(
                  width: 64.0,
                  height: 64.0,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(12.0),
                    border: Border.all(
                      color: const Color(0xFFF1F5F9),
                      width: 1.0,
                    ),
                  ),
                  padding: const EdgeInsets.all(6.0),
                  child: Center(
                    child: Image.asset(
                      item.thumbnailAsset,
                      fit: BoxFit.contain,
                      errorBuilder: (BuildContext context, Object error,
                          StackTrace? stackTrace) {
                        return const Icon(
                          Icons.shopping_bag_outlined,
                          size: 28.0,
                          color: Color(0xFF9CA3AF),
                        );
                      },
                    ),
                  ),
                ),
              );
            }).toList(growable: false),
          ),
        ),
        // Thin bottom divider
        const Divider(
          height: 1.0,
          thickness: 1.0,
          color: Color(0xFFF3F4F6),
        ),
      ],
    );
  }
}
