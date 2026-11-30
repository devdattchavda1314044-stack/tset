import 'package:flutter/material.dart';

/// Which kind of media the Services advertisement area is currently showing.
enum ServicesAdvertisementMediaType { image, video }

/// Responsive media renderer for the Services "Grand Diwali Sale" banner.
///
/// Mirrors the Shop `AdvertisementMediaWidget` 1:1: the widget owns nothing
/// but presentation and paints its source edge-to-edge inside whatever width
/// it is given, with the height always derived from the native 400:68 aspect
/// ratio. No padding, no clipping tricks, no decoration on top of the artwork.
class ServicesAdvertisementMediaWidget extends StatelessWidget {
  const ServicesAdvertisementMediaWidget({
    super.key,
    this.type = ServicesAdvertisementMediaType.image,
    this.assetPath,
    this.videoUrl,
    this.semanticLabel,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.filterQuality = FilterQuality.high,
    this.placeholder,
    this.errorBuilder,
  }) : assert(
         type != ServicesAdvertisementMediaType.image || assetPath != null,
         'assetPath is required when type is ServicesAdvertisementMediaType.image.',
       ),
       assert(
         type != ServicesAdvertisementMediaType.video || videoUrl != null,
         'videoUrl is required when type is ServicesAdvertisementMediaType.video.',
       );

  /// Design width of the advertisement band in the source frame.
  static const double referenceWidth = 400.0;

  /// Design height of the advertisement band in the source frame.
  static const double referenceHeight = 68.0;

  /// Native aspect ratio (400:68 = 5.882...). Never approximate this.
  static const double referenceAspectRatio = referenceWidth / referenceHeight;

  /// Height the band should occupy at a given available [width].
  static double heightForWidth(double width) => width / referenceAspectRatio;

  final ServicesAdvertisementMediaType type;

  /// Bundled Services asset.
  final String? assetPath;

  /// Reserved for a future API video. Not played in this phase.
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
        // Height is always derived from the 400:68 ratio. An unbounded parent
        // must never be able to stretch or squash the artwork.
        final height = heightForWidth(width);

        return SizedBox(
          width: width,
          height: height,
          child: switch (type) {
            ServicesAdvertisementMediaType.image => _buildImage(),
            ServicesAdvertisementMediaType.video => _buildVideoPlaceholder(),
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

  /// Placeholder branch mirroring the Shop contract for a future video source.
  Widget _buildVideoPlaceholder() {
    return placeholder ??
        ColoredBox(
          color: const Color(0xFFAC2852),
          child: Center(
            child: Icon(
              Icons.play_circle_outline_rounded,
              size: 24,
              color: const Color(0xFFFDF3DB).withValues(alpha: 0.85),
            ),
          ),
        );
  }
}
