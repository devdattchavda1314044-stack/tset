import 'package:flutter/material.dart';

import 'brand_text.dart';
import 'delivery_address_text.dart';
import 'delivery_time_text.dart';

/// Delivery address column matching Figma node 98:28 ("Delivery address").
///
/// Inspected Figma Properties:
/// - Node ID: 98:28
/// - Dimensions: 231 x 60 px (hug / hug)
/// - Layout mode: Vertical (Column)
/// - Alignment: Top-left (MIN / MIN)
/// - Item spacing: 3 px
/// - Padding: 0
/// - Children: Brand (98:29), Delivery time (98:30), Address (98:31)
class DeliveryAddressSection extends StatelessWidget {
  const DeliveryAddressSection({
    super.key,
    this.brand = 'Blinkit in',
    this.deliveryTime = '8 minutes',
    this.address = 'HOME - B/h nature park, 130 manas ⌄',
  });

  final String brand;
  final String deliveryTime;
  final String address;

  static const double itemSpacing = 3.0;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BrandText(text: brand),
        const SizedBox(height: itemSpacing),
        DeliveryTimeText(text: deliveryTime),
        const SizedBox(height: itemSpacing),
        DeliveryAddressText(text: address),
      ],
    );
  }
}
