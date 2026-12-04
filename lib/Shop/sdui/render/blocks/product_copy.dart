/// The copy the vertical product blocks share. Unlike the rail's, it takes its
/// colour from the section's ink, because these blocks can sit on a dark ground.
library;

import 'package:flutter/material.dart';

import 'product_rail_block.dart';

/// Secondary text: the ink, softened. Light ink is softened less, to stay
/// readable on the lighter end of a dark gradient.
Color _soft(Color ink) =>
    ink.withValues(alpha: ink.computeLuminance() > 0.5 ? 0.85 : 0.72);

class ProductBlockHeading extends StatelessWidget {
  const ProductBlockHeading({
    super.key,
    this.heading,
    this.tagline,
    required this.ink,
  });

  final String? heading;
  final String? tagline;
  final Color ink;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (heading != null)
          Text(
            heading!,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 16,
              height: 1.25,
              fontWeight: FontWeight.w700,
              color: ink,
            ),
          ),
        if (tagline != null) ...<Widget>[
          const SizedBox(height: 2),
          Text(
            tagline!,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 12, height: 1.3, color: _soft(ink)),
          ),
        ],
      ],
    );
  }
}

class ProductNameAndUnit extends StatelessWidget {
  const ProductNameAndUnit({
    super.key,
    required this.card,
    required this.ink,
    this.labelSize = 12,
  });

  final ProductRailEntry card;
  final Color ink;
  final double labelSize;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(
          card.label,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: labelSize,
            height: 1.25,
            fontWeight: FontWeight.w600,
            color: ink,
          ),
        ),
        if (card.unit != null)
          Text(
            card.unit!,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 11, height: 1.3, color: _soft(ink)),
          ),
      ],
    );
  }
}

class ProductPriceRow extends StatelessWidget {
  const ProductPriceRow({
    super.key,
    required this.card,
    required this.ink,
    this.priceSize = 12,
  });

  final ProductRailEntry card;
  final Color ink;
  final double priceSize;

  @override
  Widget build(BuildContext context) {
    // Wraps, so a long price drops the old price to the next line instead of
    // overflowing.
    return Wrap(
      spacing: 4,
      crossAxisAlignment: WrapCrossAlignment.end,
      children: <Widget>[
        if (card.price != null)
          Text(
            card.price!,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: priceSize,
              fontWeight: FontWeight.w700,
              color: ink,
            ),
          ),
        if (card.mrp != null)
          Text(
            card.mrp!,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 11,
              color: _soft(ink),
              decoration: TextDecoration.lineThrough,
              decorationColor: _soft(ink),
            ),
          ),
      ],
    );
  }
}
