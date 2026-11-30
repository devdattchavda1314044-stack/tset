import 'package:flutter/material.dart';

/// Reusable product card image slider with infinite bidirectional swiping.
///
/// Features:
/// - Infinite horizontal scrolling (wraps around in both directions)
/// - Independent state per product instance
/// - Smooth PageView-based animations
/// - Dot indicators showing current position
/// - Works with any list of image assets
class ProductCardImageSlider extends StatefulWidget {
  const ProductCardImageSlider({
    super.key,
    required this.images,
    required this.width,
    required this.height,
    this.fit = BoxFit.contain,
    this.borderRadius,
    this.showDots = true,
    this.dotBottomOffset = 10.0,
    this.onIndexChanged,
  });

  /// List of image asset paths to display
  final List<String> images;

  /// Width of the image container
  final double width;

  /// Height of the image container
  final double height;

  /// How images should fit within their container
  final BoxFit fit;

  /// Border radius for the image container
  final BorderRadius? borderRadius;

  /// Whether to show pagination dots
  final bool showDots;

  /// Distance of dots from the bottom
  final double dotBottomOffset;

  final ValueChanged<int>? onIndexChanged;

  @override
  State<ProductCardImageSlider> createState() => _ProductCardImageSliderState();
}

class _ProductCardImageSliderState extends State<ProductCardImageSlider> {
  late PageController _pageController;
  int _currentIndex = 0;

  // Start at a high offset to enable backward infinite scrolling
  static const int _initialPage = 10000;

  int get _alignedInitialPage {
    if (widget.images.length <= 1) return 0;
    return _initialPage - (_initialPage % widget.images.length);
  }

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _alignedInitialPage);
  }

  @override
  void didUpdateWidget(covariant ProductCardImageSlider oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.images.length != widget.images.length ||
        !_sameImages(oldWidget.images, widget.images)) {
      _pageController.dispose();
      _pageController = PageController(initialPage: _alignedInitialPage);
      _currentIndex = 0;
    }
  }

  bool _sameImages(List<String> previous, List<String> current) {
    if (previous.length != current.length) return false;
    for (int i = 0; i < previous.length; i++) {
      if (previous[i] != current[i]) return false;
    }
    return true;
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int virtualIndex) {
    if (widget.images.isEmpty) return;
    final int actualIndex = virtualIndex % widget.images.length;
    if (actualIndex != _currentIndex) {
      setState(() {
        _currentIndex = actualIndex;
      });
      widget.onIndexChanged?.call(actualIndex);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.images.isEmpty) {
      return _buildPlaceholder();
    }

    if (widget.images.length == 1) {
      return _buildSingleImage();
    }

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            onPageChanged: _onPageChanged,
            itemBuilder: (context, virtualIndex) {
              final actualIndex = virtualIndex % widget.images.length;
              return _buildImageContainer(widget.images[actualIndex]);
            },
          ),
          if (widget.showDots) _buildDotIndicators(),
        ],
      ),
    );
  }

  Widget _buildImageContainer(String imagePath) {
    final double dpr = MediaQuery.devicePixelRatioOf(context);
    final int? cacheWidth = widget.width.isFinite && widget.width > 0
        ? (widget.width * dpr).round()
        : null;
    final int? cacheHeight = widget.height.isFinite && widget.height > 0
        ? (widget.height * dpr).round()
        : null;
    final bool isNetwork =
        imagePath.startsWith('http://') || imagePath.startsWith('https://');

    final Widget content = isNetwork
        ? Image.network(
            imagePath,
            width: widget.width,
            height: widget.height,
            fit: widget.fit,
            cacheWidth: cacheWidth,
            cacheHeight: cacheHeight,
            filterQuality: FilterQuality.medium,
            errorBuilder: (context, error, stackTrace) {
              return _buildPlaceholder();
            },
          )
        : Image.asset(
            imagePath,
            width: widget.width,
            height: widget.height,
            fit: widget.fit,
            cacheWidth: cacheWidth,
            cacheHeight: cacheHeight,
            filterQuality: FilterQuality.medium,
            errorBuilder: (context, error, stackTrace) {
              return _buildPlaceholder();
            },
          );

    if (widget.borderRadius != null) {
      return ClipRRect(borderRadius: widget.borderRadius!, child: content);
    }

    return content;
  }

  Widget _buildSingleImage() {
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: Stack(
        children: [
          _buildImageContainer(widget.images[0]),
          if (widget.showDots) _buildDotIndicators(),
        ],
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      width: widget.width,
      height: widget.height,
      color: const Color(0xFFF0EFF4),
      child: Center(
        child: Icon(
          Icons.image_not_supported_outlined,
          size: 32,
          color: const Color(0xFFBFC1CA),
        ),
      ),
    );
  }

  Widget _buildDotIndicators() {
    return Positioned(
      left: 9,
      bottom: widget.dotBottomOffset,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(
          widget.images.length.clamp(1, 4),
          (index) => _buildDot(index),
        ),
      ),
    );
  }

  Widget _buildDot(int index) {
    final isActive = index == _currentIndex;
    final isFirstInactive = index == 1 && !isActive;
    final opacity = (isActive || index == 0)
        ? 1.0
        : (isFirstInactive ? 1.0 : 0.45);

    return Padding(
      padding: EdgeInsets.only(right: index == 0 ? 3 : 7),
      child: Opacity(
        opacity: opacity,
        child: Container(
          width: isActive ? 12 : 8,
          height: isActive ? 12 : 8,
          decoration: BoxDecoration(
            color: isActive ? const Color(0xFF343B3D) : const Color(0xFFBFC1CA),
            shape: BoxShape.circle,
            border: isActive
                ? Border.all(color: const Color(0xFFDAEBE0), width: 1)
                : null,
          ),
        ),
      ),
    );
  }
}
