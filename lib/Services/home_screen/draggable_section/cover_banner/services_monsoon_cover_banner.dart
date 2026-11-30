import 'package:flutter/material.dart';

/// Full-width monsoon promotional cover placed after the trending row.
///
/// The artwork is the uploaded 1200x300 image copied verbatim into Services
/// assets. Its native 4:1 aspect ratio keeps the banner compact and avoids
/// distortion or cropping of the text, clouds and airplane.
class ServicesMonsoonCoverBanner extends StatelessWidget {
  const ServicesMonsoonCoverBanner({super.key});

  static const String asset =
      'assets/services/draggable_section/cover_banner/services_monsoon_cover_banner.png';

  /// 1200 / 300 from the uploaded artwork.
  static const double aspectRatio = 4.0;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: AspectRatio(
        aspectRatio: aspectRatio,
        child: Image.asset(
          asset,
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.cover,
          alignment: Alignment.center,
          filterQuality: FilterQuality.high,
          semanticLabel:
              'Monsoon Special. Rain or Shine. We’ve Got You Covered!',
        ),
      ),
    );
  }
}
