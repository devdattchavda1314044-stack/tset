import 'package:flutter/material.dart';

import 'services_advertisement_media_widget.dart';

/// Services "Grand Diwali Sale" advertisement band that sits directly beneath
/// the Services header.
///
/// Mirrors the Shop `AdvertisementSection` exactly in geometry and flow:
/// - Source frame: 400 x 68 px ("01 · Grand Diwali sale")
/// - Responsive height derived from the native 400:68 aspect ratio
/// - Edge-to-edge artwork, no padding, no decoration on top
///
/// The artwork is an independent Services copy of the original Shop banner,
/// used without any color change or image editing. The title, subtitle, red
/// background and glow, gold diyas, dotted border, dimensions and aspect ratio
/// are preserved pixel-for-pixel.
class ServicesAdvertisementSection extends StatelessWidget {
  const ServicesAdvertisementSection({
    super.key,
    this.type = ServicesAdvertisementMediaType.image,
    this.assetPath = defaultAssetPath,
    this.videoUrl,
    this.semanticLabel = 'Grand Diwali Sale advertisement',
  });

  /// 1x Services asset (400x68 band) derived from the Shop artwork.
  static const String defaultAssetPath =
      'assets/services/festive/advertisement/services_grand_diwali_advertisement.png';

  final ServicesAdvertisementMediaType type;
  final String assetPath;
  final String? videoUrl;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return ServicesAdvertisementMediaWidget(
      type: type,
      assetPath: assetPath,
      videoUrl: videoUrl,
      semanticLabel: semanticLabel,
      fit: BoxFit.cover,
      alignment: Alignment.center,
    );
  }
}
