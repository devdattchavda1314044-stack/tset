import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// "See all products" button at bottom of Top Buys section (Figma node `3:13676`).
/// Dimensions: 1014×118 at reference 1080 width.
class TopBuysSeeAllButton extends StatelessWidget {
  const TopBuysSeeAllButton({
    super.key,
    required this.scale,
    this.onTap,
  });

  final double scale;
  final VoidCallback? onTap;

  static const String thumbnailAsset =
      'assets/startup/top_buys/banners/see_all_thumbnail_cluster.png';
  static const String chevronAsset =
      'assets/startup/top_buys/icons/chevron_see_all.svg';

  @override
  Widget build(BuildContext context) {
    final double w = 1014 * scale;
    final double h = 118 * scale;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24 * scale),
        child: Container(
          width: w,
          height: h,
          decoration: BoxDecoration(
            color: const Color(0xFFF8F8FF),
            borderRadius: BorderRadius.circular(24 * scale),
            border: Border.all(
              color: const Color(0xFFE8E8EF),
              width: 1 * scale,
            ),
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: <Widget>[
              // Thumbnail cluster at x=241, y=17, w=164, h=84
              Positioned(
                left: 241 * scale,
                top: 17 * scale,
                width: 164 * scale,
                height: 84 * scale,
                child: Image.asset(
                  thumbnailAsset,
                  fit: BoxFit.contain,
                  filterQuality: FilterQuality.high,
                ),
              ),
              // "See all products" label at x=432, y=37
              Positioned(
                left: 432 * scale,
                top: 37 * scale,
                child: Text(
                  'See all products',
                  style: TextStyle(
                    fontFamily: 'Nunito Sans',
                    fontWeight: FontWeight.w700,
                    fontSize: 32 * scale,
                    height: 44 / 32,
                    color: const Color(0xFF434D86),
                  ),
                ),
              ),
              // Chevron at x=716, y=49, w=12, h=21
              Positioned(
                left: 716 * scale,
                top: 49 * scale,
                width: 12 * scale,
                height: 21 * scale,
                child: SvgPicture.asset(
                  chevronAsset,
                  fit: BoxFit.contain,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
