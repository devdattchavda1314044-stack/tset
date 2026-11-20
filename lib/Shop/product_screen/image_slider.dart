import 'package:flutter/material.dart';

class ImageSlider extends StatefulWidget {
  const ImageSlider({super.key, required this.scale});

  final double scale;

  @override
  State<ImageSlider> createState() => _ImageSliderState();
}

class _ImageSliderState extends State<ImageSlider> {
  int _currentPage = 0;
  late final PageController _pageController;

  static const int _totalPages = 8;

  static const double _galleryHeight = 1007.08;
  static const double _paginationTop = 951.9;
  static const double _fadeTop = 983.43;
  static const double _fadeHeight = 98.54;
  static const double _specTop = 1007.08;
  static const double _specHeight = 147.81;
  static const double _totalHeight = 1174.6;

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

  static const Color _fadeBgStart = Color(0x00F5F5FA);
  static const Color _fadeBgEnd = Color(0xFFF5F5FA);

  static const Color _specBgFill = Color(0xFFFFFFFF);
  static const double _specRadius = 25.62;
  static const Color _specHeadingFill = Color(0xFFF1F2F7);
  static const double _specGap = 21.68;

  static const Color _viewDetailsFill = Color(0xFFE9FFEC);
  static const Color _viewDetailsStroke = Color(0xFF71A465);
  static const Color _viewDetailsText = Color(0xFF28850B);

  static const List<Map<String, String>> _specs = [
    {'label': 'No. of bulbs', 'value': '1'},
    {'label': 'Power Source', 'value': 'Button Cell'},
    {'label': 'Base Type', 'value': 'PVC'},
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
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
          SizedBox(
            width: s(1080),
            height: s(_galleryHeight),
            child: PageView.builder(
              controller: _pageController,
              itemCount: _totalPages,
              onPageChanged: (i) => setState(() => _currentPage = i),
              itemBuilder: (context, index) {
                return Image.asset(
                  'assets/shop/product_screen/product_main_photo.png',
                  width: s(1080),
                  height: s(_galleryHeight),
                  fit: BoxFit.cover,
                );
              },
            ),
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

          Positioned(
            left: 0,
            top: s(_fadeTop),
            child: Container(
              width: s(1080),
              height: s(_fadeHeight),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [_fadeBgStart, _fadeBgEnd],
                ),
              ),
            ),
          ),

          Positioned(
            left: s(33.5),
            top: s(_specTop),
            child: _buildSpecifications(),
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
      children: List.generate(_totalPages, (i) {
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

  Widget _buildSpecifications() {
    return Row(
      children: [
        ..._specs.map((spec) {
          final widths = [268.03, 295.62, 246.35];
          final idx = _specs.indexOf(spec);
          return Padding(
            padding: EdgeInsets.only(right: idx < _specs.length - 1 ? s(_specGap) : 0),
            child: _buildSpecCard(spec['label']!, spec['value']!, widths[idx]),
          );
        }),
        SizedBox(width: s(_specGap)),
        _buildViewDetailsButton(),
      ],
    );
  }

  Widget _buildSpecCard(String label, String value, double width) {
    return Container(
      width: s(width),
      height: s(_specHeight),
      decoration: BoxDecoration(
        color: _specBgFill,
        borderRadius: BorderRadius.circular(s(_specRadius)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: s(width),
            height: s(72.92),
            decoration: BoxDecoration(
              color: _specHeadingFill,
              borderRadius: BorderRadius.circular(s(_specRadius)),
            ),
            padding: EdgeInsets.symmetric(horizontal: s(17.74)),
            alignment: Alignment.centerLeft,
            child: Text(
              label,
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w700,
                fontSize: s(23.65),
                height: 1.3,
                color: const Color(0xFF333333),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: s(17.74), top: s(15.77)),
            child: Text(
              value,
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w400,
                fontSize: s(23.65),
                color: const Color(0xFF333333),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildViewDetailsButton() {
    return Container(
      width: s(139.93),
      height: s(_specHeight),
      decoration: BoxDecoration(
        color: _viewDetailsFill,
        borderRadius: BorderRadius.circular(s(_specRadius)),
        border: Border.all(color: _viewDetailsStroke, width: s(1.58)),
      ),
      child: Center(
        child: Text(
          'View\ndetails',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w700,
            fontSize: s(23.65),
            height: 1.5,
            color: _viewDetailsText,
          ),
        ),
      ),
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
