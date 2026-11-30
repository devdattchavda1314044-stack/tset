import 'package:flutter/material.dart';

import 'services_rent_data.dart';

/// Rent & Hire card with the reference image and its two-line black label.
class ServicesRentCard extends StatelessWidget {
  const ServicesRentCard({
    super.key,
    required this.item,
    required this.width,
    required this.height,
    required this.scale,
  });

  final ServicesRentItem item;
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
                ServicesRentData.cornerRadius * scale,
              ),
              child: Image.asset(
                item.asset,
                width: width,
                height: height,
                fit: BoxFit.cover,
                filterQuality: FilterQuality.high,
                semanticLabel: item.label.replaceAll('\n', ' '),
              ),
            ),
            SizedBox(height: ServicesRentData.imageToLabel * scale),
            Text(
              item.label,
              style: TextStyle(
                fontSize: 36 * scale,
                height: 1.1,
                fontWeight: FontWeight.w400,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
