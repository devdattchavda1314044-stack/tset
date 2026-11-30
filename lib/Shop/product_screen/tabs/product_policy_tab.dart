import 'package:flutter/material.dart';

class ProductPolicyTab extends StatelessWidget {
  const ProductPolicyTab({super.key, required this.scale});

  final double scale;

  double s(double v) => v * scale;

  static const Color _textColor = Color(0xFF222222);
  static const Color _mutedColor = Color(0xFF6B7280);
  static const Color _dividerColor = Color(0xFFF0F1F5);
  static const Color _accentPurple = Color(0xFF6C38CC);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: s(31.53), vertical: s(30.0)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPolicyItem(
            icon: Icons.local_shipping_outlined,
            title: 'Shipping & Delivery',
            description:
                'Orders are packed with safety standards and delivered directly to your doorstep by UDUR express network in 12–25 minutes. Free delivery on eligible orders.',
          ),
          Divider(height: s(28.0), color: _dividerColor),
          _buildPolicyItem(
            icon: Icons.published_with_changes_outlined,
            title: 'Returns & Replacements',
            description:
                'Eligible for return or replacement within standard store window if damaged, defective, or different from description. Item must be in original condition with box and tags intact.',
          ),
          Divider(height: s(28.0), color: _dividerColor),
          _buildPolicyItem(
            icon: Icons.cancel_outlined,
            title: 'Cancellation Policy',
            description:
                'You can cancel your order anytime before it is dispatched from the seller\'s fulfillment store with 100% immediate refund to original source.',
          ),
          Divider(height: s(28.0), color: _dividerColor),
          _buildPolicyItem(
            icon: Icons.account_balance_wallet_outlined,
            title: 'Refunds',
            description:
                'Refunds for eligible cancellations or verified returns are automatically credited to your original payment method or UDUR wallet within 2–5 business days.',
          ),
          Divider(height: s(28.0), color: _dividerColor),
          _buildPolicyItem(
            icon: Icons.verified_user_outlined,
            title: 'Product Warranty',
            description:
                'Manufacturer warranty applicable as specified on the original packaging. Contact the brand customer care or check warranty card inside package for service claims.',
          ),
          Divider(height: s(28.0), color: _dividerColor),
          _buildPolicyItem(
            icon: Icons.support_agent_rounded,
            title: 'Customer Support',
            description:
                'Need help with this order? 24/7 dedicated support is accessible through UDUR Help & Support or via the in-app chat assistant.',
          ),
        ],
      ),
    );
  }

  Widget _buildPolicyItem({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.all(s(18.0)),
          decoration: BoxDecoration(
            color: const Color(0xFFF7F4FD),
            borderRadius: BorderRadius.circular(s(18.0)),
            border: Border.all(color: const Color(0xFFECE4FA), width: s(1.0)),
          ),
          child: Icon(icon, size: s(34.0), color: _accentPurple),
        ),
        SizedBox(width: s(22.0)),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w700,
                  fontSize: s(34.0),
                  color: _textColor,
                ),
              ),
              SizedBox(height: s(6.0)),
              Text(
                description,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  fontSize: s(28.0),
                  height: 1.45,
                  color: _mutedColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
