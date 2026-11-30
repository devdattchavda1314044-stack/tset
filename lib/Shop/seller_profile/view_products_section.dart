import 'package:flutter/material.dart';

import 'seller_dropdown_section.dart';

class ViewProductsSection extends StatelessWidget {
  const ViewProductsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const SellerDropdownSection(
      title: 'View Products',
      subtitle: 'Explore all products',
      icon: Icons.shopping_bag_outlined,
    );
  }
}
