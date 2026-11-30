import 'package:flutter/material.dart';

import 'seller_profile_common.dart';

class SupportReportingSection extends StatelessWidget {
  const SupportReportingSection({super.key});
  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
    child: Column(
      children: [
        sellerText('Need a hand?', 14, weight: FontWeight.w600),
        const SizedBox(height: 8),
        sellerText(
          'Contact UDUR support  ·  Report this business',
          10,
          color: sellerMuted,
        ),
        const SizedBox(height: 16),
        sellerText('UDUR', 23, weight: FontWeight.w600, color: sellerRed),
        sellerText(
          'GOOD STORES. GREAT DISCOVERIES.',
          8,
          weight: FontWeight.w600,
          color: const Color(0xFF989BA0),
        ),
      ],
    ),
  );
}
