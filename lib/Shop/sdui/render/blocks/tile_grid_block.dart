import 'package:flutter/material.dart';

import '../../media_ref.dart';
import '../section_model.dart';
import '../style_tokens.dart';
import 'block_text.dart';

/// The second generic catalogue block (12-sdui-generic-catalogue.md §5).
///
/// A heading and a grid of tappable tiles. Three bands are already this shape
/// — festive products (5 tiles), gifting corner (3), festive season
/// essentials (4) — and they differ only in their column count and their
/// tiles, which is the whole argument that they are one block with two
/// settings rather than three widgets.
///
/// ## Responsive by reflow, not scale
///
/// `columns` decides how many tiles sit across; the tile *width* is then
/// whatever the remaining space divides into. Nothing multiplies a
/// design-time constant by `width / referenceWidth`.
///
/// That matters here more than anywhere, because the band this replaces is
/// the clearest example of the trap doc 12 §10.3 names:
/// `GiftingCornerSection` computes `scale = width / 400` and multiplies every
/// position, every size and `fontSize: 17.5 * scale` by it. On a tablet its
/// text becomes enormous; on a small phone, unreadable. Here the type size is
/// fixed and the *layout* moves.
///
/// With no `columns` — which the server requires for a grid, but a payload
/// from a newer panel might still omit — the count is derived from the width
/// and the `card_size` token. Reflow all the way down, rather than a constant
/// that could put four tiles on a narrow phone.
///
/// ## Media
///
/// Every tile image goes through [MediaRef], so the bundled asset is both the
/// placeholder while the URL loads and the error widget if it fails. The
/// fallback is the card ground the bespoke tiles already draw under their
/// product art — the same reasoning as the banner falling back to the
/// advertisement band's artwork: the thing being replaced is the honest
/// stand-in for it.
class TileGridBlock extends StatelessWidget {
  const TileGridBlock({
    super.key,
    required this.section,
    this.onAction,
  });

  final SectionModel section;

  /// Invoked with a tile's `action` map when that tile is tapped.
  final void Function(Map<String, Object?> action)? onAction;

  /// The card ground the existing tile bands paint under their product art.
  static const String fallbackAsset =
      'assets/shop/festive/products/tea_light_candles/card_background.png';

  /// Bounds on a *derived* column count.
  ///
  /// §4.2 permits 2, 3 or 4 columns, so a derived count stays inside what the
  /// vocabulary can express: a block must never render a layout an editor
  /// could not have chosen.
  static const int minColumns = 2;
  static const int maxColumns = 4;

  @override
  Widget build(BuildContext context) {
    final List<TileGridEntry> tiles = TileGridEntry.parseAll(section.items);
    if (tiles.isEmpty) return const SizedBox.shrink();

    final SectionStyle style = section.style;
    final String? heading = blockText(section.config, 'heading');
    final String? tagline = blockText(section.config, 'tagline');

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width = constraints.maxWidth;
        final double gap = style.itemGap.value;
        final int columns = style.columns ?? deriveColumns(width, gap, style);

        // The arithmetic that makes this reflow: tiles take whatever width is
        // left once the gaps between them are accounted for.
        final double tileWidth =
            ((width - gap * (columns - 1)) / columns).clamp(1.0, width);

        final Widget grid = Wrap(
          spacing: gap,
          runSpacing: gap,
          children: <Widget>[
            for (final TileGridEntry tile in tiles)
              SizedBox(
                width: tileWidth,
                child: _TileView(
                  tile: tile,
                  style: style,
                  onTap: tile.action == null || onAction == null
                      ? null
                      : () => onAction!(tile.action!),
                ),
              ),
          ],
        );

        final Widget content = Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            if (style.showHeading && (heading != null || tagline != null)) ...<Widget>[
              BlockHeading(heading: heading, tagline: tagline),
              const SizedBox(height: 10),
            ],
            grid,
          ],
        );

        final MediaRef? backdrop = _backdrop;
        if (backdrop == null) return content;

        // Optional artwork behind the tiles — the cream band and ornaments the
        // gifting corner draws today. It sits over the `background` colour
        // token and under the tiles, and never holds the block's height: the
        // grid does.
        return Stack(
          children: <Widget>[
            Positioned.fill(child: backdrop.build(fit: BoxFit.cover)),
            content,
          ],
        );
      },
    );
  }

  /// Optional band artwork from `config.background`.
  ///
  /// Distinct from the `background` *style token*, which is a ground colour
  /// the frame paints. The names collide because both are "the background";
  /// they compose, artwork over ground.
  MediaRef? get _backdrop {
    final MediaRef resolved = MediaRef.fromJson(
      section.config['background'],
      fallback: const MediaRef(),
    );

    return resolved.hasRemote ? resolved : null;
  }

  /// How many tiles fit, when the payload does not say.
  @visibleForTesting
  static int deriveColumns(double width, double gap, SectionStyle style) {
    final double target = style.cardSize.width + gap;
    if (target <= 0 || !width.isFinite || width <= 0) return minColumns;

    return (width / target).floor().clamp(minColumns, maxColumns);
  }
}

