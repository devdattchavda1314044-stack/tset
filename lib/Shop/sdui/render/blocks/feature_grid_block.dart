import 'package:flutter/material.dart';

import '../../media_ref.dart';
import '../section_model.dart';
import '../style_tokens.dart';
import 'block_text.dart';

/// The portrait aspect of the hero artwork — the Figma frame's hero (116×263),
/// a fixed composition choice and **not** a style token. A per-item aspect
/// would be per-item geometry, which the contract refuses (§4.3); a token would
/// make the hero configurable, which §5.2's "fixed composition" says it is not.
const double _heroAspect = 116 / 263;

/// The fifth generic catalogue block (12-sdui-generic-catalogue.md §5.2).
///
/// A **fixed composition**: one hero tile plus a uniform remainder — *not* a
/// general span system. `items[0]` is the hero (a tall card on the left);
/// `items[1..]` are the remainder, a 2-column grid on the right. The block
/// knows the first item is the hero **by index**, so there is no per-item
/// `rowSpan` field — that would be the masonry engine §5.2 rejected, and
/// per-item geometry is what the style contract refuses to express
/// (03-design-system.md §4.3).
///
/// The hero carries a price pair (the old/new price); the remainder tiles
/// carry a discount badge. One `item_schema` serves both — the block picks the
/// field by position, never a per-item token.
///
/// ## Responsive by reflow, not scale
///
/// The hero and the remainder take fractions of the width (`1/3` and `2/3`),
/// the remainder tiles reflow into two columns, and the hero's artwork takes a
/// fixed portrait aspect that approximates the two-row span of the Figma
/// frame. Exact spanning would need per-item geometry; the rebuild reflows
/// instead. Nothing multiplies by `width / referenceWidth` — the trap doc 12
/// §10.3 names, and what `FestiveProductsSection` does.
class FeatureGridBlock extends StatelessWidget {
  const FeatureGridBlock({super.key, required this.section, this.onAction});

  final SectionModel section;

  /// Invoked with a tile's `action` map when it is tapped.
  final void Function(Map<String, Object?> action)? onAction;

  /// The card ground the bespoke festive tiles paint under their artwork —
  /// the same stand-in `tile_grid` uses, for the same reason: the thing being
  /// replaced is the honest fallback.
  static const String fallbackAsset =
      'assets/shop/festive/products/tea_light_candles/card_background.png';

  @override
  Widget build(BuildContext context) {
    final List<FeatureGridEntry> tiles =
        FeatureGridEntry.parseAll(section.items);
    // The composition needs a hero and at least one remainder tile; with less,
    // there is no composition to draw.
    if (tiles.length < 2) return const SizedBox.shrink();

    final SectionStyle style = section.style;
    final String? heading = blockText(section.config, 'heading');
    final String? tagline = blockText(section.config, 'tagline');
    final double gap = style.itemGap.value;

    final FeatureGridEntry hero = tiles.first;
    final List<FeatureGridEntry> remainder = tiles.sublist(1);

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width = constraints.maxWidth;
        // 1/3 hero, 2/3 remainder, with a gap between hero and remainder and
        // between the two remainder columns. The Figma frame is exactly this
        // proportion (hero 116, remainder 2×116 in 400 wide).
        final double heroWidth = (width - 2 * gap) / 3;
        final double remainderWidth = width - heroWidth - gap;
        final double tileWidth = (remainderWidth - gap) / 2;

        final Widget remainderGrid = Wrap(
          spacing: gap,
          runSpacing: gap,
          children: <Widget>[
            for (final FeatureGridEntry tile in remainder)
              SizedBox(
                width: tileWidth,
                child: _RemainderTile(
                  tile: tile,
                  style: style,
                  onTap: tile.action == null || onAction == null
                      ? null
                      : () => onAction!(tile.action!),
                ),
              ),
          ],
        );

        final Widget heroColumn = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            _HeroArtwork(hero: hero, style: style, onAction: onAction),
            const SizedBox(height: 6),
            Text(
              hero.label,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12,
                height: 1.25,
                fontWeight: FontWeight.w600,
                color: Color(0xFF152033),
              ),
            ),
            if (hero.price != null || hero.mrp != null) ...<Widget>[
              const SizedBox(height: 4),
              BlockPrice(price: hero.price, mrp: hero.mrp),
            ],
          ],
        );

        final Widget body = Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            SizedBox(width: heroWidth, child: heroColumn),
            SizedBox(width: gap),
            Expanded(child: remainderGrid),
          ],
        );

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            if (style.showHeading && (heading != null || tagline != null)) ...<Widget>[
              BlockHeading(heading: heading, tagline: tagline),
              const SizedBox(height: 10),
            ],
            body,
          ],
        );
      },
    );
  }
}

