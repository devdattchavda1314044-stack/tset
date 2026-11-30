import 'package:flutter/material.dart';

import 'seller_profile_common.dart';

class BusinessInformationSection extends StatelessWidget {
  const BusinessInformationSection({super.key});

  @override
  Widget build(BuildContext context) => Container(
    color: sellerSurface,
    width: double.infinity,
    padding: const EdgeInsets.fromLTRB(20, 20, 20, 22),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        _InfoRow(
          icon: Icons.storefront_outlined,
          label: 'Business',
          title: 'Urban Lifestyle Store',
          body: 'Owner · Meera Shah\nRetailer · Fashion & Lifestyle / Clothing & Home',
        ),
        _InfoRow(
          icon: Icons.contact_phone_outlined,
          label: 'Contact',
          title: '+91 98765 43210',
          body: 'Alternate: +91 79400 28510\nWhatsApp: +91 98765 43210\nhello@urbanlifestyle.in\nwww.urbanlifestyle.in',
        ),
        _InfoRow(
          icon: Icons.location_on_outlined,
          label: 'Address',
          title: 'Shop 12, Shivalik Arcade',
          body: 'CG Road, Navrangpura\nAhmedabad, Gujarat 380009',
        ),
        _InfoRow(
          icon: Icons.verified_outlined,
          label: 'Registration',
          title: 'GSTIN: 24ABCDE1234F1Z5',
          body: 'Seller ID: UD-10842 · Established 2018',
          showDivider: false,
        ),
      ],
    ),
  );
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.title,
    required this.body,
    this.showDivider = true,
  });

  final IconData icon;
  final String label;
  final String title;
  final String body;
  final bool showDivider;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 20, color: const Color(0xFF8B7370)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  sellerText(
                    label.toUpperCase(),
                    9,
                    weight: FontWeight.w700,
                    color: const Color(0xFF8B7370),
                  ),
                  const SizedBox(height: 5),
                  sellerText(title, 13, weight: FontWeight.w600),
                  sellerText(body, 11, color: sellerMuted, height: 1.5),
                ],
              ),
            ),
          ],
        ),
        if (showDivider) ...[const SizedBox(height: 16), sellerDivider()],
      ],
    ),
  );
}
