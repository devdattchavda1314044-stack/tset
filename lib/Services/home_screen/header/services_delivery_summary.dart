import 'package:flutter/material.dart';

import 'services_delivery_address_section.dart';
import 'services_profile_icon.dart';

/// Services header delivery information and profile icon bar matching the
/// Shop Category header.
///
/// Mirrors Figma node 98:27: 400 x 70 px, horizontal space-between row,
/// 13 px left/right padding, with the delivery address column and the
/// 36 x 36 px profile icon.
class ServicesDeliverySummary extends StatelessWidget {
  const ServicesDeliverySummary({
    super.key,
    this.brand = 'Blinkit in',
    this.deliveryTime = '8 minutes',
    this.address = 'HOME - B/h nature park, 130 manas ⌄',
    this.onProfileTap,
  });

  final String brand;
  final String deliveryTime;
  final String address;
  final VoidCallback? onProfileTap;

  static const double referenceHeight = 70.0;
  static const double horizontalPadding = 13.0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: referenceHeight,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: horizontalPadding),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Flexible(
              child: ServicesDeliveryAddressSection(
                brand: brand,
                deliveryTime: deliveryTime,
                address: address,
              ),
            ),
            const SizedBox(width: 12.0),
            ServicesProfileIcon(onTap: onProfileTap),
          ],
        ),
      ),
    );
  }
}
