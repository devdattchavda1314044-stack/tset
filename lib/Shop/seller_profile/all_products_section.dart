import 'package:flutter/material.dart';

import 'seller_profile_common.dart';

class AllProductsSection extends StatelessWidget {
  const AllProductsSection({super.key});
  @override
  Widget build(BuildContext context) {
    final products = const [
      ('Everyday leather tote', '₹1,899'),
      ('Relaxed linen shirt', '₹1,299'),
      ('Handwoven cushion', '₹799'),
      ('Ceramic table lamp', '₹1,499'),
      ('Cotton kurta set', '₹1,699'),
      ('Brass accent tray', '₹999'),
    ];
    return Container(
      color: sellerSurface,
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  sellerText('Our collection', 20, weight: FontWeight.w600),
                  sellerText('126 products', 10, color: sellerMuted),
                ],
              ),
              sellerText(
                '⇅  Sort / Filter',
                10,
                weight: FontWeight.w600,
                color: sellerRed,
              ),
            ],
          ),
          const SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: ['All', 'Fashion', 'Accessories', 'Home']
                  .map(
                    (e) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: sellerPill(
                        e,
                        bg: e == 'All' ? sellerRed : Colors.white,
                        fg: e == 'All' ? Colors.white : sellerInk,
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: products.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: .53,
            ),
            itemBuilder: (_, i) => SellerCard(
              padding: EdgeInsets.zero,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Container(
                      color: i.isEven
                          ? const Color(0xFFE8E1D8)
                          : const Color(0xFFDDE6E7),
                      child: const Center(
                        child: Icon(
                          Icons.shopping_bag_outlined,
                          size: 42,
                          color: Color(0xFF8B7370),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        sellerText(
                          products[i].$1,
                          12,
                          weight: FontWeight.w600,
                          maxLines: 2,
                        ),
                        const SizedBox(height: 4),
                        sellerText(products[i].$2, 13, weight: FontWeight.w600),
                        sellerText('Free delivery', 10, color: sellerGreen),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
