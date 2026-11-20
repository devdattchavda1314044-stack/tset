import 'package:flutter/material.dart';

import 'zomato_voucher_card.dart';

/// Zomato vouchers section displaying two voucher cards.
///
/// Source of truth: Figma file `sub-part`, page `Page 1`, frame `2:4`
/// ("03 · Zomato vouchers — editable").
///
/// Layout in Figma frame `2:4` (400 × 45, background #FDF3DB):
/// - Two voucher cards arranged horizontally
///   - Reference width: 400.0, reference height: 45.0
///
/// Two cards arrangement:
/// - ₹200 Zomato Voucher (`2:90`): left=12.5, top=3, w=181.5, h=41
/// - ₹500 Zomato Voucher (`2:96`): left=206.2, top=3, w=181.5, h=41
class ZomatoVouchersSection extends StatelessWidget {
  const ZomatoVouchersSection({
    super.key,
    this.backgroundColor = const Color(0xFFFDF3DB),
    this.voucher200Card,
    this.voucher500Card,
  });

  static const double referenceWidth = 400.0;
  static const double referenceHeight = 45.0;

  final Color backgroundColor;
  final Widget? voucher200Card;
  final Widget? voucher500Card;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double width = constraints.maxWidth;
        final double scale = width / referenceWidth;
        final double height = referenceHeight * scale;

        return Container(
          width: width,
          height: height,
          color: backgroundColor,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // ₹200 Zomato Voucher
              Positioned(
                left: 12.5 * scale,
                top: 3 * scale,
                child:
                    voucher200Card ??
                    ZomatoVoucherCard(
                      amount: '₹200',
                      eligibilityText: 'On order above ₹999',
                      scale: scale,
                    ),
              ),
              // ₹500 Zomato Voucher
              Positioned(
                left: 206.2 * scale,
                top: 3 * scale,
                child:
                    voucher500Card ??
                    ZomatoVoucherCard(
                      amount: '₹500',
                      eligibilityText: 'On order above ₹1,999',
                      scale: scale,
                    ),
              ),
            ],
          ),
        );
      },
    );
  }
}
