import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'startup_sponsor_brands.dart';

/// Foreground interactive and content overlays for Figma header section `3:13140`.
///
/// Overlaid on top of the single decorative background image at exact Figma coordinates.
class StartupHeaderForeground extends StatelessWidget {
  const StartupHeaderForeground({
    super.key,
    required this.scale,
    this.onBack,
  });

  final double scale;
  final VoidCallback? onBack;

  static const String backIconAsset = 'assets/startup/header/back_icon.svg';
  static const String searchIconAsset = 'assets/startup/header/search_icon.svg';
  static const String addressArrowAsset =
      'assets/startup/header/address_arrow.svg';
  static const String titleAsset =
      'assets/startup/header/nextgen_market_title.png';
  static const String poweredByAsset =
      'assets/startup/header/powered_by_text.png';

  // Title exported dimensions (1987x255 @3x -> 662.33 x 85 in Figma 1x px)
  static const double titleFigmaW = 1987.0 / 3.0;
  static const double titleFigmaH = 255.0 / 3.0;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: <Widget>[
        _buildBackButton(context),
        _buildAddress(),
        _buildSearchButton(),
        _buildTitle(),
        _buildPoweredBy(),
        StartupSponsorBrands(scale: scale),
      ],
    );
  }

  /// Navigation action `3:13249` @34,127 — 112×112.
  Widget _buildBackButton(BuildContext context) {
    return Positioned(
      left: 34 * scale,
      top: 127 * scale,
      width: 112 * scale,
      height: 112 * scale,
      child: Material(
        color: const Color(0xFF3F2437),
        shape: const CircleBorder(
          side: BorderSide(color: Color(0xFF664056), width: 1),
        ),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: () {
            if (onBack != null) {
              onBack!();
              return;
            }
            final NavigatorState navigator = Navigator.of(context);
            if (navigator.canPop()) {
              navigator.pop();
            }
          },
          child: Center(
            child: SizedBox(
              width: 48 * scale,
              height: 48 * scale,
              child: SvgPicture.asset(
                backIconAsset,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Delivery address `3:13251` @181,129 — 714×108.
  Widget _buildAddress() {
    return Positioned(
      left: 181 * scale,
      top: 129 * scale,
      width: 714 * scale,
      height: 108 * scale,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: const Color(0xFF3F2437),
          borderRadius: BorderRadius.circular(60 * scale),
          border: Border.all(color: const Color(0xFF694052), width: 1 * scale),
        ),
        child: Stack(
          children: <Widget>[
            Positioned(
              left: 34 * scale,
              top: 12 * scale,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  Text(
                    'Delivering to Home',
                    style: TextStyle(
                      fontFamily: 'Nunito Sans',
                      fontWeight: FontWeight.w900,
                      fontSize: 36 * scale,
                      height: 43 / 36,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(width: 8 * scale),
                  SvgPicture.asset(
                    addressArrowAsset,
                    width: 22 * scale,
                    height: 11 * scale,
                    fit: BoxFit.contain,
                  ),
                ],
              ),
            ),
            Positioned(
              left: 34 * scale,
              top: 61 * scale,
              width: 640 * scale,
              height: 36 * scale,
              child: Text(
                'B/h nature park, 130 manas shanti...',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontFamily: 'Nunito Sans',
                  fontWeight: FontWeight.w400,
                  fontSize: 30 * scale,
                  height: 36 / 30,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Navigation action `3:13255` @926,127 — 112×112.
  Widget _buildSearchButton() {
    return Positioned(
      left: 926 * scale,
      top: 127 * scale,
      width: 112 * scale,
      height: 112 * scale,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          color: Color(0xFF3F2437),
          shape: BoxShape.circle,
          border: Border.fromBorderSide(
            BorderSide(color: Color(0xFF664056), width: 1),
          ),
        ),
        child: Center(
          child: SizedBox(
            width: 48 * scale,
            height: 48 * scale,
            child: SvgPicture.asset(
              searchIconAsset,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }

  /// Campaign title `3:13261` @210,280.
  Widget _buildTitle() {
    return Positioned(
      left: 210 * scale,
      top: 280 * scale,
      width: titleFigmaW * scale,
      height: titleFigmaH * scale,
      child: Image.asset(
        titleAsset,
        fit: BoxFit.contain,
        filterQuality: FilterQuality.high,
      ),
    );
  }

  /// Sponsor introduction `3:13272` @410,473 — 260×33.
  Widget _buildPoweredBy() {
    return Positioned(
      left: 410 * scale,
      top: 473 * scale,
      width: 260 * scale,
      height: 33 * scale,
      child: Image.asset(
        poweredByAsset,
        fit: BoxFit.contain,
        alignment: Alignment.center,
        filterQuality: FilterQuality.high,
      ),
    );
  }
}
