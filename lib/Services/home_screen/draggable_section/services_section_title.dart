import 'package:flutter/material.dart';

/// Shared title row for the new Services sheet sections.
class ServicesSectionTitle extends StatelessWidget {
  const ServicesSectionTitle({
    super.key,
    required this.title,
    required this.scale,
    this.showArrow = true,
  });

  final String title;
  final double scale;
  final bool showArrow;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 36 * scale),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 42 * scale,
                height: 1.0,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
          ),
          if (showArrow)
            Icon(Icons.chevron_right, size: 48 * scale, color: Colors.black),
        ],
      ),
    );
  }
}
