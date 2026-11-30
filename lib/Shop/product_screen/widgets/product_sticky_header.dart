import 'package:flutter/material.dart';

class ProductStickyHeader extends StatelessWidget {
  const ProductStickyHeader({
    super.key,
    required this.visible,
    required this.productName,
    required this.scale,
    this.onBack,
  });

  final bool visible;
  final String productName;
  final double scale;
  final VoidCallback? onBack;

  double s(double v) => v * scale;

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return IgnorePointer(
      ignoring: !visible,
      child: AnimatedSlide(
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeInOutCubic,
        offset: visible ? Offset.zero : const Offset(0, -0.6),
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 240),
          curve: Curves.easeInOutCubic,
          opacity: visible ? 1.0 : 0.0,
          child: Container(
            padding: EdgeInsets.only(
              top: topPadding + s(14.0),
              bottom: s(16.0),
              left: s(28.0),
              right: s(28.0),
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.07),
                  blurRadius: s(18.0),
                  offset: Offset(0, s(4.0)),
                ),
              ],
              border: Border(
                bottom: BorderSide(
                  color: const Color(0xFFF0F1F5),
                  width: s(1.0),
                ),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    if (onBack != null) {
                      onBack!();
                    } else if (Navigator.canPop(context)) {
                      Navigator.pop(context);
                    }
                  },
                  behavior: HitTestBehavior.opaque,
                  child: Container(
                    width: s(88.0),
                    height: s(88.0),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFFF3F4F8),
                      border: Border.all(
                        color: const Color(0xFFE5E8F0),
                        width: s(1.0),
                      ),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.arrow_back_ios_new_rounded,
                        size: s(36.0),
                        color: const Color(0xFF333333),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: s(22.0)),
                Expanded(
                  child: Text(
                    productName.replaceAll('\n', ' '),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: s(48.0),
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF222222),
                      letterSpacing: -0.2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
