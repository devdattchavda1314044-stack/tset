import 'package:flutter/material.dart';

class FloatingViewCart extends StatelessWidget {
  const FloatingViewCart({
    super.key,
    this.thumbnailAsset = 'assets/shop/product_list/products/product_1.png',
    this.title = 'View cart',
    this.subtitle = '1 item',
    this.onTap,
    this.shine = false,
  });

  final String thumbnailAsset;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  /// Enables a subtle animated shine sweeping across the bar surface.
  final bool shine;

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
      child: Stack(
        children: <Widget>[
          Container(
            height: _barHeight,
            padding: const EdgeInsets.symmetric(
              horizontal: _barHorizontalPadding,
            ),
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
          if (shine)
            Positioned.fill(
              child: IgnorePointer(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(_cornerRadius),
                  child: const RepaintBoundary(child: _CartShine()),
                ),
              ),
            ),
        ],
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
            child: Icon(
              Icons.image_not_supported,
              size: 20,
              color: Colors.grey,
            ),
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
        child: Icon(Icons.chevron_right, size: 24, color: Colors.white),
      ),
    );
  }
}

/// A single, subtle light band that sweeps across the cart bar.
///
/// Only this overlay rebuilds while animating, keeping the rest of the cart
/// static and cheap to render.
class _CartShine extends StatefulWidget {
  const _CartShine();

  @override
  State<_CartShine> createState() => _CartShineState();
}

class _CartShineState extends State<_CartShine>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  static const Duration _duration = Duration(milliseconds: 3200);
  static const double _sweepFraction = 0.55;
  static const double _shineOpacity = 0.16;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: _duration)
      ..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (BuildContext context, Widget? child) {
        final double progress = (_controller.value / _sweepFraction).clamp(
          0.0,
          1.0,
        );
        final double shift = Curves.easeInOutCubic.transform(progress);

        return DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment(-2.1 + 3.0 * shift, -0.9),
              end: Alignment(-0.9 + 3.0 * shift, 0.9),
              colors: <Color>[
                const Color(0x00FFFFFF),
                Colors.white.withValues(alpha: _shineOpacity),
                const Color(0x00FFFFFF),
              ],
              stops: const <double>[0.38, 0.5, 0.62],
            ),
          ),
        );
      },
    );
  }
}
