import 'package:flutter/material.dart';

import '../../media_ref.dart';
import '../section_model.dart';
import '../style_tokens.dart';
import 'block_text.dart';

/// The third generic catalogue block (12-sdui-generic-catalogue.md §5).
///
/// A heading and a horizontal run of product cards. Covers the party
/// carousel, the ice-cream recommendations and the frequently-bought band.
///
/// ## A rail, not a grid
///
/// `card_size` sets a card's width in logical pixels and the rail scrolls;
/// there is no `columns`, and §4.4(4) rejects one for this family. The
/// difference is not cosmetic: a grid divides the width it is given, while a
/// rail has a width per card and as many cards as the payload carries. That
/// is why one token belongs to one family and not the other, and why this is
/// a second type rather than `tile_grid` with a flag — a block that needs a
/// flag to become a different block is two blocks (doc 12 §9).
///
/// `bleed_right` is how a user is told it scrolls: the last card runs past
/// the right edge instead of ending flush, so there is visibly more. §4.2
/// calls it the app's rail convention.
///
/// ## Responsive by reflow, not scale
///
/// The card width is a token, the type sizes are fixed, and a wider screen
/// simply shows more cards. Nothing multiplies a constant by
/// `width / referenceWidth` — the trap doc 12 §10.3 names, and what the
/// bands this replaces all do.
///
/// ## Items are curated or queried, and this widget cannot tell
///
/// This was the first block §5 expected to be query-driven, and the layer now
/// exists: `App\Domain\Cms\Query` implements two of 05-database.md §4's
/// thirteen named queries, and the server resolves a rail in `query` mode at
/// publish time, inlining the rows into the version's payload.
///
/// **Nothing changed here, and that is the point.** This widget renders the
/// `items` it is given, however the server came by them, so there is no
/// `data_mode` branch in the app and no descriptor for it to resolve. The one
/// thing worth knowing: a query that resolves to **no rows** omits the
/// section from the payload altogether (12-sdui-generic-catalogue.md §3.2),
/// so this block is never handed an empty `items` by a query — the
/// `SizedBox.shrink()` below stays as the guard for a malformed payload, not
/// as the empty-feed path.
///
/// ## This block is also `icon_row`, and that is why `icon_row` is not built
///
/// §5's table names an `icon_row` — "Header categories, shop by brand" — and
/// §5.6 is careful to distinguish it from a `tab_strip`: a row of tappable
/// cards that each open somewhere and drive nothing. That is this block with
/// the price fields left empty.
///
/// It is **not** `cta_strip`, which is a single bar with no items at all. It
/// is this: a heading, a horizontal run of cards, artwork in an `aspect`
/// frame, a label under it, a tap target per card. The difference between an
/// icon row and a product rail is which optional `item_schema` fields an
/// editor fills in — not a token, not a flag, not a field. §9's rule as §5.6
/// reads it ("two blocks that differ only by a token are one block") makes a
/// second type the wrong answer, and two types differing by *nothing* an even
/// worse one.
///
/// The one thing that genuinely did not fit was the copy band: a fixed 74dp
/// left 38dp of dead space under a one-line label. [copyHeightFor] derives it
/// instead, which is a measurement rather than a new contract. See it.
///
/// Note the only icon-row-shaped widget in the app today —
/// `ShopByBrandsSection` — is on the **product list** screen, not the home
/// screen. It is not in `ShopHomeSections.defaults`, there is no
/// `home_shop_by_brands` band, and `shops.category_experience` is not an SDUI
/// surface yet. So there is nothing to retire for it either.
class ProductRailBlock extends StatelessWidget {
  const ProductRailBlock({
    super.key,
    required this.section,
    this.onAction,
  });

  final SectionModel section;

  /// Invoked with a card's `action`, or with the heading action when the
  /// block's own `action` is tapped.
  final void Function(Map<String, Object?> action)? onAction;

