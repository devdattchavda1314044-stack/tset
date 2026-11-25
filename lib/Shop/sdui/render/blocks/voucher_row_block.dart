import 'package:flutter/material.dart';

import '../../media_ref.dart';
import '../section_model.dart';
import '../style_tokens.dart';
import 'block_text.dart';

/// The seventh generic catalogue block, and the one that finishes the Shop
/// home screen (12-sdui-generic-catalogue.md §5.9).
///
/// A run of **horizontal** voucher bars: a brand mark on the left, a value and
/// the condition it carries in the middle, a chevron on the right.
///
/// ## Why it is a block rather than a flag
///
/// §5.9 recorded `home_zomato_vouchers` as the one band that fit nothing and
/// left it bespoke. The reasoning was about anatomy: `tile_grid` is
/// image-above-label, and `cta_strip` is a single full-width bar with no items
/// at all (`max_items: 0`), about 90dp tall against this band's 45dp two-up
/// layout. Making either render this shape needs a `layout` or `chevron`
/// token, and §9's test is that a block which needs a flag to look like a
/// different block is two blocks. So this is the second block.
///
/// It is a **grid**, not a rail: vouchers sit two across and reflow, they do
/// not scroll. That is what `FAMILY_GRID` asserts on the server, and it is why
/// `columns` is in the style schema.
///
/// ## The brand mark, and why `logo` is optional
///
/// Every other block drops an item with no artwork, because a tile or a card
/// with no image is a gap. A voucher is not: the band this replaces draws no
/// artwork at all. Its mark is a rounded square of brand colour with a
/// wordmark set over it — `ZomatoVoucherCard._buildBrandIcon` plus a sibling
/// `Text`, not an asset.
///
/// So `logo` is optional and `brand` sits beside it. With a logo the block
/// draws the real mark; without one it draws the square, tinted by the
/// `accent` token and carrying `brand`. Two things follow: the compiled-in
/// default needs no bundled third-party logo in `pubspec.yaml`, and an editor
/// who has one gets the better result by uploading it.
///
/// ## Responsive by reflow, not scale
///
/// The band this replaces computes `scale = width / 400` and multiplies every
/// position, size and font by it — the trap doc 12 §10.3 names, and the reason
/// it was worth rebuilding rather than keeping. Here the bar's height comes
/// from its content, type sizes are fixed, and `columns` decides how many bars
/// sit across; a wider screen gives each bar more room instead of magnifying
/// it.
class VoucherRowBlock extends StatelessWidget {
  const VoucherRowBlock({
    super.key,
    required this.section,
    this.onAction,
  });

  final SectionModel section;

  /// Invoked with a voucher's `action` map when that voucher is tapped.
  final void Function(Map<String, Object?> action)? onAction;

  /// Bounds on a *derived* column count.
  ///
  /// §4.2 permits 2, 3 or 4 columns, so a derived count stays inside what the
  /// vocabulary can express: a block must never render a layout an editor
  /// could not have chosen. One bar across would often read better on a narrow
  /// phone, and is deliberately not available for that reason.
  static const int minColumns = 2;
  static const int maxColumns = 4;

  /// The width one bar wants before another fits beside it. Lifted from the
  /// band's own card — `ZomatoVoucherCard.referenceWidth` is 181.5 — so the
  /// derived count matches what the screen ships with today.
  static const double barTargetWidth = 182;

  /// Floor on a bar's height. Content decides the real height; this only stops
  /// a voucher with no condition line collapsing around its label.
  static const double minHeight = 44;

  /// The brand mark's box. Square, fixed, and close to the band's 31dp.
  static const double markSize = 32;

  @override
  Widget build(BuildContext context) {
    final List<VoucherEntry> vouchers = VoucherEntry.parseAll(section.items);
    if (vouchers.isEmpty) return const SizedBox.shrink();

    final SectionStyle style = section.style;
    final String? heading = blockText(section.config, 'heading');
    final String? tagline = blockText(section.config, 'tagline');

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width = constraints.maxWidth;
        final double gap = style.itemGap.value;
        final int columns = style.columns ?? deriveColumns(width, gap);

        // The arithmetic that makes this reflow: a bar takes whatever width is
        // left once the gaps between them are accounted for.
        final double barWidth =
            ((width - gap * (columns - 1)) / columns).clamp(1.0, width);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            if (style.showHeading &&
                (heading != null || tagline != null)) ...<Widget>[
              BlockHeading(heading: heading, tagline: tagline),
              const SizedBox(height: 8),
            ],
            Wrap(
              spacing: gap,
              runSpacing: gap,
              children: <Widget>[
                for (final VoucherEntry voucher in vouchers)
                  SizedBox(
                    width: barWidth,
                    child: _VoucherBar(
                      voucher: voucher,
                      style: style,
                      onTap: voucher.action == null || onAction == null
                          ? null
                          : () => onAction!(voucher.action!),
                    ),
                  ),
              ],
            ),
          ],
        );
      },
    );
  }

  /// How many bars fit, when the payload does not say.
  @visibleForTesting
  static int deriveColumns(double width, double gap) {
    final double target = barTargetWidth + gap;
    if (target <= 0 || !width.isFinite || width <= 0) return minColumns;

    return (width / target).floor().clamp(minColumns, maxColumns);
  }
}

