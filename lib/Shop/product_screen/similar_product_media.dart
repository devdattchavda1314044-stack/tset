import 'package:flutter/material.dart';

import '../widgets/product_card_image_slider/product_card_image_slider.dart';
import '../widgets/product_card_image_slider/product_image_gallery.dart';

class SimilarProductMedia extends StatefulWidget {
  const SimilarProductMedia({
    super.key,
    required this.imageAsset,
    required this.imageAssets,
    required this.scale,
    this.onWishlistTap,
    this.isWishlisted = false,
  });

  final String imageAsset;
  final List<String> imageAssets;
  final double scale;
  final VoidCallback? onWishlistTap;
  final bool isWishlisted;

  @override
  State<SimilarProductMedia> createState() => _SimilarProductMediaState();
}

class _SimilarProductMediaState extends State<SimilarProductMedia> {
  int _imageIndex = 0;

  List<String> get _images => ProductImageGallery.forProduct(
    primary: widget.imageAsset,
    existing: widget.imageAssets,
  );

  @override
  Widget build(BuildContext context) {
    final double s = widget.scale;
    return ClipRRect(
      borderRadius: BorderRadius.circular(s * 23.65),
      child: SizedBox(
        height: s * 335.04,
        child: Stack(
          fit: StackFit.expand,
          children: [
            ProductCardImageSlider(
              images: _images,
              width: double.infinity,
              height: s * 335.04,
              fit: BoxFit.cover,
              showDots: false,
              onIndexChanged: (int index) {
                if (mounted && index != _imageIndex) {
                  setState(() => _imageIndex = index);
                }
              },
            ),
            Positioned(
              left: s * 236.5,
              top: s * 25.62,
              child: GestureDetector(
                onTap: widget.onWishlistTap,
                behavior: HitTestBehavior.opaque,
                child: Icon(
                  Icons.favorite,
                  size: s * 29.56,
                  color: widget.isWishlisted
                      ? const Color(0xFFDF393D)
                      : Colors.white,
                ),
              ),
            ),
            Positioned(
              left: s * 17.74,
              top: s * 291.68,
              child: Row(
                children: [
                  for (int i = 0; i < _images.length; i++) ...[
                    if (i > 0) SizedBox(width: s * 9.85),
                    Container(
                      width: s * (i == _imageIndex ? 23.65 : 13.8),
                      height: s * (i == _imageIndex ? 23.65 : 13.8),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: i == _imageIndex
                            ? const Color(0xFF56616B)
                            : const Color(0xFFBCBDBE).withValues(alpha: 0.5647),
                        border: i == _imageIndex
                            ? Border.all(
                                color: const Color(0xFFDCE2E8),
                                width: s * 2.96,
                              )
                            : null,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
