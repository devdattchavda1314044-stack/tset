import 'package:flutter/material.dart';

import 'seller_profile_common.dart';

class StoreGallerySection extends StatelessWidget {
  const StoreGallerySection({super.key});
  @override
  Widget build(BuildContext context) => SellerSection(
    title: 'A peek inside our world',
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: sellerText('12 photos', 10, color: sellerMuted),
        ),
        const SizedBox(height: 12),
        Container(
          height: 160,
          width: double.infinity,
          decoration: BoxDecoration(
            color: const Color(0xFFD7C8BD),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Center(
            child: Icon(
              Icons.storefront_outlined,
              size: 56,
              color: Color(0xFF8B7370),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: Container(
                height: 112,
                decoration: BoxDecoration(
                  color: const Color(0xFFE7DAD0),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.checkroom_outlined,
                  size: 42,
                  color: Color(0xFF8B7370),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Container(
                height: 112,
                decoration: BoxDecoration(
                  color: const Color(0xFFDCE4E0),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.home_outlined,
                  size: 42,
                  color: Color(0xFF78816F),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        sellerText(
          'Come for the finds. Stay for the feeling.',
          11,
          color: sellerMuted,
        ),
      ],
    ),
  );
}
