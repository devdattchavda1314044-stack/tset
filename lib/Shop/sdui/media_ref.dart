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

  /// Reads one image, keeping [fallback]'s bundled asset when there is a URL.
  ///
  /// Three shapes come through here, two trusted and one the panel's:
  ///
  /// * a map with a `url` — the media library's payload (the server). §5
  ///   requires the URL to be absolute, and [fallback]'s bundled asset is
  ///   kept behind it as the placeholder and error image.
  /// * a bare `http(s)` string — the same, the shape a hand-written payload
  ///   uses (§5).
  /// * a bundled asset path — a scheme-less string rooted at `assets/` (or
  ///   `packages/`), which is what the compiled-in default payload carries
  ///   (12-sdui-generic-catalogue.md §2, H4 reframed). It renders the bundled
  ///   art on its own, with no network — the half of H4 that lets a generic
  ///   block be the tier-3 fallback rather than only the bespoke widgets it
  ///   replaces.
  ///
  /// Anything else — a relative path, a `file:`/`javascript:` URI, the wrong
  /// type — is absent rather than guessed at, exactly as before.
  static MediaRef fromJson(Object? value, {required MediaRef fallback}) {
    if (value is Map) {
      final Object? urlCandidate = value['url'];
      if (urlCandidate is String && _isAbsolute(urlCandidate)) {
        return MediaRef(asset: fallback.asset, url: urlCandidate);
      }
      final Object? assetCandidate = value['asset'];
      if (assetCandidate is String && _isAssetPath(assetCandidate)) {
        return MediaRef(asset: assetCandidate);
      }
      return fallback;
    }

    if (value is String) {
      if (_isAbsolute(value)) return MediaRef(asset: fallback.asset, url: value);
      if (_isAssetPath(value)) return MediaRef(asset: value);
    }

    return fallback;
  }

  static bool _isAbsolute(String url) {
    final Uri? uri = Uri.tryParse(url);
    return uri != null && (uri.isScheme('http') || uri.isScheme('https'));
  }

  /// A Flutter asset path the app ships with: scheme-less and rooted at
  /// `assets/` (or `packages/`). A relative path, anything with a scheme, or
  /// the wrong shape is not an asset and is treated as absent — the same
  /// fail-soft as an unparseable URL, so a payload cannot talk a block into
  /// loading something that is not bundled art.
  static bool _isAssetPath(String value) {
    if (value.isEmpty) return false;
    final Uri? uri = Uri.tryParse(value);
    if (uri != null && uri.scheme.isNotEmpty) return false;
    return value.startsWith('assets/') || value.startsWith('packages/');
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