/// One parsed voucher. Nothing here can throw; an unusable row is dropped.
@immutable
class VoucherEntry {
  const VoucherEntry({
    required this.label,
    this.logo,
    this.brand,
    this.condition,
    this.action,
  });

  /// The brand mark's artwork, when there is any. Null means the block draws
  /// the tinted square instead — see the class note on [VoucherRowBlock].
  final MediaRef? logo;

  /// A short wordmark for the square, used only when [logo] is null.
  final String? brand;

  /// The voucher's value, e.g. `₹200 Zomato Voucher`.
  final String label;

  /// What it takes to earn it, e.g. `On order above ₹999`.
  final String? condition;

  final Map<String, Object?>? action;

  /// A voucher needs a label and nothing else.
  ///
  /// Deliberately unlike `TileGridEntry.parse`, which also requires artwork: a
  /// bar with no mark still reads as a voucher, so requiring one here would
  /// drop the row the compiled-in default actually ships.
  static VoucherEntry? parse(Map<String, Object?> row) {
    final String? label = blockText(row, 'label');
    if (label == null) return null;

    final MediaRef resolved = MediaRef.fromJson(
      row['logo'],
      fallback: const MediaRef(),
    );
    final bool hasLogo = resolved.hasRemote || resolved.asset != null;

    return VoucherEntry(
      logo: hasLogo ? resolved : null,
      brand: blockText(row, 'brand'),
      label: label,
      condition: blockText(row, 'condition'),
      action: blockAction(row['action']),
    );
  }

  static List<VoucherEntry> parseAll(List<Map<String, Object?>> rows) {
    final List<VoucherEntry> vouchers = <VoucherEntry>[];

    for (final Map<String, Object?> row in rows) {
      final VoucherEntry? voucher = parse(row);
      if (voucher != null) vouchers.add(voucher);
    }

    return vouchers;
  }
}

/// One bar: mark, two lines of copy, chevron.
class _VoucherBar extends StatelessWidget {
  const _VoucherBar({required this.voucher, required this.style, this.onTap});

  final VoucherEntry voucher;
  final SectionStyle style;
  final VoidCallback? onTap;

  /// The mark's tint when there is no logo.
  ///
  /// The `accent` token when the placement set one, else a neutral slate. Not
  /// the band's own red: that is a brand colour, and a per-item colour is
  /// per-item styling, which the token contract refuses
  /// (03-design-system.md §4.3).
  static const Color _neutralMark = Color(0xFF8B95A8);

  @override
  Widget build(BuildContext context) {
    final BorderRadius radius = style.corner == CornerToken.none
        ? BorderRadius.zero
        : style.corner.radius;

    final Widget bar = Container(
      constraints: const BoxConstraints(minHeight: VoucherRowBlock.minHeight),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: radius,
        border: Border.all(color: const Color(0xFFE3E8EF)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 5),
      child: Row(
        children: <Widget>[
          _mark,
          const SizedBox(width: 7),
          // Expanded, so long copy ellipsises inside the bar rather than
          // overflowing it or forcing the row wider than its column.
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  voucher.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11.5,
                    height: 1.2,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF152033),
                  ),
                ),
                if (voucher.condition != null) ...<Widget>[
                  const SizedBox(height: 2),
                  Text(
                    voucher.condition!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 10,
                      height: 1.2,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF5B6678),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const Icon(
            Icons.chevron_right_rounded,
            size: 18,
            color: Color(0xFF8B95A8),
          ),
        ],
      ),
    );

    final Widget labelled = Semantics(
      label: voucher.condition == null
          ? voucher.label
          : '${voucher.label}. ${voucher.condition}',
      button: onTap != null,
      child: ExcludeSemantics(child: bar),
    );

    if (onTap == null) return labelled;

    return Material(
      color: Colors.transparent,
      child: InkWell(onTap: onTap, borderRadius: radius, child: labelled),
    );
  }

  /// The brand mark: the logo if there is one, else a tinted square carrying
  /// the wordmark.
  Widget get _mark {
    const double size = VoucherRowBlock.markSize;
    final BorderRadius radius = BorderRadius.circular(6);

    final MediaRef? logo = voucher.logo;
    if (logo != null) {
      return ClipRRect(
        borderRadius: radius,
        child: logo.build(width: size, height: size, fit: BoxFit.cover),
      );
    }

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: style.accentColor ?? _neutralMark,
        borderRadius: radius,
      ),
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: voucher.brand == null
          ? null
          // FittedBox rather than a scaled font size: the wordmark has to fit
          // a fixed square whatever an editor typed, and shrinking the glyphs
          // is the one place where scaling is the right answer.
          : FittedBox(
              child: Text(
                voucher.brand!,
                maxLines: 1,
                style: const TextStyle(
                  fontSize: 9,
                  height: 1.1,
                  fontWeight: FontWeight.w700,
                  fontStyle: FontStyle.italic,
                  color: Colors.white,
                ),
              ),
            ),
    );
  }
}
