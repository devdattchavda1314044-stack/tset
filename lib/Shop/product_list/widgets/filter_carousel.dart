import 'package:flutter/material.dart';

import 'filter_chip_item.dart';

class FilterCarousel extends StatelessWidget {
  final void Function(int index, String label)? onChipTap;
  final ScrollController? scrollController;
  final List<FilterChipData> chips;

  const FilterCarousel({
    super.key,
    this.onChipTap,
    this.scrollController,
    this.chips = defaultChips,
  });

  static const double _figmaWidth = 566.0;
  static const double _figmaGap = 9.0;
  static const double _figmaPaddingLeft = 18.0;
  static const double _figmaPaddingRight = 18.0;
  static const double _figmaPaddingTop = 11.0;
  static const double _figmaPaddingBottom = 23.0;

  static const List<FilterChipData> defaultChips = [
    FilterChipData(
      label: 'Filters',
      figmaWidth: 120.0,
      hasSlidersIcon: true,
      hasDropdownArrow: true,
    ),
    FilterChipData(
      label: 'Sort',
      figmaWidth: 82.0,
      hasSlidersIcon: false,
      hasDropdownArrow: true,
    ),
    FilterChipData(
      label: 'Price',
      figmaWidth: 88.0,
      hasSlidersIcon: false,
      hasDropdownArrow: true,
    ),
    FilterChipData(
      label: 'Brand',
      figmaWidth: 97.0,
      hasSlidersIcon: false,
      hasDropdownArrow: true,
    ),
    FilterChipData(
      label: 'Type',
      figmaWidth: 89.0,
      hasSlidersIcon: false,
      hasDropdownArrow: true,
    ),
    FilterChipData(
      label: 'Category',
      figmaWidth: 120.0,
      hasSlidersIcon: false,
      hasDropdownArrow: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double scale = screenWidth / _figmaWidth;

    return Container(
      color: Colors.white,
      padding: EdgeInsets.only(
        top: _figmaPaddingTop * scale,
        bottom: _figmaPaddingBottom * scale,
      ),
      child: SingleChildScrollView(
        controller: scrollController,
        scrollDirection: Axis.horizontal,
        physics: const ClampingScrollPhysics(),
        padding: EdgeInsets.only(
          left: _figmaPaddingLeft * scale,
          right: _figmaPaddingRight * scale,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (int i = 0; i < chips.length; i++) ...[
              if (i > 0) SizedBox(width: _figmaGap * scale),
              FilterChipItem(
                data: chips[i],
                scale: scale,
                onTap: () => onChipTap?.call(i, chips[i].label),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
