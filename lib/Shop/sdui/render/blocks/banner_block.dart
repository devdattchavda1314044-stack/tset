import 'package:flutter/material.dart';

import '../../media_ref.dart';
import '../section_model.dart';
import '../style_tokens.dart';

/// The first generic catalogue block
/// (12-sdui-generic-catalogue.md §5, step E).
///
/// One piece of artwork across the width, with optional copy over it and an
/// optional tap target. The home screen has two bespoke banners already
/// (`AdvertisementSection`, `WeekendPartyDealsBanner`); this is the shape both
/// collapse into, and it is placeable as often as an editor likes, on any
/// surface, styled differently in each place.
///
/// ## Responsive by reflow, not by scale
///
/// Nothing here multiplies a design-time constant by
/// `screenWidth / referenceWidth`. That is the `_DesignScale` approach in
/// `udur-customer/demo/`, which pinned that app to 360dp and is the specific
/// trap doc 12 §10.3 names: it turns a tablet into a magnified phone, grows
/// text past its line height, and leaves a small screen illegible.
///
/// Instead:
///
/// * the artwork takes the width it is given and derives its height from the
///   `aspect` token, so a wider screen gets a wider, shorter banner — not a
///   bigger one;
/// * copy uses fixed type sizes and real padding, so it wraps and ellipsises
///   rather than scaling;
/// * every size is either a fixed logical value or a fraction of the incoming
///   constraints, never a ratio against a reference width.
///
/// ## Media
///
/// The artwork goes through [MediaRef], so the bundled asset is both the
/// placeholder while the URL loads and the error widget if it fails. A blank
/// slot on a failed fetch is a bug, not a degradation.
///
/// A block with no usable media renders **nothing at all** — not a grey box,
/// not a spinner. An editor who has added a banner and not yet chosen its
/// artwork should see no banner, and a half-finished block published by
/// accident should cost nothing on screen.
class BannerBlock extends StatelessWidget {
  const BannerBlock({
    super.key,
    required this.section,
    this.onAction,
  });

  /// The parsed block: `config` carries the content, `style` the tokens.
  final SectionModel section;

  /// Invoked with the block's `action` map when the banner is tapped. Null
  /// means taps do nothing, which is also what an absent action means.
  final void Function(Map<String, Object?> action)? onAction;

  /// The artwork the app ships with, used whenever the server's URL is still
  /// loading or broken.
  ///
  /// It is the existing advertisement band's art on purpose: this block is
  /// what that band becomes, so its bundled fallback is the thing it is
  /// replacing rather than a generic placeholder.
  static const String fallbackAsset =
      'assets/shop/festive/advertisement/grand_diwali_advertisement.png';

  /// The shape a banner takes when the payload names no `aspect`.
  ///
  /// This is the *token's* default, not a second one of the block's own, and
  /// that distinction cost a bug worth recording. The block first carried its
  /// own 16:9 fallback while the token defaulted to `1:1`. Because the server
  /// strips any token equal to its default, an editor who explicitly chose
  /// `1:1` published nothing at all — and the block then applied its own
  /// landscape fallback. An explicit choice was unreachable.
  ///
  /// There is now one default, shared by `StyleTokens::vocabulary()` and
  /// [AspectToken], so absent and explicit agree by construction.
  ///
  /// It matters that there is *some* definite answer: without one the height
  /// would come from the image's intrinsic size, which differs between the
  /// bundled asset and the remote one — so the band would resize the moment
  /// the fetch landed, which is exactly the layout shift [MediaRef] exists to
  /// prevent.
  static const AspectToken defaultAspect = AspectToken.sixteenNine;

  Map<String, Object?> get _config => section.config;

