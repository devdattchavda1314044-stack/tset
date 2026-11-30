import 'package:flutter/material.dart';

import 'seller_profile_common.dart';

class FaqSection extends StatefulWidget {
  const FaqSection({super.key});
  @override
  State<FaqSection> createState() => _FaqSectionState();
}

class _FaqSectionState extends State<FaqSection> {
  int expanded = 0;
  final qs = [
    'Do you deliver across India?',
    'Can I return or exchange an item?',
    'Can I collect my order in store?',
  ];
  final ans = [
    'Yes! We ship pan-India in 3–7 business days. Delivery is free on orders over ₹999.',
    'Yes, unused items with original tags can be returned or exchanged within 7 days.',
    'Absolutely. Choose free store pickup at checkout.',
  ];
  @override
  Widget build(BuildContext context) => SellerSection(
    title: 'A few things to know',
    child: Column(
      children: [
        for (var i = 0; i < qs.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: GestureDetector(
              onTap: () => setState(() => expanded = expanded == i ? -1 : i),
              child: SellerCard(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: sellerText(qs[i], 12, weight: FontWeight.w600),
                        ),
                        sellerText(
                          expanded == i ? '−' : '+',
                          16,
                          color: sellerMuted,
                        ),
                      ],
                    ),
                    if (expanded == i)
                      Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: sellerText(
                          ans[i],
                          11,
                          color: sellerMuted,
                          height: 1.5,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
      ],
    ),
  );
}
