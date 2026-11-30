import 'package:flutter/material.dart';

/// Renders a duplicated-recommendation image from either a local asset path
/// or a future network URL, chosen purely from the source string.
///
/// - `assets/…` (today's Figma crops) → [Image.asset]
/// - `http://…` / `https://…` (future Laravel CDN image) → [Image.network]
///   with a loading placeholder and an error placeholder, so API-driven
///   products degrade gracefully while loading or offline.
///
/// Both render with the same [fit] so switching data sources never changes
/// the card layout. This widget belongs to the independent second
/// occurrence of the Page 2 UI (`lib/Shop/recommendation_duplicates/`) and
/// intentionally shares no code with the first occurrence's
/// `ProductCardImage`, keeping the two implementations separately
/// pluggable.
class DuplicateProductCardImage extends StatelessWidget {
  const DuplicateProductCardImage({
    super.key,
    required this.source,
    this.fit = BoxFit.fill,
    this.semanticLabel,
  });

  /// Asset path or absolute http(s) URL of the image.
  final String source;

  /// How the image should inscribe itself into its box.
  final BoxFit fit;

  /// Accessibility description of the image.
  final String? semanticLabel;

  /// Neutral placeholder shown while a network image loads or when any
  /// source fails to resolve. `#F1F3F5` (design-system grey family).
  static const Color _placeholderColor = Color(0xFFF1F3F5);

  static bool _isNetworkSource(String source) {
    final Uri? uri = Uri.tryParse(source);
    return uri != null &&
        (uri.scheme == 'http' || uri.scheme == 'https') &&
        uri.host.isNotEmpty;
  }

  Widget _placeholder() {
    return const ColoredBox(color: _placeholderColor);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final int? cacheWidth = _decodeExtent(context, constraints);
        if (_isNetworkSource(source)) {
          return Image.network(
            source,
            fit: fit,
            semanticLabel: semanticLabel,
            cacheWidth: cacheWidth,
            filterQuality: FilterQuality.medium,
            loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? progress) {
              return progress == null ? child : _placeholder();
            },
            errorBuilder: (BuildContext context, Object error, StackTrace? stackTrace) {
              return _placeholder();
            },
          );
        }
        return Image.asset(
          source,
          fit: fit,
          semanticLabel: semanticLabel,
          cacheWidth: cacheWidth,
          filterQuality: FilterQuality.medium,
          errorBuilder: (BuildContext context, Object error, StackTrace? stackTrace) {
            return _placeholder();
          },
        );
      },
    );
  }

  /// Decodes the asset at the card's laid-out width instead of its full
  /// source resolution. Height follows from the aspect ratio.
  int? _decodeExtent(BuildContext context, BoxConstraints constraints) {
    final double width = constraints.maxWidth;
    if (!width.isFinite || width <= 0) return null;
    return (width * MediaQuery.devicePixelRatioOf(context)).round();
  }
}