/// One parsed tile. Nothing here can throw; an unusable row is dropped. The
/// hero and the remainder share this shape — which fields an editor fills in
/// decides which it is, never a token.
@immutable
class FeatureGridEntry {
  const FeatureGridEntry({
    required this.image,
    required this.label,
    this.price,
    this.mrp,
    this.discount,
    this.action,
  });

  final MediaRef image;
  final String label;
  final String? price;
  final String? mrp;
  final String? discount;
  final Map<String, Object?>? action;

  static FeatureGridEntry? parse(Map<String, Object?> row) {
    final MediaRef? image =
        blockImage(row, 'image', FeatureGridBlock.fallbackAsset);
    final String? label = blockText(row, 'label');

    if (image == null || label == null) return null;

    return FeatureGridEntry(
      image: image,
      label: label,
      price: blockText(row, 'price'),
      mrp: blockText(row, 'mrp'),
      discount: blockText(row, 'discount'),
      action: blockAction(row['action']),
    );
  }

  static List<FeatureGridEntry> parseAll(List<Map<String, Object?>> rows) {
    final List<FeatureGridEntry> tiles = <FeatureGridEntry>[];
    for (final Map<String, Object?> row in rows) {
      final FeatureGridEntry? tile = parse(row);
      if (tile != null) tiles.add(tile);
    }
    return tiles;
  }
}

/// The hero artwork in its fixed portrait frame. A tap fires the hero's own
/// action.
class _HeroArtwork extends StatelessWidget {
  const _HeroArtwork({required this.hero, required this.style, this.onAction});

  final FeatureGridEntry hero;
  final SectionStyle style;
  final void Function(Map<String, Object?> action)? onAction;

  @override
  Widget build(BuildContext context) {
    final BorderRadius radius = style.corner == CornerToken.none
        ? BorderRadius.zero
        : style.corner.radius;

    final Widget art = ClipRRect(
      borderRadius: radius,
      child: AspectRatio(
        aspectRatio: _heroAspect,
        child: Stack(
          fit: StackFit.expand,
          children: <Widget>[
            hero.image.build(fit: BoxFit.cover),
            if (hero.discount != null)
              Positioned(left: 0, top: 6, child: BlockBadge(text: hero.discount!)),
          ],
        ),
      ),
    );

    if (hero.action == null || onAction == null) return art;

    return InkWell(
      onTap: () => onAction!(hero.action!),
      borderRadius: radius,
      child: art,
    );
  }
}

/// One remainder tile: artwork in a square frame, then its label beneath.
class _RemainderTile extends StatelessWidget {
  const _RemainderTile({required this.tile, required this.style, this.onTap});

  final FeatureGridEntry tile;
  final SectionStyle style;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final BorderRadius radius = style.corner == CornerToken.none
        ? BorderRadius.zero
        : style.corner.radius;

    final Widget body = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        AspectRatio(
          // A fixed 1:1 frame — the composition's choice, not a token.
          aspectRatio: 1,
          child: ClipRRect(
            borderRadius: radius,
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
        const SizedBox(height: 6),
        Text(
          tile.label,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 12,
            height: 1.25,
            fontWeight: FontWeight.w600,
            color: Color(0xFF152033),
          ),
        ),
      ],
    );

    if (tile.action == null || onTap == null) return body;

    return InkWell(onTap: onTap, borderRadius: radius, child: body);
  }
}
