import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

/// Where one image comes from.
///
/// [asset] is always the artwork the app ships with; [url] is the server's
/// override, when there is one. Keeping both is what makes remote media safe:
/// the bundled asset is the placeholder while a URL loads *and* the error
/// widget if it fails, so a slot is never blank, never flashes, and never
/// shifts the layout.
///
/// See UDUR Backend Docs/11-home-sdui-build.md §8.
@immutable
class MediaRef {
  const MediaRef({this.asset, this.url});

  /// The compiled-in default (H4): what the app renders with no network.
  const MediaRef.bundled(String path)
      : asset = path,
        url = null;

  final String? asset;
  final String? url;

  bool get hasRemote => url != null && url!.isNotEmpty;

  /// Reads a server value while keeping [fallback]'s bundled asset.
  ///
  /// Accepts either a bare string or `{"url": "..."}`, because the payload
  /// uses both shapes (§5). §5 also requires absolute URLs, so a relative
  /// path, an empty string or the wrong type is treated as absent rather than
  /// guessed at — the bundled asset is always the safer answer.
  static MediaRef fromJson(Object? value, {required MediaRef fallback}) {
    String? url;

    if (value is String) {
      url = value;
    } else if (value is Map) {
      final Object? candidate = value['url'];
      if (candidate is String) url = candidate;
    }

    if (url == null || !_isAbsolute(url)) return fallback;

    return MediaRef(asset: fallback.asset, url: url);
  }

  static bool _isAbsolute(String url) {
    final Uri? uri = Uri.tryParse(url);
    return uri != null && (uri.isScheme('http') || uri.isScheme('https'));
  }

  /// Renders at a fixed box, remote when there is a URL, bundled otherwise.
  Widget build({
    double? width,
    double? height,
    BoxFit fit = BoxFit.contain,
    // Alignment, not AlignmentGeometry: CachedNetworkImage narrows it.
    Alignment alignment = Alignment.center,
  }) {
    final Widget local = asset == null
        ? SizedBox(width: width, height: height)
        : Image.asset(
            asset!,
            width: width,
            height: height,
            fit: fit,
            alignment: alignment,
          );

    if (!hasRemote) return local;

    return CachedNetworkImage(
      imageUrl: url!,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      // The bundled asset is both the placeholder and the error widget, so a
      // slow or failed fetch shows the app's own art rather than a gap.
      placeholder: (context, url) => local,
      errorWidget: (context, url, error) => local,
      fadeInDuration: const Duration(milliseconds: 120),
    );
  }

  @override
  bool operator ==(Object other) =>
      other is MediaRef && other.asset == asset && other.url == url;

  @override
  int get hashCode => Object.hash(asset, url);
}
