import 'package:flutter/material.dart';

import 'seller_profile_common.dart';

class CoverIdentitySection extends StatelessWidget {
  const CoverIdentitySection({super.key});
  @override
  Widget build(BuildContext context) => Container(
    color: Colors.white,
    padding: const EdgeInsets.fromLTRB(20, 14, 20, 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            sellerPill('PREMIUM SELLER'),
            const SizedBox(width: 8),
            sellerPill(
              '● Open now',
              bg: const Color(0xFFEFF8F2),
              fg: sellerGreen,
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF20252B),
              ),
              alignment: Alignment.center,
              child: sellerText(
                'UL',
                13,
                weight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Row(
                children: [
                  Flexible(
                    child: sellerText(
                      'Urban Lifestyle Store',
                      18,
                      weight: FontWeight.w600,
                      maxLines: 1,
                    ),
                  ),
                  const SizedBox(width: 6),
                  sellerPill(
                    '✓',
                    bg: const Color(0xFFEDF5FF),
                    fg: const Color(0xFF3A6EA5),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                sellerText(
                  '★ 4.8',
                  15,
                  weight: FontWeight.w700,
                  color: const Color(0xFFDDA64C),
                ),
                sellerText('Rating', 9, color: sellerMuted),
              ],
            ),
          ],
        ),
        const SizedBox(height: 8),
        sellerText(
          'Everyday finds. Anything but ordinary.',
          12,
          color: sellerMuted,
        ),
        const SizedBox(height: 2),
        sellerText(
          'Fashion & Lifestyle  /  Clothing & Home',
          11,
          color: sellerMuted,
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            sellerText('Since 2018 · 8 years', 11, color: sellerMuted),
          ],
        ),
        const SizedBox(height: 8),
        sellerText(
          'Registration Number  ·  GJ-AHD-2018-04251',
          9,
          color: sellerMuted,
        ),
      ],
    ),
  );
}
