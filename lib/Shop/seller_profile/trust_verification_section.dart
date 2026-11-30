import 'package:flutter/material.dart';

import 'seller_profile_common.dart';

class TrustVerificationSection extends StatelessWidget {
  const TrustVerificationSection({super.key});
  @override
  Widget build(BuildContext context) => SellerSection(
    title: 'A store you can trust',
    child: Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F7FD),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.verified_user_outlined,
                color: Color(0xFF3A6EA5),
                size: 28,
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  sellerText(
                    'UDUR verified business',
                    13,
                    weight: FontWeight.w600,
                  ),
                  sellerText(
                    'Trusted seller · Serving customers since 2018',
                    10,
                    color: sellerMuted,
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          for (final t in [
            'Phone & email verified',
            'Business registration verified',
            'Owner identity verified',
            'Secure payments supported',
          ])
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  const Icon(
                    Icons.check_circle_outline,
                    size: 17,
                    color: sellerGreen,
                  ),
                  const SizedBox(width: 8),
                  sellerText(t, 11),
                ],
              ),
            ),
        ],
      ),
    ),
  );
}
