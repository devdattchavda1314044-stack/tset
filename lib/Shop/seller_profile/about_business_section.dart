import 'package:flutter/material.dart';

import 'seller_profile_common.dart';

class AboutBusinessSection extends StatefulWidget {
  const AboutBusinessSection({super.key});
  @override
  State<AboutBusinessSection> createState() => _AboutBusinessSectionState();
}

class _AboutBusinessSectionState extends State<AboutBusinessSection> {
  bool expanded = false;
  @override
  Widget build(BuildContext context) => SellerSection(
    title: 'About this business',
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        sellerText(
          'Since 2018, we’ve been bringing a little more intention to everyday living. Founded by Meera Shah in Ahmedabad, Urban Lifestyle brings together effortless fashion, honest materials and thoughtfully made home essentials.',
          12,
          color: const Color(0xFF636971),
          height: 1.5,
          maxLines: expanded ? null : 4,
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () => setState(() => expanded = !expanded),
          child: sellerText(
            expanded ? 'Read less ↑' : 'Read our story ↓',
            12,
            weight: FontWeight.w600,
            color: sellerRed,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  sellerText('Locally sourced', 11, weight: FontWeight.w600),
                  sellerText('Made with intention', 11, color: sellerMuted),
                ],
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  sellerText('Quality checked', 11, weight: FontWeight.w600),
                  sellerText('Every single piece', 11, color: sellerMuted),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            sellerText(
              '99% response rate',
              11,
              weight: FontWeight.w600,
              color: sellerGreen,
            ),
            const SizedBox(width: 16),
            sellerText('Usually replies in 1 hour', 10, color: sellerMuted),
          ],
        ),
      ],
    ),
  );
}
