import 'package:flutter/material.dart';

import 'services_category_data.dart';

/// One individual category tile of the Services 4x4 grid.
///
/// All sizes are derived from the width of one grid cell so the icon, label
/// and optional badge scale together on every mobile width.
class ServicesCategoryItem extends StatelessWidget {
  const ServicesCategoryItem({
    super.key,
    required this.data,
    required this.cellWidth,
    this.onTap,
  });

  final ServicesCategoryData data;
  final double cellWidth;

  /// Optional tap handler. Only the "Show More" tile uses it, so every other
  /// category keeps its existing non-interactive behaviour.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final double iconSize = cellWidth * 0.32;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Image.asset(
              data.iconAsset,
              width: iconSize,
              height: iconSize,
              fit: BoxFit.contain,
              filterQuality: FilterQuality.high,
            ),
            SizedBox(height: cellWidth * 0.035),
            Text(
              data.label,
              textAlign: TextAlign.center,
              maxLines: 2,
              style: TextStyle(
                color: const Color(0xFF222222),
                fontSize: cellWidth * 0.12,
                fontWeight: FontWeight.w700,
                height: 1.12,
              ),
            ),
            if (data.badge != null) ...<Widget>[
              SizedBox(height: cellWidth * 0.018),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: cellWidth * 0.032,
                  vertical: cellWidth * 0.006,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFFE53935), width: 1),
                  borderRadius: BorderRadius.circular(2),
                ),
                child: Text(
                  data.badge!,
                  style: TextStyle(
                    color: const Color(0xFFE53935),
                    fontSize: cellWidth * 0.075,
                    fontWeight: FontWeight.w600,
                    height: 1.0,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
