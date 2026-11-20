import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FilterChipData {
  final String label;
  final double figmaWidth;
  final bool hasSlidersIcon;
  final bool hasDropdownArrow;

  const FilterChipData({
    required this.label,
    required this.figmaWidth,
    this.hasSlidersIcon = false,
    this.hasDropdownArrow = true,
  });
}

class FilterChipItem extends StatelessWidget {
  final FilterChipData data;
  final double scale;
  final VoidCallback? onTap;

  const FilterChipItem({
    super.key,
    required this.data,
    required this.scale,
    this.onTap,
  });

  static const double _figmaHeight = 51.0;
  static const double _figmaCornerRadius = 14.0;
  static const double _figmaFontSize = 16.0;
  static const double _figmaIconGap = 8.0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: data.figmaWidth * scale,
        height: _figmaHeight * scale,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(_figmaCornerRadius * scale),
          border: Border.all(
            color: const Color(0xFFE4E4EB),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0x1C1C2233), // rgba(28, 34, 51, 0.11)
              offset: Offset(0, 1 * scale),
              blurRadius: 4 * scale,
              spreadRadius: 0,
            ),
          ],
        ),
        padding: EdgeInsets.symmetric(horizontal: 4 * scale),
        child: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (data.hasSlidersIcon) ...[
                SvgPicture.asset(
                  'assets/shop/product_list/filters/sliders_horizontal.svg',
                  width: 17 * scale,
                  height: 17 * scale,
                  colorFilter: const ColorFilter.mode(
                    Color(0xFF333333),
                    BlendMode.srcIn,
                  ),
                ),
                SizedBox(width: _figmaIconGap * scale),
              ],
              Flexible(
                child: Text(
                  data.label,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: _figmaFontSize * scale,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF292929),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (data.hasDropdownArrow) ...[
                SizedBox(width: _figmaIconGap * scale),
                SvgPicture.asset(
                  'assets/shop/product_list/filters/dropdown.svg',
                  width: 11 * scale,
                  height: 6 * scale,
                  colorFilter: const ColorFilter.mode(
                    Color(0xFF333333),
                    BlendMode.srcIn,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
