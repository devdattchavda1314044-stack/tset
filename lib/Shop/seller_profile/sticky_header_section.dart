import 'package:flutter/material.dart';

import 'seller_profile_common.dart';

class StickyHeaderSection extends StatelessWidget {
  const StickyHeaderSection({super.key});
  @override
  Widget build(BuildContext context) => Container(
    color: Colors.white,
    padding: const EdgeInsets.fromLTRB(12, 10, 20, 0),
    height: 46,
    child: Row(
      children: [
        IconButton(
          onPressed: () => Navigator.of(context).maybePop(),
          padding: EdgeInsets.zero,
          alignment: Alignment.centerLeft,
          constraints: const BoxConstraints.tightFor(width: 32, height: 24),
          icon: const Icon(
            Icons.arrow_back_ios_new,
            size: 16,
            color: sellerInk,
          ),
        ),
        const SizedBox(width: 10),
        sellerText('Urban Lifestyle', 15, weight: FontWeight.w600),
        const Spacer(),
        IconButton(
          onPressed: () {},
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints.tightFor(width: 20, height: 20),
          icon: const Icon(Icons.search, size: 20, color: sellerInk),
        ),
      ],
    ),
  );
}
