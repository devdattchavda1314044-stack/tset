import 'package:flutter/material.dart';

import '../widgets/product_card_image_slider/product_card_image_slider.dart';
import '../widgets/product_card_image_slider/product_image_gallery.dart';

class ImageSlider extends StatefulWidget {
  const ImageSlider({super.key, required this.scale, this.product});

  final double scale;
  final Object? product;

  /// Product specifications preserved in underlying model
  static const List<Map<String, String>> specs = [
    {'label': 'No. of bulbs', 'value': '1'},
    {'label': 'Power Source', 'value': 'Button Cell'},
    {'label': 'Base Type', 'value': 'PVC'},
  ];

  @override
  State<ImageSlider> createState() => _ImageSliderState();
}

class _ImageSliderState extends State<ImageSlider> {
  int _currentPage = 0;

  /// Computed once per product: ProductImageGallery.forProduct walks the full
  /// catalogue, so recomputing it on every rebuild is wasted work.
  late List<String> _images;

  @override
  void initState() {
    super.initState();
    _images = _computeImages();
  }

  @override
  void didUpdateWidget(covariant ImageSlider oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.product != widget.product) {
      _images = _computeImages();
    }
  }

  static const double _galleryHeight = 1007.08;
  static const double _paginationTop = 951.9;
  static const double _totalHeight = 1007.08;

  static const double _backActionLeft = 33.5;
  static const double _backActionTop = 108.38;
  static const double _heartActionLeft = 930.22;
  static const double _heartActionTop = 108.39;
  static const double _actionSize = 112.34;

  static const Color _actionFill = Color(0xD9F7F4F2);
  static const Color _chevronStroke = Color(0xFF333333);
  static const Color _heartStroke = Color(0xFF333333);

  static const Color _activeDotColor = Color(0xFF4F5B67);
  static const Color _inactiveDotColor = Color(0xFFDCE1E6);
  static const double _mainDotSize = 15.77;
  static const double _smallDotSize = 11.82;
  static const double _tinyDotSize = 5.91;
  static const double _dotGap = 13.8;

  List<String> _computeImages() {
    String primary = 'assets/shop/product_screen/product_main_photo.png';
    List<String> existing = const <String>[];
    final dynamic product = widget.product;
    if (product != null) {
      try {
        if (product.image is String && (product.image as String).isNotEmpty) {
          primary = product.image as String;
        }
      } catch (_) {}
      try {
        if (product.imageAssets is List) {
          existing = (product.imageAssets as List).whereType<String>().toList(
            growable: false,
          );
        }
      } catch (_) {}
      try {
        if (product.imageAsset is String &&
            (product.imageAsset as String).isNotEmpty) {
          primary = product.imageAsset as String;
        }
      } catch (_) {}
    }
    return ProductImageGallery.forProduct(primary: primary, existing: existing);
  }

  double s(double v) => v * widget.scale;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: s(1080),
      height: s(_totalHeight),
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          ProductCardImageSlider(
            images: _images,
            width: s(1080),
            height: s(_galleryHeight),
            fit: BoxFit.cover,
            showDots: false,
            onIndexChanged: (int index) {
              if (mounted && index != _currentPage) {
                setState(() => _currentPage = index);
              }
            },
          ),

          Positioned(
            left: s(_backActionLeft),
            top: s(_backActionTop),
            child: GestureDetector(
              onTap: () {
                if (Navigator.canPop(context)) {
                  Navigator.pop(context);
                }
              },
              behavior: HitTestBehavior.opaque,
              child: _buildActionButton(
                child: CustomPaint(
                  size: Size(s(25.07), s(49.26)),
                  painter: _ChevronPainter(
                    strokeColor: _chevronStroke,
                    strokeWidth: s(3.94),
                    direction: _ChevronDirection.left,
                  ),
                ),
              ),
            ),
          ),

          Positioned(
            left: s(_heartActionLeft),
            top: s(_heartActionTop),
            child: _buildActionButton(
              child: CustomPaint(
                size: Size(s(50.92), s(43.32)),
                painter: _HeartPainter(
                  strokeColor: _heartStroke,
                  strokeWidth: s(5.09),
                ),
              ),
            ),
          ),

          Positioned(
            top: s(_paginationTop),
            left: 0,
            right: 0,
            child: Center(child: _buildPaginationDots()),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({required Widget child}) {
    return Container(
      width: s(_actionSize),
      height: s(_actionSize),
      decoration: const BoxDecoration(
        color: _actionFill,
        shape: BoxShape.circle,
      ),
      child: Center(child: child),
    );
  }

  Widget _buildPaginationDots() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(_images.length, (i) {
        final isActive = i == _currentPage;
        double size;
        if (i < 6) {
          size = _mainDotSize;
        } else if (i == 6) {
          size = _smallDotSize;
        } else {
          size = _tinyDotSize;
        }
        return Padding(
          padding: EdgeInsets.only(left: i == 0 ? 0 : s(_dotGap)),
          child: Container(
            width: s(size),
            height: s(size),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isActive ? _activeDotColor : _inactiveDotColor,
            ),
          ),
        );
      }),
    );
  }
}

enum _ChevronDirection { left }

class _ChevronPainter extends CustomPainter {
  _ChevronPainter({
    required this.strokeColor,
    required this.strokeWidth,
    required this.direction,
  });

  final Color strokeColor;
  final double strokeWidth;
  final _ChevronDirection direction;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = strokeColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.miter;

    final path = Path();
    if (direction == _ChevronDirection.left) {
      path.moveTo(size.width, 0);
      path.lineTo(0, size.height / 2);
      path.lineTo(size.width, size.height);
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _HeartPainter extends CustomPainter {
  _HeartPainter({required this.strokeColor, required this.strokeWidth});

  final Color strokeColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = strokeColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final w = size.width;
    final h = size.height;

    final path = Path();
    path.moveTo(w * 0.5, h * 0.9);
    path.cubicTo(w * 0.0, h * 0.55, w * -0.05, h * 0.1, w * 0.25, h * 0.05);
    path.cubicTo(w * 0.4, h * 0.0, w * 0.5, h * 0.15, w * 0.5, h * 0.25);
    path.cubicTo(w * 0.5, h * 0.15, w * 0.6, h * 0.0, w * 0.75, h * 0.05);
    path.cubicTo(w * 1.05, h * 0.1, w * 1.0, h * 0.55, w * 0.5, h * 0.9);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
