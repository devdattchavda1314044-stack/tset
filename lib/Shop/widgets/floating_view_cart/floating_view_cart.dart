import 'package:flutter/material.dart';

class FloatingViewCart extends StatelessWidget {
  const FloatingViewCart({
    super.key,
    this.thumbnailAsset = 'assets/shop/product_list/products/product_1.png',
    this.title = 'View cart',
    this.subtitle = '1 item',
    this.onTap,
  });

  final String thumbnailAsset;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  static const double _barHeight = 56;
  static const double _barHorizontalPadding = 16;
  static const double _thumbnailSize = 40;
  static const double _arrowCircleSize = 40;
  static const double _internalSpacing = 12;
  static const double _cornerRadius = 28;
  static const Color _barColor = Color(0xFF00A651);
  static const Color _arrowCircleColor = Color(0xFF009245);
  static const Color _textColor = Colors.white;
  static const Color _thumbnailBgColor = Colors.white;
  static const double _shadowBlur = 12;
  static const double _shadowOffsetY = 4;
  static const Color _shadowColor = Color(0x33000000);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: _barHeight,
        padding: const EdgeInsets.symmetric(horizontal: _barHorizontalPadding),
        decoration: BoxDecoration(
          color: _barColor,
          borderRadius: BorderRadius.circular(_cornerRadius),
          boxShadow: [
            BoxShadow(
              color: _shadowColor,
              blurRadius: _shadowBlur,
              offset: const Offset(0, _shadowOffsetY),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _Thumbnail(asset: thumbnailAsset),
            SizedBox(width: _internalSpacing),
            _CartInfo(title: title, subtitle: subtitle),
            SizedBox(width: _internalSpacing),
            _ArrowButton(),
          ],
        ),
      ),
    );
  }
}

class _Thumbnail extends StatelessWidget {
  const _Thumbnail({required this.asset});

  final String asset;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: FloatingViewCart._thumbnailSize,
      height: FloatingViewCart._thumbnailSize,
      decoration: BoxDecoration(
        color: FloatingViewCart._thumbnailBgColor,
        shape: BoxShape.circle,
      ),
      child: ClipOval(
        child: Image.asset(
          asset,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => const Center(
            child: Icon(Icons.image_not_supported, size: 20, color: Colors.grey),
          ),
        ),
      ),
    );
  }
}

class _CartInfo extends StatelessWidget {
  const _CartInfo({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 16,
            fontWeight: FontWeight.w600,
            height: 1.25,
            color: FloatingViewCart._textColor,
          ),
        ),
        Text(
          subtitle,
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 12,
            fontWeight: FontWeight.w400,
            height: 1.33,
            color: FloatingViewCart._textColor,
          ),
        ),
      ],
    );
  }
}

class _ArrowButton extends StatelessWidget {
  const _ArrowButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: FloatingViewCart._arrowCircleSize,
      height: FloatingViewCart._arrowCircleSize,
      decoration: BoxDecoration(
        color: FloatingViewCart._arrowCircleColor,
        shape: BoxShape.circle,
      ),
      child: const Center(
        child: Icon(
          Icons.chevron_right,
          size: 24,
          color: Colors.white,
        ),
      ),
    );
  }
}