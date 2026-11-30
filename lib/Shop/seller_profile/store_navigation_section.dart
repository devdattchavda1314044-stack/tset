import 'package:flutter/material.dart';

import 'seller_profile_common.dart';

enum SellerProfileTab { information, products, reviews, offers }

class StoreNavigationSection extends StatelessWidget {
  const StoreNavigationSection({
    super.key,
    required this.selectedTab,
    required this.onTabChanged,
  });

  final SellerProfileTab selectedTab;
  final ValueChanged<SellerProfileTab> onTabChanged;

  @override
  Widget build(BuildContext context) {
    const tabs = <(SellerProfileTab, String)>[
      (SellerProfileTab.information, 'Seller Information'),
      (SellerProfileTab.products, 'Products'),
      (SellerProfileTab.reviews, 'Reviews'),
      (SellerProfileTab.offers, 'Offers'),
    ];
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 8),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F3F5),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: sellerLine),
      ),
      child: Row(
        children: [
          for (var i = 0; i < tabs.length; i++)
            Expanded(
              child: _SellerTab(
                label: tabs[i].$2,
                selected: selectedTab == tabs[i].$1,
                onTap: () => onTabChanged(tabs[i].$1),
              ),
            ),
        ],
      ),
    );
  }
}

class _SellerTab extends StatelessWidget {
  const _SellerTab({
    required this.label,
    required this.selected,
    required this.onTap,
  });
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    behavior: HitTestBehavior.opaque,
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      height: 42,
      padding: const EdgeInsets.symmetric(horizontal: 3),
      decoration: BoxDecoration(
        color: selected ? Colors.white : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        boxShadow: selected
            ? const <BoxShadow>[
                BoxShadow(
                  color: Color(0x14000000),
                  blurRadius: 6,
                  offset: Offset(0, 2),
                ),
              ]
            : null,
      ),
      alignment: Alignment.center,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.center,
        child: sellerText(
          label,
          11,
          weight: selected ? FontWeight.w700 : FontWeight.w600,
          color: selected ? sellerRed : sellerMuted,
          align: TextAlign.center,
        ),
      ),
    ),
  );
}
