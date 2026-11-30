import 'package:flutter/material.dart';

import 'seller_profile_common.dart';

class QuickActionsSection extends StatelessWidget {
  const QuickActionsSection({super.key});
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
    decoration: BoxDecoration(
      color: const Color(0xFFF8F9FA),
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: sellerLine),
    ),
    child: Row(
      children: [
        SellerIconButton(
          icon: Icons.phone_outlined,
          label: 'Call now',
          color: const Color(0xFF247B59),
          onTap: () {},
        ),
        SellerIconButton(
          icon: Icons.chat_bubble_outline,
          label: 'WhatsApp',
          color: const Color(0xFF20A464),
          onTap: () {},
        ),
        SellerIconButton(
          icon: Icons.location_on_outlined,
          label: 'Directions',
          color: const Color(0xFF3677C8),
          onTap: () {},
        ),
        SellerIconButton(
          icon: Icons.share_outlined,
          label: 'Share',
          color: const Color(0xFF8B5CC7),
          onTap: () {},
        ),
      ],
    ),
  );
}
