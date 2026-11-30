import 'package:flutter/material.dart';

import 'seller_profile_common.dart';

class OffersAnnouncementsSection extends StatelessWidget {
  const OffersAnnouncementsSection({super.key});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            sellerPill('NEW', bg: const Color(0xFFFFF1EF), fg: sellerRed),
            const SizedBox(width: 8),
            sellerText(
              'Our winter edit just landed. Explore →',
              11,
              weight: FontWeight.w600,
            ),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFFFEDE8), Color(0xFFFFFAF0)],
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  sellerText(
                    'A LITTLE TREAT, ON US',
                    9,
                    weight: FontWeight.w600,
                    color: sellerRed,
                  ),
                  sellerText(
                    'LIMITED TIME',
                    9,
                    weight: FontWeight.w600,
                    color: sellerRed,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              sellerText(
                'Good finds. Better prices.',
                20,
                weight: FontWeight.w600,
              ),
              sellerText(
                'Extra 15% off your first order',
                12,
                color: sellerMuted,
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  sellerPill('URBAN15', bg: Colors.white),
                  const SizedBox(width: 12),
                  sellerText(
                    'Free delivery above ₹999',
                    10,
                    color: sellerMuted,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
