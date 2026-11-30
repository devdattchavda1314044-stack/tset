import 'package:flutter/material.dart';

import 'services_brand_text.dart';
import 'services_delivery_address_text.dart';
import 'services_delivery_time_text.dart';

/// Services header delivery address column matching the Shop Category header.
///
/// Mirrors Figma node 98:28: a vertical column with 3 px item spacing and
/// top-left alignment containing the brand, delivery time and address lines.
class ServicesDeliveryAddressSection extends StatelessWidget {
  const ServicesDeliveryAddressSection({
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
        ServicesBrandText(text: brand),
        const SizedBox(height: itemSpacing),
        ServicesDeliveryTimeText(text: deliveryTime),
        const SizedBox(height: itemSpacing),
        ServicesDeliveryAddressText(text: address),
      ],
    );
  }
}
