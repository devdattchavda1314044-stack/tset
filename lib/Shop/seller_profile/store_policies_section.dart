import 'package:flutter/material.dart';

import 'seller_profile_common.dart';

class StorePoliciesSection extends StatelessWidget {
  const StorePoliciesSection({super.key});
  @override
  Widget build(BuildContext context) => SellerSection(
    title: 'Shopping, made simple',
    background: sellerSurface,
    child: Column(
      children: [
        const _Policy(
          title: '7-day easy returns',
          body: 'Unused items with original tags. Refund in 5–7 business days.',
        ),
        const _Policy(
          title: 'Hassle-free exchanges',
          body: 'Exchange size or colour within 7 days, subject to stock.',
        ),
        const _Policy(
          title: 'Delivery your way',
          body: 'Pan-India delivery in 3–7 business days.',
        ),
        const _Policy(
          title: 'Pay how you prefer',
          body: 'UPI, cards, net banking and cash on delivery.',
        ),
        const _Policy(
          title: 'In-store pickup',
          body: 'Collect your order from our Ahmedabad store.',
        ),
        const _Policy(
          title: 'Cancellations & support',
          body: 'Reach our team whenever you need a hand.',
        ),
      ],
    ),
  );
}

class _Policy extends StatelessWidget {
  const _Policy({required this.title, required this.body});
  final String title, body;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(
          Icons.check_circle_outline,
          size: 22,
          color: Color(0xFFA3764D),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              sellerText(title, 12, weight: FontWeight.w600),
              sellerText(body, 11, color: sellerMuted, height: 1.5),
            ],
          ),
        ),
      ],
    ),
  );
}
