import 'package:flutter/material.dart';

import 'seller_profile_common.dart';

class ConnectWithUsSection extends StatelessWidget {
  const ConnectWithUsSection({super.key});
  @override
  Widget build(BuildContext context) => SellerSection(
    title: 'Let’s stay connected',
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        sellerText(
          'New drops, styling ideas & a little inspiration.',
          11,
          color: sellerMuted,
        ),
        const SizedBox(height: 16),
        for (final row in const [
          ['Instagram', '@urbanlifestyle'],
          ['Facebook', 'Urban Lifestyle Store'],
          ['YouTube', 'Urban Lifestyle'],
          ['LinkedIn', 'Urban Lifestyle'],
        ])
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: SellerCard(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Icon(
                    row[0] == 'Instagram'
                        ? Icons.camera_alt_outlined
                        : row[0] == 'YouTube'
                        ? Icons.play_circle_outline
                        : Icons.public,
                    size: 22,
                    color: sellerInk,
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      sellerText(row[0], 12, weight: FontWeight.w600),
                      sellerText(row[1], 10, color: sellerMuted),
                    ],
                  ),
                ],
              ),
            ),
          ),
      ],
    ),
  );
}
