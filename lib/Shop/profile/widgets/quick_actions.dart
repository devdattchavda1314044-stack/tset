import 'package:flutter/material.dart';

import '../profile_theme.dart';
import 'profile_icons.dart';

/// The three shortcut cards below the profile header.
class QuickActions extends StatelessWidget {
  const QuickActions({
    super.key,
    required this.scale,
    this.onOrdersTap,
    this.onWishlistTap,
    this.onHelpTap,
  });

  final double scale;
  final VoidCallback? onOrdersTap;
  final VoidCallback? onWishlistTap;
  final VoidCallback? onHelpTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16 * scale),
      child: Row(
        children: <Widget>[
          Expanded(
            child: _QuickActionCard(
              scale: scale,
              label: 'Your Orders',
              illustration: OrdersBasketArt(
                width: 40 * scale,
                height: 34 * scale,
              ),
              onTap: onOrdersTap,
            ),
          ),
          SizedBox(width: 15 * scale),
          Expanded(
            child: _QuickActionCard(
              scale: scale,
              label: 'Wishlist',
              illustration: WishlistHeartArt(
                width: 40 * scale,
                height: 36 * scale,
              ),
              onTap: onWishlistTap,
            ),
          ),
          SizedBox(width: 15 * scale),
          Expanded(
            child: _QuickActionCard(
              scale: scale,
              label: 'Need Help?',
              illustration: HelpBubblesArt(
                width: 44 * scale,
                height: 38 * scale,
              ),
              onTap: onHelpTap,
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  const _QuickActionCard({
    required this.scale,
    required this.label,
    required this.illustration,
    this.onTap,
  });

  final double scale;
  final String label;
  final Widget illustration;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final BorderRadius radius = BorderRadius.circular(12 * scale);
    return SizedBox(
      height: 77 * scale,
      child: Material(
        color: ProfileTheme.card,
        borderRadius: radius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              SizedBox(
                width: 46 * scale,
                height: 38 * scale,
                child: Align(alignment: Alignment.topCenter, child: illustration),
              ),
              SizedBox(height: 1 * scale),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: ProfileTheme.actionLabel(scale),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
