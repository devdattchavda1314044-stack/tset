import 'package:flutter/material.dart';

import '../sdui/media_ref.dart';
import 'delivery_address_section.dart';
import 'profile_icon.dart';

/// Top delivery information and profile icon bar matching Figma node 98:27 ("Delivery summary").
///
/// Inspected Figma Properties:
/// - Node ID: 98:27
/// - Reference Dimensions: 400 x 70 px (fill / fixed)
/// - Layout mode: Horizontal (Row)
/// - Primary axis alignment: SPACE_BETWEEN
/// - Counter axis alignment: CENTER
/// - Padding: Left 13 px, Right 13 px, Top 0, Bottom 0
/// - Children:
///     1. Delivery address frame (98:28) -> Brand, Delivery time, Address
///     2. Account actions (98:32) / Profile (98:33) -> 36 x 36 px circle icon
class DeliverySummary extends StatelessWidget {
  const DeliverySummary({
    super.key,
    this.brand = 'Blinkit in',
    this.deliveryTime = '8 minutes',
    this.address = 'HOME - B/h nature park, 130 manas ⌄',
    this.onProfileTap,
    this.profileIcon,
  });

  final String brand;
  final String deliveryTime;
  final String address;
  final VoidCallback? onProfileTap;

  /// Server-driven profile icon (Step 3); null renders the bundled export.
  final MediaRef? profileIcon;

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
              child: DeliveryAddressSection(
                brand: brand,
                deliveryTime: deliveryTime,
                address: address,
              ),
            ),
            const SizedBox(width: 12.0),
            ProfileIcon(onTap: onProfileTap, media: profileIcon),
          ],
        ),
      ),
    );
  }
}
