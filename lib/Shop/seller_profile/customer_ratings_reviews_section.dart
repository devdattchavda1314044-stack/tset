import 'package:flutter/material.dart';

import 'seller_profile_common.dart';

class CustomerRatingsReviewsSection extends StatelessWidget {
  const CustomerRatingsReviewsSection({
    super.key,
    this.submittedReviews = const [],
  });
  final List<dynamic> submittedReviews;

  @override
  Widget build(BuildContext context) => SellerSection(
    title: 'Loved by our community',
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        sellerText('1,284 reviews', 10, color: sellerMuted),
        const SizedBox(height: 12),
        Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                sellerText('4.8', 40, weight: FontWeight.w600),
                sellerText('★★★★★', 17, color: const Color(0xFFDDA64C)),
                sellerText('out of 5 · 1,284 ratings', 11, color: sellerMuted),
              ],
            ),
            const SizedBox(width: 22),
            Expanded(
              child: Column(
                children: [
                  for (final row in [
                    ('5', .92),
                    ('4', .54),
                    ('3', .18),
                    ('2', .06),
                    ('1', .03),
                  ])
                    Row(
                      children: [
                        sellerText(row.$1, 10, color: sellerMuted),
                        const SizedBox(width: 5),
                        Expanded(
                          child: LinearProgressIndicator(
                            value: row.$2,
                            minHeight: 6,
                            color: const Color(0xFFDDA64C),
                            backgroundColor: const Color(0xFFF0F1F2),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            sellerText(
              '98% happy customers',
              11,
              weight: FontWeight.w600,
              color: sellerGreen,
            ),
            const SizedBox(width: 14),
            sellerText('↗ Responds in under 1 hour', 10, color: sellerMuted),
          ],
        ),
        const SizedBox(height: 16),
        sellerDivider(),
        const SizedBox(height: 16),
        for (final review in submittedReviews) ...[
          _Review(
            name: 'You',
            date: 'Just now',
            text: review.text,
            rating: review.rating,
          ),
          const SizedBox(height: 16),
          sellerDivider(),
          const SizedBox(height: 16),
        ],
        const _Review(
          name: 'Riya Patel',
          date: '2 weeks ago',
          text: 'Beautiful products and very thoughtful packaging. The quality was even better than expected.',
        ),
        const SizedBox(height: 16),
        sellerDivider(),
        const SizedBox(height: 16),
        const _Review(
          name: 'Aarav Shah',
          date: '1 month ago',
          text: 'Fast delivery and a lovely shopping experience. Will definitely come back for more.',
        ),
      ],
    ),
  );
}

class _Review extends StatelessWidget {
  const _Review({
    required this.name,
    required this.date,
    required this.text,
    this.rating = 5,
  });
  final String name;
  final String date;
  final String text;
  final int rating;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: const Color(0xFFECEDEF),
            child: sellerText(name[0], 13, weight: FontWeight.w600),
          ),
          const SizedBox(width: 10),
          sellerText(name, 12, weight: FontWeight.w600),
          const Spacer(),
          sellerText(date, 10, color: sellerMuted),
        ],
      ),
      const SizedBox(height: 8),
      sellerText(
        '${'★' * rating}${'☆' * (5 - rating)}',
        14,
        color: const Color(0xFFDDA64C),
      ),
      const SizedBox(height: 5),
      sellerText(text, 11, color: sellerMuted, height: 1.5),
    ],
  );
}
