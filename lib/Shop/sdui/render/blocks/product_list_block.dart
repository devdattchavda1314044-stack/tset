import 'package:flutter/material.dart';

import '../section_model.dart';
import '../style_tokens.dart';
import 'block_text.dart';
import 'product_copy.dart';
import 'product_rail_block.dart';

/// Products as rows (14-app-builder.md §11): a small picture, name, pack size
/// and price, with the discount at the end.
///
/// On the plain ground the rows are divided by hairlines. Given a ground of its
/// own, each row becomes a white card on it, in the placement's `corner`.
class ProductListBlock extends StatelessWidget {
  const ProductListBlock({super.key, required this.section, this.onAction});

  final SectionModel section;

  final void Function(Map<String, Object?> action)? onAction;

  static const double pictureSize = 60;

  /// A long discount is cut here rather than squeezing the name away.
  static const double badgeMaxWidth = 72;

  static const Color _ink = Color(0xFF152033);

  @override
  Widget build(BuildContext context) {
    final List<ProductRailEntry> rows = ProductRailEntry.parseAll(
      section.items,
    );
    if (rows.isEmpty) return const SizedBox.shrink();

    final SectionStyle style = section.style;
    final bool carded =
        style.backgroundColor != null || style.backgroundGradient != null;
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
        for (final (int index, ProductRailEntry row)
            in rows.indexed) ...<Widget>[
          if (index > 0)
            carded
                ? SizedBox(height: style.itemGap.value)
                : const Divider(
                    height: 1,
                    thickness: 1,
                    color: Color(0xFFE3E8EF),
                  ),
          _wrap(
            carded: carded,
            style: style,
            onTap: row.action == null || onAction == null
                ? null
                : () => onAction!(row.action!),
            // A card is white whatever the ground, so its copy stays dark.
            child: _RowView(
              row: row,
              style: style,
              ink: carded ? _ink : style.inkColor,
            ),
          ),
        ],
      ],
    );
  }

  Widget _wrap({
    required bool carded,
    required SectionStyle style,
    required VoidCallback? onTap,
    required Widget child,
  }) {
    final BorderRadius radius = !carded || style.corner == CornerToken.none
        ? BorderRadius.zero
        : style.corner.radius;
    final Widget padded = Padding(
      padding: EdgeInsets.symmetric(vertical: 6, horizontal: carded ? 8 : 0),
      child: child,
    );
    final Widget tappable = onTap == null
        ? padded
        : InkWell(onTap: onTap, borderRadius: radius, child: padded);

    if (!carded) return tappable;

    return ProductRowCard(radius: radius, child: tappable);
  }
}

/// The white card a row sits on when the section has a ground of its own.
class ProductRowCard extends StatelessWidget {
  const ProductRowCard({super.key, required this.radius, required this.child});

  final BorderRadius radius;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Material(color: Colors.white, borderRadius: radius, child: child);
  }
}

class _RowView extends StatelessWidget {
  const _RowView({required this.row, required this.style, required this.ink});

  final ProductRailEntry row;
  final SectionStyle style;
  final Color ink;

  @override
  Widget build(BuildContext context) {
    final BorderRadius radius = style.corner == CornerToken.none
        ? BorderRadius.zero
        : style.corner.radius;

    return Row(
      children: <Widget>[
        ClipRRect(
          borderRadius: radius,
          child: SizedBox.square(
            dimension: ProductListBlock.pictureSize,
            child: row.image.build(fit: BoxFit.cover),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              ProductNameAndUnit(card: row, ink: ink),
              const SizedBox(height: 2),
              ProductPriceRow(card: row, ink: ink),
            ],
          ),
        ),
        if (row.discount != null) ...<Widget>[
          const SizedBox(width: 8),
          ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: ProductListBlock.badgeMaxWidth,
            ),
            child: BlockBadge(text: row.discount!),
          ),
        ],
      ],
    );
  }
}
