import 'package:flutter/material.dart';

/// Which kind of media the Advertisement area is currently showing.
enum AdvertisementMediaType { image, video }

/// Responsive media renderer for the Grand Diwali Sale advertisement band.
///
/// The widget owns nothing but presentation: it takes a source and a design
/// aspect ratio and paints it edge-to-edge inside whatever width it is given.
/// No padding, no clipping tricks, no decoration on top of the artwork.
///
/// Current usage: a static asset image.
/// Future usage: an API-provided video URL will be passed through
/// [videoUrl] with [type] set to [AdvertisementMediaType.video]. The video
/// branch is intentionally a placeholder for Phase 3.2.2+ and does not
/// perform any network or player work yet.
class AdvertisementMediaWidget extends StatelessWidget {
  const AdvertisementMediaWidget({
    super.key,
    this.type = AdvertisementMediaType.image,
    this.assetPath,
    this.videoUrl,
    this.semanticLabel,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.filterQuality = FilterQuality.high,
    this.placeholder,
    this.errorBuilder,
  }) : assert(
         type != AdvertisementMediaType.image || assetPath != null,
         'assetPath is required when type is AdvertisementMediaType.image.',
       ),
       assert(
         type != AdvertisementMediaType.video || videoUrl != null,
         'videoUrl is required when type is AdvertisementMediaType.video.',
       );

  /// Design width of the advertisement band in the Figma frame (2:2).
  static const double referenceWidth = 400.0;

  /// Design height of the advertisement band in the Figma frame (2:2).
  static const double referenceHeight = 68.0;

  /// Figma aspect ratio (400:68 = 5.882...). Never approximate this.
  static const double referenceAspectRatio = referenceWidth / referenceHeight;

  /// Height the band should occupy at a given available [width].
  static double heightForWidth(double width) => width / referenceAspectRatio;

  final AdvertisementMediaType type;

  /// Bundled asset shown today.
  final String? assetPath;

  /// Reserved for the future API video. Not played in this phase.
  final String? videoUrl;

  final String? semanticLabel;
  final BoxFit fit;
  final Alignment alignment;
  final FilterQuality filterQuality;
  final Widget? placeholder;
  final Widget Function(BuildContext, Object, StackTrace?)? errorBuilder;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final hasBoundedWidth = constraints.maxWidth.isFinite;
        final width = hasBoundedWidth ? constraints.maxWidth : referenceWidth;
        // Height is always derived from the Figma 400:68 ratio. An unbounded
        // parent must never be able to stretch or squash the artwork.
        final height = heightForWidth(width);

        return SizedBox(
          width: width,
          height: height,
          child: switch (type) {
            AdvertisementMediaType.image => _buildImage(),
            AdvertisementMediaType.video => _buildVideoPlaceholder(),
          },
        );
      },
    );
  }

  Widget _buildImage() {
    return Image.asset(
      assetPath!,
      width: double.infinity,
      height: double.infinity,
      fit: fit,
      alignment: alignment,
      filterQuality: filterQuality,
      semanticLabel: semanticLabel,
      errorBuilder: errorBuilder,
    );
  }

  /// Placeholder branch. Phase 3.2.2+ will swap this for a video player
  /// driven by [videoUrl]; the surrounding contract stays the same.
  Widget _buildVideoPlaceholder() {
    return placeholder ??
        ColoredBox(
          color: const Color(0xFFFDF3DB),
          child: Center(
            child: Icon(
              Icons.play_circle_outline_rounded,
              size: 24,
              color: const Color(0xFFAC2852).withValues(alpha: 0.55),
            ),
          ),
        );
  }
}
