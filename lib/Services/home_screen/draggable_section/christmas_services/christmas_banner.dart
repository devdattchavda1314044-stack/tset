import 'package:flutter/material.dart';

import 'christmas_services_style.dart';

/// Full-width Christmas artwork extracted from the supplied reference.
///
/// The image includes the original cream top, gold ornament border, red
/// gradient, decorations and the "GET READY TO CELEBRATE CHRISTMAS" lettering.
class ChristmasBanner extends StatelessWidget {
  const ChristmasBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : ChristmasServicesStyle.referenceWidth;
        final double height = width / ChristmasServicesStyle.bannerAspectRatio;
        final double devicePixelRatio = MediaQuery.devicePixelRatioOf(context);

        return RepaintBoundary(
          child: SizedBox(
            width: width,
            height: height,
            child: Image.asset(
              ChristmasServicesStyle.bannerAsset,
              width: width,
              height: height,
              fit: BoxFit.fill,
              cacheWidth: (width * devicePixelRatio)
                  .round()
                  .clamp(1, 2160)
                  .toInt(),
              gaplessPlayback: true,
              filterQuality: FilterQuality.medium,
              errorBuilder:
                  (BuildContext context, Object error, StackTrace? stackTrace) {
                    return const _BannerFallback();
                  },
            ),
          ),
        );
      },
    );
  }
}

class _BannerFallback extends StatelessWidget {
  const _BannerFallback();

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: <Color>[
            Color(0xFFFDF3DD),
            Color(0xFF8D1224),
            Color(0xFF6D0B1A),
          ],
          stops: <double>[0, 0.34, 1],
        ),
      ),
      child: Center(
        child: Text(
          'CHRISTMAS',
          style: TextStyle(
            fontFamily: 'serif',
            fontSize: 28,
            fontWeight: FontWeight.w700,
            color: Color(0xFFF4DDA6),
          ),
        ),
      ),
    );
  }
}
