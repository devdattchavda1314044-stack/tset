import 'package:flutter/material.dart';

import 'seller_profile_common.dart';

class SimilarBusinessesSection extends StatelessWidget {
  const SimilarBusinessesSection({super.key});
  @override
  Widget build(BuildContext context) => Container(
    color: sellerSurface,
    padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            sellerText('More stores to discover', 19, weight: FontWeight.w600),
            sellerText(
              'See all →',
              11,
              weight: FontWeight.w600,
              color: sellerRed,
            ),
          ],
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 244,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: 4,
            itemBuilder: (_, i) => SellerCard(
              width: 224,
              padding: EdgeInsets.zero,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Container(
                      color: [
                        const Color(0xFFE6D9CF),
                        const Color(0xFFDCE4E0),
                        const Color(0xFFE5E1D6),
                        const Color(0xFFD9E2E5),
                      ][i],
                      child: const Icon(
                        Icons.storefront_outlined,
                        size: 46,
                        color: Color(0xFF78816F),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        sellerText(
                          [
                            'The Linen Edit',
                            'Earth & Form',
                            'Daily Objects',
                            'Studio Nine',
                          ][i],
                          13,
                          weight: FontWeight.w600,
                        ),
                        sellerText(
                          '✓ Verified seller',
                          10,
                          color: const Color(0xFF3A6EA5),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            separatorBuilder: (_, _) => const SizedBox(width: 12),
          ),
        ),
      ],
    ),
  );
}
