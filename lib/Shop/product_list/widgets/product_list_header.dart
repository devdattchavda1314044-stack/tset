import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ProductListHeader extends StatelessWidget {
  const ProductListHeader({
    super.key,
    this.title = 'Dry fruits gift packs',
  });

  final String title;

  static const double _figmaWidth = 566.0;

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double scale = screenWidth / _figmaWidth;

    return Container(
      color: Colors.white,
      child: SafeArea(
        bottom: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsets.only(
                left: 18 * scale,
                right: (566 - 483 - 59) * scale,
                top: 0,
              ),
              child: Row(
                children: [
                  _BackButton(scale: scale),
                  SizedBox(width: 18 * scale),
                  Expanded(
                    child: _SearchDestination(scale: scale, title: title),
                  ),
                  SizedBox(width: 12 * scale),
                  _IconButton(
                    assetPath: 'assets/shop/product_list/header/search.svg',
                    size: 59 * scale,
                    iconSize: 25 * scale,
                    onTap: () {},
                  ),
                  SizedBox(width: 12 * scale),
                  _IconButton(
                    assetPath: 'assets/shop/product_list/header/share.svg',
                    size: 59 * scale,
                    iconSize: 25 * scale,
                    onTap: () {},
                  ),
                ],
              ),
            ),
            SizedBox(height: 11 * scale),
            Container(
              width: double.infinity,
              height: 1,
              color: const Color(0xFFECECF0),
            ),
          ],
        ),
      ),
    );
  }
}

class _BackButton extends StatelessWidget {
  final double scale;

  const _BackButton({required this.scale});

  @override
  Widget build(BuildContext context) {
    final double size = 59 * scale;
    return GestureDetector(
      onTap: () {
        if (Navigator.of(context).canPop()) {
          Navigator.of(context).pop();
        }
      },
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: const Color(0xFFEEEEF2),
            width: 1,
          ),
        ),
        child: Center(
          child: SvgPicture.asset(
            'assets/shop/product_list/header/arrow_left.svg',
            width: 26 * scale,
            height: 26 * scale,
            colorFilter: const ColorFilter.mode(
              Color(0xFF282830),
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
    );
  }
}

class _SearchDestination extends StatelessWidget {
  final double scale;
  final String title;

  const _SearchDestination({required this.scale, required this.title});

  @override
  Widget build(BuildContext context) {
    final double height = 59 * scale;
    return Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32 * scale),
        border: Border.all(
          color: const Color(0xFFE9E9EF),
          width: 1,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.only(
          left: 18 * scale,
          right: 18 * scale,
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                    Text(
                      title,
                      style: TextStyle(
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      fontSize: 19 * scale,
                      height: 1.35,
                      color: const Color(0xFF282830),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 2 * scale),
                  Row(
                    children: [
                      Flexible(
                        child: Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: 'Delivering to Home: ',
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15 * scale,
                                  color: const Color(0xFF005459),
                                ),
                              ),
                              TextSpan(
                                text: 'B/h nature...',
                                style: TextStyle(
                                  fontFamily: 'Inter',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15 * scale,
                                  color: const Color(0xFF292929),
                                ),
                              ),
                            ],
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      SizedBox(width: 8 * scale),
                      SvgPicture.asset(
                        'assets/shop/product_list/header/dropdown_arrow.svg',
                        width: 9 * scale,
                        height: 5 * scale,
                        colorFilter: const ColorFilter.mode(
                          Color(0xFF333333),
                          BlendMode.srcIn,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IconButton extends StatelessWidget {
  final String assetPath;
  final double size;
  final double iconSize;
  final VoidCallback onTap;

  const _IconButton({
    required this.assetPath,
    required this.size,
    required this.iconSize,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: const Color(0xFFEEEEF2),
            width: 1,
          ),
        ),
        child: Center(
          child: SvgPicture.asset(
            assetPath,
            width: iconSize,
            height: iconSize,
            colorFilter: const ColorFilter.mode(
              Color(0xFF282830),
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
    );
  }
}
