import 'package:flutter/material.dart';

import 'services_trending_data.dart';

/// Horizontally scrolling trending category card: image, name and grey count.
class ServicesTrendingCard extends StatelessWidget {
  const ServicesTrendingCard({
    super.key,
    required this.item,
    required this.width,
    required this.height,
    required this.scale,
  });

  final ServicesTrendingCategory item;
  final double width;
  final double height;
  final double scale;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: SizedBox(
        width: width,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            ClipRRect(
              borderRadius: BorderRadius.circular(
                ServicesTrendingData.cornerRadius * scale,
              ),
              child: Image.asset(
                item.asset,
                width: width,
                height: height,
                fit: BoxFit.cover,
                filterQuality: FilterQuality.high,
                semanticLabel: item.name,
              ),
            ),
            SizedBox(height: ServicesTrendingData.imageToName * scale),
            Text(
              item.name,
              style: TextStyle(
                fontSize: 36 * scale,
                height: 1.0,
                fontWeight: FontWeight.w400,
                color: Colors.black,
              ),
            ),
            SizedBox(height: ServicesTrendingData.nameToCount * scale),
            Text(
              item.searches,
              style: TextStyle(
                fontSize: 28 * scale,
                height: 1.0,
                fontWeight: FontWeight.w400,
                color: const Color(0xFF757575),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
