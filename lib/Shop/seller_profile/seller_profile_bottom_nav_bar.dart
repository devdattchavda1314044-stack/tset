import 'package:flutter/material.dart';

import 'seller_profile_common.dart';

class SellerProfileBottomNavBar extends StatelessWidget {
  const SellerProfileBottomNavBar({
    super.key,
    required this.onViewProducts,
    required this.onViewOffers,
  });

  final VoidCallback onViewProducts;
  final VoidCallback onViewOffers;

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.paddingOf(context).bottom;
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: sellerLine, width: 1)),
        boxShadow: [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 8,
            offset: Offset(0, -2),
          ),
        ],
      ),
      padding: EdgeInsets.only(bottom: bottomPadding),
      child: SizedBox(
        height: 56,
        child: Row(
          children: [
            Expanded(
              child: _NavItem(
                icon: Icons.shopping_bag_outlined,
                label: 'View Products',
                onTap: onViewProducts,
              ),
            ),
            Container(width: 1, height: 32, color: sellerLine),
            Expanded(
              child: _NavItem(
                icon: Icons.local_offer_outlined,
                label: 'View Offers',
                onTap: onViewOffers,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 20, color: sellerInk),
            const SizedBox(width: 8),
            sellerText(label, 13, weight: FontWeight.w600),
          ],
        ),
      ),
    );
  }
}