  /// The product art the app ships with, used while a URL loads and if it
  /// fails. It is the assortment image the party band already draws, for the
  /// same reason the other blocks fall back to what they replace.
  ///
  /// Declared in `pubspec.yaml`, which matters: an undeclared asset throws
  /// "Unable to load asset" at render time, so a fallback that is not bundled
  /// is worse than none — it turns a failed fetch into a failed build.
  /// `assets/images/party_products_assortment.png` is on disk but *not*
  /// declared, and is deliberately not used here.
  static const String fallbackAsset =
      'assets/shop/weekend_party_deals/browse_party_products_assortment.png';

  /// How far a card's copy can push its own height before the rail stops
  /// growing with it.
  ///
  /// A rail's children must all agree on a height — that is what makes it a
  /// rail — so the copy area is a fixed band under the artwork rather than
  /// something each card sizes for itself. Two lines of label, a unit line
  /// and a price line, at the type sizes in `block_text.dart`.
  ///
  /// This is the band for a card carrying everything. [copyHeightFor] is what
  /// the rail actually uses; see it for why a fixed 74 was a problem.
  static const double copyHeight = 74;

  /// The gap between the artwork and the copy.
  static const double copyGap = 6;

  /// Two lines of label at `fontSize: 12, height: 1.25`.
  static const double labelHeight = 30;

  /// One line of unit at `fontSize: 11, height: 1.3`.
  static const double unitHeight = 14;

  /// The price row — `BlockPrice`, price and struck-through mrp side by side.
  static const double priceHeight = 24;

  /// The copy band these particular cards need.
  ///
  /// **Why this is derived and not a constant.** A fixed 74 is right for a
  /// product card and wrong for the other shape this block covers: a run of
  /// tappable cards carrying artwork and a label and nothing else — what
  /// 12-sdui-generic-catalogue.md §5 calls `icon_row`. Those cards got 38dp
  /// of empty band under a one-line label, which reads as a layout bug, and
  /// it was the only thing making `icon_row` look like it needed a type of
  /// its own. It does not: §9's rule, read the way §5.6 reads it, says two
  /// blocks that differ only by a token are one block — and an icon row
  /// differs from a product rail by no token at all. It is this block with
  /// the price fields left empty. So the fix belongs here, in a measurement,
  /// rather than in a second type, a flag or a payload field.
  ///
  /// A card carrying unit and price gets exactly [copyHeight], so every rail
  /// that renders today keeps the geometry it has — same band, same card
  /// height, same goldens.
  static double copyHeightFor(List<ProductRailEntry> cards) {
    final bool anyUnit = cards.any((ProductRailEntry c) => c.unit != null);
    final bool anyPrice = cards.any(
      (ProductRailEntry c) => c.price != null || c.mrp != null,
    );

    return copyGap +
        labelHeight +
        (anyUnit ? unitHeight : 0) +
        (anyPrice ? priceHeight : 0);
  }

  @override
  Widget build(BuildContext context) {
    final List<ProductRailEntry> cards = ProductRailEntry.parseAll(section.items);
    if (cards.isEmpty) return const SizedBox.shrink();

    final SectionStyle style = section.style;
    final String? heading = blockText(section.config, 'heading');
    final String? tagline = blockText(section.config, 'tagline');
    final String? actionLabel = blockText(section.config, 'action_label');
    final Map<String, Object?>? action = blockAction(section.config['action']);

    final double gap = style.itemGap.value;
    final double cardWidth = style.cardSize.width;

    final Widget rail = SizedBox(
      // The card's artwork plus the copy band these cards need. Computed
      // rather than guessed so the rail is exactly as tall as its tallest
      // legal card — and no taller, which is what lets one type serve both a
      // product rail and a row of label-only cards.
      height: cardWidth / style.aspect.ratio + copyHeightFor(cards),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        // The rail is inside a vertically scrolling screen, so it must never
        // try to own the page's scroll gestures.
        physics: const ClampingScrollPhysics(),
        padding: EdgeInsets.only(
          // §4.2: cards scroll past the right edge, so a bleeding rail keeps
          // no trailing inset — that visible overflow is the affordance.
          right: style.bleedRight ? 0 : gap,
        ),
        itemCount: cards.length,
        separatorBuilder: (_, _) => SizedBox(width: gap),
        itemBuilder: (BuildContext context, int index) {
          final ProductRailEntry card = cards[index];

          return SizedBox(
            width: cardWidth,
            child: _CardView(
              card: card,
              style: style,
              onTap: card.action == null || onAction == null
                  ? null
                  : () => onAction!(card.action!),
            ),
          );
        },
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (style.showHeading && (heading != null || tagline != null)) ...<Widget>[
          BlockHeading(
            heading: heading,
            tagline: tagline,
            trailing: actionLabel != null && action != null && onAction != null
                ? _HeadingAction(
                    label: actionLabel,
                    onTap: () => onAction!(action),
                  )
                : null,
          ),
          const SizedBox(height: 10),
        ],
        rail,
      ],
    );
  }
}

