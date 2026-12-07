import 'package:flutter/material.dart';

import 'services_slider_data.dart';

/// One Services promotional slide: heading, supporting copy, CTA and artwork.
///
/// Geometry, typography, overlay gradient and artwork placement mirror the
/// Shop promotional slider exactly.
class ServicesSliderSlide extends StatelessWidget {
  const ServicesSliderSlide({
    super.key,
    required this.data,
    required this.scale,
  });

  final ServicesSliderSlideData data;

  /// Scale based on the 400px reference width used by the Home sections.
  final double scale;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8.0),
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          Image.asset(
            data.imageAsset,
            fit: BoxFit.cover,
            alignment: data.imageAlignment,
            filterQuality: FilterQuality.medium,
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: <Color>[
                  data.gradientStart,
                  data.gradientStart.withValues(alpha: 0.94),
                  data.gradientEnd.withValues(alpha: 0.12),
                ],
                stops: const <double>[0.0, 0.52, 1.0],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(
              16 * scale,
              12 * scale,
              84 * scale,
              12 * scale,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  data.eyebrow,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'Nunito Sans',
                    fontWeight: FontWeight.w700,
                    fontSize: 9.5 * scale,
                    letterSpacing: 1.2 * scale,
                    color: Colors.white.withValues(alpha: 0.85),
                  ),
                ),
                SizedBox(height: 6 * scale),
                Text(
                  data.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'Nunito Sans',
                    fontWeight: FontWeight.w900,
                    fontSize: 21 * scale,
                    height: 1.1,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 5 * scale),
                Text(
                  data.subtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'Nunito Sans',
                    fontWeight: FontWeight.w500,
                    fontSize: 11 * scale,
                    height: 1.25,
                    color: Colors.white.withValues(alpha: 0.82),
                  ),
                ),
                SizedBox(height: 9 * scale),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12 * scale,
                    vertical: 6 * scale,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(4.0),
                  ),
                  child: Text(
                    data.ctaLabel,
                    style: TextStyle(
                      fontFamily: 'Nunito Sans',
                      fontWeight: FontWeight.w700,
                      fontSize: 10 * scale,
                      height: 1.0,
                      color: data.gradientStart,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
