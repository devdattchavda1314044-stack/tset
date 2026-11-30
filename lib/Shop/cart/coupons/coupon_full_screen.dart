import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../shared/widgets/skeleton_loading/skeleton_loading.dart';
import '../../skeletons/shop_skeletons.dart';
import 'coupon_item.dart';
import 'coupon_model.dart';

class CouponFullScreen extends StatefulWidget {
  const CouponFullScreen({super.key, this.coupons = const <Coupon>[]});

  final List<Coupon> coupons;

  static bool _isOpening = false;

  static Future<void> show(
    BuildContext context, {
    List<Coupon> coupons = const <Coupon>[],
  }) {
    if (_isOpening) return Future<void>.value();
    _isOpening = true;
    return Navigator.of(context)
        .push<void>(
          PageRouteBuilder<void>(
            fullscreenDialog: true,
            pageBuilder: (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
            ) {
              return CouponFullScreen(coupons: coupons);
            },
            transitionsBuilder: (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
              Widget child,
            ) {
              return FadeTransition(opacity: animation, child: child);
            },
          ),
        )
        .whenComplete(() => _isOpening = false);
  }

  @override
  State<CouponFullScreen> createState() => _CouponFullScreenState();
}

class _CouponFullScreenState extends State<CouponFullScreen> {
  static const double referenceWidth = 1080;

  final TextEditingController _codeController = TextEditingController();
  final FocusNode _codeFocus = FocusNode();
  String? _errorText;

  @override
  void dispose() {
    _codeController.dispose();
    _codeFocus.dispose();
    super.dispose();
  }

  void _applyCode() {
    final String code = _codeController.text.trim();
    if (code.isEmpty) {
      setState(() => _errorText = 'Enter a coupon code');
      return;
    }
    setState(() => _errorText = null);
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Coupon application is not available. No cart coupon state or repository is wired yet.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double s = MediaQuery.sizeOf(context).width / referenceWidth;
    final double bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    return ScreenSkeletonGate(
      skeleton: const CouponScreenSkeleton(),
      child: Scaffold(
      backgroundColor: const Color(0xFFF5F6FB),
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            SizedBox(
              height: 136 * s,
              width: double.infinity,
              child: ColoredBox(
                color: Colors.white,
                child: Stack(
                  children: <Widget>[
                    Positioned(
                      left: 34 * s,
                      top: 12 * s,
                      child: GestureDetector(
                        onTap: () => Navigator.of(context).maybePop(),
                        behavior: HitTestBehavior.opaque,
                        child: Container(
                          width: 112 * s,
                          height: 112 * s,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: const Color(0xFFF0F0F2),
                              width: 2 * s,
                            ),
                          ),
                          child: CustomPaint(
                            size: Size.square(50 * s),
                            painter: _BackArrowPainter(scale: s),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 180 * s,
                      top: 44 * s,
                      child: Text(
                        'Coupons',
                        style: TextStyle(
                          color: const Color(0xFF363636),
                          fontFamily: 'Montserrat',
                          fontSize: 34 * s,
                          fontWeight: FontWeight.w600,
                          height: 48.64 / 34,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(33 * s, 32 * s, 33 * s, 0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Expanded(
                    child: TextField(
                      controller: _codeController,
                      focusNode: _codeFocus,
                      textCapitalization: TextCapitalization.characters,
                      inputFormatters: <TextInputFormatter>[
                        FilteringTextInputFormatter.allow(
                          RegExp(r'[A-Za-z0-9]'),
                        ),
                        LengthLimitingTextInputFormatter(20),
                      ],
                      onChanged: (_) {
                        if (_errorText != null) {
                          setState(() => _errorText = null);
                        }
                      },
                      onSubmitted: (_) => _applyCode(),
                      style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontSize: 30 * s,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF363636),
                      ),
                      decoration: InputDecoration(
                        hintText: 'Enter coupon code',
                        hintStyle: TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: 28 * s,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF69778B),
                        ),
                        errorText: _errorText,
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 28 * s,
                          vertical: 28 * s,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(28 * s),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(28 * s),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(28 * s),
                          borderSide: BorderSide(
                            color: const Color(0xFF2874ED),
                            width: 2 * s,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 16 * s),
                  SizedBox(
                    height: 96 * s,
                    child: ElevatedButton(
                      onPressed: _applyCode,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF328616),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: EdgeInsets.symmetric(horizontal: 36 * s),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(28 * s),
                        ),
                      ),
                      child: Text(
                        'Apply',
                        style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: 30 * s,
                          fontWeight: FontWeight.w700,
                          height: 40 / 30,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 32 * s),
            Expanded(
              child: widget.coupons.isEmpty
                  ? Padding(
                      padding: EdgeInsets.only(bottom: bottomInset),
                      child: Center(
                        child: Text(
                          'No coupons available',
                          style: TextStyle(
                            fontFamily: 'Montserrat',
                            fontSize: 30 * s,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFF69778B),
                          ),
                        ),
                      ),
                    )
                  : ListView.separated(
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      padding: EdgeInsets.fromLTRB(
                        33 * s,
                        0,
                        33 * s,
                        32 * s + bottomInset,
                      ),
                      itemCount: widget.coupons.length,
                      separatorBuilder: (_, _) => SizedBox(height: 20 * s),
                      itemBuilder: (BuildContext context, int index) {
                        return CouponItem(coupon: widget.coupons[index]);
                      },
                    ),
            ),
          ],
        ),
      ),
    ),
    );
  }
}

class _BackArrowPainter extends CustomPainter {
  const _BackArrowPainter({required this.scale});

  final double scale;

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = const Color(0xFF363636)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.6 * scale
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final Path path = Path()
      ..moveTo(41.67 * scale, 25 * scale)
      ..lineTo(8.33 * scale, 25 * scale)
      ..moveTo(8.33 * scale, 25 * scale)
      ..lineTo(25 * scale, 8.33 * scale)
      ..moveTo(8.33 * scale, 25 * scale)
      ..lineTo(25 * scale, 41.67 * scale);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _BackArrowPainter oldDelegate) =>
      oldDelegate.scale != scale;
}
