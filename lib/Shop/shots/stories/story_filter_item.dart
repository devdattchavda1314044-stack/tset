import 'package:flutter/material.dart';

class StoryFilterItem extends StatelessWidget {
  const StoryFilterItem({
    super.key,
    this.onTap,
    this.isActive = false,
  });

  final VoidCallback? onTap;
  final bool isActive;

  static const double itemWidth = 60.0;
  static const double itemHeight = 86.0;
  static const double avatarSize = 52.0;
  static const double ringSize = 60.0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: SizedBox(
        width: itemWidth,
        height: itemHeight,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Container(
              width: ringSize,
              height: ringSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isActive
                      ? const Color(0xFFFF3870)
                      : const Color(0xFF51515A),
                  width: 1.7,
                ),
              ),
              child: Center(
                child: Container(
                  width: avatarSize,
                  height: avatarSize,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFF222226),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.tune_rounded,
                      size: 22.0,
                      color: isActive
                          ? const Color(0xFFFF3870)
                          : const Color(0xFFFFFFFF),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 6.0),
            const SizedBox(
              width: itemWidth,
              child: Text(
                'Filters',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 11.0,
                  fontWeight: FontWeight.w500,
                  height: 16.0 / 11.0,
                  color: Color(0xFFEEEEEF),
                  letterSpacing: 0,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
