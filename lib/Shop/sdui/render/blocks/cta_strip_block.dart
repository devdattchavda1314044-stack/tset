import 'package:flutter/material.dart';

import '../../media_ref.dart';
import '../section_model.dart';
import '../style_tokens.dart';
import 'block_text.dart';

/// The fourth generic catalogue block (12-sdui-generic-catalogue.md §5, §5.4).
///
/// One tappable bar: artwork, a label, and somewhere to go. It replaces
/// `home_browse_frequent_purchases` and `home_browse_party_products`, which
/// are the same widget pattern twice — an outlined box about 46dp tall
/// holding an assortment image, the words "See all products" and a chevron.
///
/// **It is not a rail**, which is the correction §5.4 had to make to the §5
/// table: both bands were filed under `product_rail`, and neither has cards,
/// items, prices or anything to scroll. One image, one label, one target —
/// hence no `item_schema`. A strip that needed rows would be a rail.
///
/// ## Responsive by reflow, not scale
///
/// The bands this replaces both compute `scale = width / 400` and multiply
/// the box height, the border radius, the border *width* and every inset by
/// it — the trap doc 12 §10.3 names. Here the bar's height comes from its
/// content and its type size is fixed, so a wider screen gives the label more
/// room rather than magnifying the whole bar. On a narrow screen the label
/// ellipsises instead of shrinking below legibility.
class CtaStripBlock extends StatelessWidget {
  const CtaStripBlock({
    super.key,
    required this.section,
    this.onAction,
  });

  final SectionModel section;

  /// Invoked with the strip's `action` map when it is tapped.
  final void Function(Map<String, Object?> action)? onAction;

  /// The artwork the app ships with, used while a URL loads and if it fails.
  ///
  /// The assortment image the party-products band already draws, for the same
  /// reason every other block falls back to what it replaces. Declared in
  /// `pubspec.yaml`, which matters: an undeclared asset throws at render time,
  /// so an unbundled fallback would turn a failed fetch into a failed build.
  static const String fallbackAsset =
      'assets/shop/weekend_party_deals/browse_party_products_assortment.png';

  /// The artwork's box. Square, and a fixed logical size rather than a
  /// fraction of the width: this is a thumbnail beside a line of text, and
  /// scaling it with the screen is what made the original bands grow their
  /// own chrome on a tablet.
  static const double artworkSize = 38;

  /// The bar's minimum height. Content decides the real height; this only
  /// stops a strip collapsing into a thin line.
  static const double minHeight = 46;

  @override
  Widget build(BuildContext context) {
    final String? label = blockText(section.config, 'label');
    final Map<String, Object?>? action = blockAction(section.config['action']);

    // A strip with no label has nothing to read, and one with no target is an
    // invitation to tap that goes nowhere. Either way there is nothing worth
    // drawing, so it renders nothing rather than an empty outlined box.
    if (label == null || action == null) return const SizedBox.shrink();

    final SectionStyle style = section.style;
    final BorderRadius radius = style.corner == CornerToken.none
        ? BorderRadius.zero
        : style.corner.radius;

    final Widget bar = Container(
      constraints: const BoxConstraints(minHeight: minHeight),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: radius,
        border: Border.all(color: const Color(0xFFE3E8EF)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      child: Row(
        children: <Widget>[
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: _artwork.build(
              width: artworkSize,
              height: artworkSize,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 10),
          // Expanded, so a long label wraps and ellipsises inside the bar
          // rather than overflowing it or forcing the row wider.
          Expanded(
            child: Text(
              label,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 13,
                height: 1.25,
                fontWeight: FontWeight.w600,
                color: Color(0xFF152033),
              ),
            ),
          ),
          const SizedBox(width: 8),
          const Icon(
            Icons.chevron_right_rounded,
            size: 20,
            color: Color(0xFF8B95A8),
          ),
        ],
      ),
    );

    return Semantics(
      label: label,
      button: true,
      child: ExcludeSemantics(
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onAction == null ? null : () => onAction!(action),
            borderRadius: radius,
            child: bar,
          ),
        ),
      ),
    );
  }

  /// The strip's artwork, always carrying the bundled asset behind it.
  ///
  /// Unlike a banner or a tile, a CTA strip reads perfectly well with no
  /// artwork at all — it is a label and a chevron. So an absent `media` is not
  /// a reason to skip the block; it just gets the bundled thumbnail, which is
  /// also what a failed fetch shows.
  MediaRef get _artwork {
    final MediaRef remote = MediaRef.fromJson(
      section.config['media'],
      fallback: const MediaRef(),
    );

    return MediaRef(asset: fallbackAsset, url: remote.url);
  }
}