  String? _text(String key) {
    final Object? value = _config[key];
    if (value is! String) return null;
    final String trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  /// The artwork, or null when there is nothing usable to draw.
  ///
  /// The bundled asset is only attached to a banner that *has* a server URL.
  /// A banner with no media at all is not a banner, so it must not fall back
  /// to the app's art and pretend to be one — that would put the Diwali
  /// advert on screen because somebody clicked "Add a banner".
  MediaRef? get _media {
    final MediaRef resolved = MediaRef.fromJson(
      _config['media'],
      fallback: const MediaRef(),
    );

    if (!resolved.hasRemote) return null;

    return MediaRef(asset: fallbackAsset, url: resolved.url);
  }

  Map<String, Object?>? get _action {
    final Object? value = _config['action'];
    if (value is! Map) return null;

    final Map<String, Object?> action = Map<String, Object?>.from(value);
    final Object? kind = action['kind'];

    if (kind is! String || kind.isEmpty || kind == 'none') return null;

    return action;
  }

  @override
  Widget build(BuildContext context) {
    final MediaRef? media = _media;
    if (media == null) return const SizedBox.shrink();

    final SectionStyle style = section.style;

    // Straight from the token: absent resolves to [defaultAspect] already,
    // so there is nothing for this block to second-guess.
    final double ratio = style.aspect.ratio;

    final String? heading = _text('heading');
    final String? subheading = _text('subheading');

    Widget banner = AspectRatio(
      aspectRatio: ratio,
      // LayoutBuilder, not MediaQuery: the block is given its width by
      // whatever contains it — a full-bleed column today, a two-up grid on a
      // tablet tomorrow — and reading the window instead would be wrong in
      // the second case.
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          return Stack(
            fit: StackFit.expand,
            children: <Widget>[
              // BoxFit.cover so the frame is always filled: the aspect is the
              // placement's choice, the artwork will rarely match it exactly,
              // and letterboxing a merchandising banner looks broken.
              media.build(
                width: constraints.maxWidth,
                height: constraints.maxHeight,
                fit: BoxFit.cover,
              ),
              if (heading != null || subheading != null)
                _Copy(
                  heading: heading,
                  subheading: subheading,
                  actionLabel: _text('action_label'),
                ),
            ],
          );
        },
      ),
    );

    if (style.corner != CornerToken.none) {
      final BorderRadius radius = style.corner.radius;

      // §4.2: `bleed_right` lets artwork run past the right edge, the app's
      // own rail convention. For a single banner that means dropping the
      // right-hand rounding so the image meets the screen edge.
      banner = ClipRRect(
        borderRadius: style.bleedRight
            ? BorderRadius.only(
                topLeft: radius.topLeft,
                bottomLeft: radius.bottomLeft,
              )
            : radius,
        child: banner,
      );
    }

    final Map<String, Object?>? action = _action;
    final bool tappable = action != null && onAction != null;

    if (tappable) {
      banner = InkWell(onTap: () => onAction!(action), child: banner);
    }

    // A banner is artwork: a screen reader gets the editor's alt text, or the
    // heading, rather than an unlabelled graphic plus whatever text happens to
    // be laid over it.
    return Semantics(
      label: _text('alt') ?? heading,
      image: true,
      button: tappable,
      child: ExcludeSemantics(child: banner),
    );
  }
}

/// The copy laid over the artwork.
///
/// Bottom-left over a scrim, which is the only arrangement that stays readable
/// across arbitrary artwork. The panel deliberately cannot choose an ink
/// colour here: §4.4's contrast check cannot run against an image, so the app
/// guarantees legibility rather than letting a token try and fail.
class _Copy extends StatelessWidget {
  const _Copy({this.heading, this.subheading, this.actionLabel});

  final String? heading;
  final String? subheading;
  final String? actionLabel;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.bottomLeft,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.center,
          colors: <Color>[Color(0xB3000000), Color(0x00000000)],
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          if (heading != null)
            Text(
              heading!,
              // Two lines, then ellipsis: copy that overruns its artwork is
              // the editor's problem to see, not the layout's to absorb.
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w700,
                height: 1.2,
              ),
            ),
          if (subheading != null) ...<Widget>[
            const SizedBox(height: 2),
            Text(
              subheading!,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Color(0xE6FFFFFF),
                fontSize: 13,
                height: 1.3,
              ),
            ),
          ],
          if (actionLabel != null) ...<Widget>[
            const SizedBox(height: 8),
            DecoratedBox(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: Text(
                  actionLabel!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF152033),
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