/// One parsed tile. Nothing here can throw; an unusable row is dropped.
@immutable
class TileGridEntry {
  const TileGridEntry({
    required this.image,
    this.label,
    this.price,
    this.mrp,
    this.discount,
    this.action,
    this.alt,
  });

  final MediaRef image;
  final String? label;
  final String? price;
  final String? mrp;
  final String? discount;
  final Map<String, Object?>? action;

  /// What a screen reader says for a tile with no name.
  final String? alt;

  /// A tile needs artwork; without it the row is skipped rather than rendered
  /// as an empty square. A name is optional: a grid of pictures has none.
  static TileGridEntry? parse(Map<String, Object?> row) {
    final MediaRef? image = blockImage(row, 'image', TileGridBlock.fallbackAsset);

    if (image == null) return null;

    return TileGridEntry(
      image: image,
      label: blockText(row, 'label'),
      price: blockText(row, 'price'),
      mrp: blockText(row, 'mrp'),
      discount: blockText(row, 'discount'),
      action: blockAction(row['action']),
      alt: blockText(row, 'alt'),
    );
  }

  static List<TileGridEntry> parseAll(List<Map<String, Object?>> rows) {
    final List<TileGridEntry> tiles = <TileGridEntry>[];

    for (final Map<String, Object?> row in rows) {
      final TileGridEntry? tile = parse(row);
      if (tile != null) tiles.add(tile);
    }

    return tiles;
  }
}

/// One tile: artwork in the `aspect` frame, then its copy beneath.
class _TileView extends StatelessWidget {
  const _TileView({required this.tile, required this.style, this.onTap});

  final TileGridEntry tile;
  final SectionStyle style;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final BorderRadius radius = style.corner == CornerToken.none
        ? BorderRadius.zero
        : style.corner.radius;

    // A round tile's copy sits under its middle; any other keeps the left edge.
    final bool round = style.corner == CornerToken.full;

    final Widget body = Column(
      crossAxisAlignment: round
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        ClipRRect(
          borderRadius: radius,
          child: AspectRatio(
            aspectRatio: style.aspect.ratio,
            child: Stack(
              fit: StackFit.expand,
              children: <Widget>[
                tile.image.build(fit: BoxFit.cover),
                if (tile.discount != null)
                  Positioned(
                    left: 0,
                    top: 6,
                    child: BlockBadge(text: tile.discount!),
                  ),
              ],
            ),
          ),
        ),
        if (tile.label != null) ...<Widget>[
          const SizedBox(height: 6),
          Text(
            tile.label!,
            maxLines: 2,
            textAlign: round ? TextAlign.center : TextAlign.start,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
              height: 1.25,
              fontWeight: FontWeight.w600,
              color: Color(0xFF152033),
            ),
          ),
        ],
        if (tile.price != null || tile.mrp != null) ...<Widget>[
          const SizedBox(height: 2),
          BlockPrice(price: tile.price, mrp: tile.mrp),
        ],
      ],
    );

    final Widget view = onTap == null
        ? body
        : InkWell(onTap: onTap, borderRadius: radius, child: body);

    if (tile.label != null || tile.alt == null) return view;

    return Semantics(label: tile.alt, button: onTap != null, child: view);
  }
}