/// One parsed card. Nothing here can throw; an unusable row is dropped.
@immutable
class ProductRailEntry {
  const ProductRailEntry({
    required this.image,
    required this.label,
    this.unit,
    this.price,
    this.mrp,
    this.discount,
    this.action,
  });

  final MediaRef image;
  final String label;
  final String? unit;
  final String? price;
  final String? mrp;
  final String? discount;
  final Map<String, Object?>? action;

  static ProductRailEntry? parse(Map<String, Object?> row) {
    final MediaRef remote = MediaRef.fromJson(
      row['image'],
      fallback: const MediaRef(),
    );
    final String? label = blockText(row, 'label');

    if (!remote.hasRemote || label == null) return null;

    return ProductRailEntry(
      image: MediaRef(asset: ProductRailBlock.fallbackAsset, url: remote.url),
      label: label,
      unit: blockText(row, 'unit'),
      price: blockText(row, 'price'),
      mrp: blockText(row, 'mrp'),
      discount: blockText(row, 'discount'),
      action: blockAction(row['action']),
    );
  }

  static List<ProductRailEntry> parseAll(List<Map<String, Object?>> rows) {
    final List<ProductRailEntry> cards = <ProductRailEntry>[];

    for (final Map<String, Object?> row in rows) {
      final ProductRailEntry? card = parse(row);
      if (card != null) cards.add(card);
    }

    return cards;
  }
}

/// One product card: artwork in the `aspect` frame, copy in a fixed band.
class _CardView extends StatelessWidget {
  const _CardView({required this.card, required this.style, this.onTap});

  final ProductRailEntry card;
  final SectionStyle style;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final BorderRadius radius = style.corner == CornerToken.none
        ? BorderRadius.zero
        : style.corner.radius;

    final Widget body = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        ClipRRect(
          borderRadius: radius,
          child: AspectRatio(
            aspectRatio: style.aspect.ratio,
            child: Stack(
              fit: StackFit.expand,
              children: <Widget>[
                card.image.build(fit: BoxFit.cover),
                if (card.discount != null)
                  Positioned(
                    left: 0,
                    top: 6,
                    child: BlockBadge(text: card.discount!),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 6),
        // Expanded, so the copy fills the fixed band rather than overflowing
        // it: every card in a rail is the same height by definition.
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                card.label,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12,
                  height: 1.25,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF152033),
                ),
              ),
              if (card.unit != null)
                Text(
                  card.unit!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    height: 1.3,
                    color: Color(0xFF8B95A8),
                  ),
                ),
              const Spacer(),
              if (card.price != null || card.mrp != null)
                BlockPrice(price: card.price, mrp: card.mrp),
            ],
          ),
        ),
      ],
    );

    if (onTap == null) return body;

    return InkWell(onTap: onTap, borderRadius: radius, child: body);
  }
}

/// The rail's own action, beside its heading — "See all".
class _HeadingAction extends StatelessWidget {
  const _HeadingAction({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            // The brand teal from 03-design-system.md §1, via the one place
            // it is named.
            color: brandPrimary,
          ),
        ),
      ),
    );
  }
}
