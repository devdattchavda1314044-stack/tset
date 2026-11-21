import 'package:flutter/material.dart';

import '../sdui/home_config.dart';
import '../sdui/home_config_defaults.dart';
import '../sdui/media_ref.dart';

/// Background widget for the festive Header, rendered as a single PNG asset
/// exported from Figma (frame 98:4). The original logical size of the source
/// frame is 400 x 224 px; the asset is the 2x rasterisation (800 x 448 px).
///
/// Server-driven since Step 3 of 11-home-sdui-build.md: [background] may carry
/// a remote image, GIF or gradient. With none, this renders exactly the
/// bundled export it always did (H4).
class HeaderBackground extends StatelessWidget {
  const HeaderBackground({super.key, this.background});

  final BackgroundSpec? background;

  static const double width = 400.0;
  static const double height = 224.0;

  @override
  Widget build(BuildContext context) {
    final BackgroundSpec spec =
        background ?? HomeConfigDefaults.header.background;

    if (spec.isGradient) {
      return SizedBox(
        width: width,
        height: height,
        child: DecoratedBox(decoration: BoxDecoration(gradient: spec.gradient)),
      );
    }

    // A non-gradient spec with no media would be a parse bug; the bundled
    // export is the only sensible answer, and it is what shipped before.
    final MediaRef? media =
        spec.media ?? HomeConfigDefaults.header.background.media;

    return SizedBox(
      width: width,
      height: height,
      child: media == null
          ? const SizedBox.shrink()
          : media.build(width: width, height: height, fit: BoxFit.contain),
    );
  }
}
