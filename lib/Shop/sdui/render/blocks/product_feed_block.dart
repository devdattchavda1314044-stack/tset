import 'package:flutter/material.dart';

import '../section_model.dart';
import '../style_tokens.dart';
import 'block_text.dart';
import 'product_copy.dart';
import 'product_rail_block.dart';

/// Large product cards, one per row (14-app-builder.md §11): a wide picture in
/// the placement's `aspect`, then name and pack size beside the price.
///
/// Takes the product rail's item fields ([ProductRailEntry]), so every product
/// source can fill it. Copy follows the section's ink, so it reads on a dark
/// ground.
class ProductFeedBlock extends StatelessWidget {
  const ProductFeedBlock({super.key, required this.section, this.onAction});

  final SectionModel section;

  final void Function(Map<String, Object?> action)? onAction;

  @override
  Widget build(BuildContext context) {
    final List<ProductRailEntry> cards = ProductRailEntry.parseAll(
      section.items,
    );
    if (cards.isEmpty) return const SizedBox.shrink();

    final SectionStyle style = section.style;
    final String? heading = blockText(section.config, 'heading');
    final String? tagline = blockText(section.config, 'tagline');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (style.showHeading &&
            (heading != null || tagline != null)) ...<Widget>[
          ProductBlockHeading(
            heading: heading,
            tagline: tagline,
            ink: style.inkColor,
          ),
          const SizedBox(height: 10),
        ],
        for (final (int index, ProductRailEntry card)
            in cards.indexed) ...<Widget>[
          if (index > 0) SizedBox(height: style.itemGap.value),
          _FeedCard(
            card: card,
            style: style,
            onTap: card.action == null || onAction == null
                ? null
                : () => onAction!(card.action!),
          ),
        ],
      ],
    );
  }
}

class _FeedCard extends StatelessWidget {
  const _FeedCard({required this.card, required this.style, this.onTap});

  final ProductRailEntry card;
  final SectionStyle style;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final BorderRadius radius = style.corner == CornerToken.none
        ? BorderRadius.zero
        : style.corner.radius;
    final Color ink = style.inkColor;

    final Widget body = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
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
        LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) => Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(
                child: ProductNameAndUnit(card: card, ink: ink, labelSize: 14),
              ),
              const SizedBox(width: 8),
              // The price may take up to this much; the name gets the rest.
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: constraints.maxWidth * 0.45,
                ),
                child: ProductPriceRow(card: card, ink: ink, priceSize: 14),
              ),
            ],
          ),
        ),
      ],
    );

    if (onTap == null) return body;

    return InkWell(onTap: onTap, borderRadius: radius, child: body);
  }
}
