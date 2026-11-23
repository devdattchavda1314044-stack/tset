/// The small shared parts every catalogue block needs: reading a string out of
/// a payload map, reading a tap target out of one, and the two or three bits
/// of chrome a block draws around its content.
///
/// Extracted when the second and third blocks arrived rather than guessed at
/// when the first did. `banner_block.dart` kept these private because one
/// block cannot tell what is common; three can.
///
/// **Type sizes here are fixed**, and that is the point. The bands these
/// blocks replace compute `fontSize: 17.5 * (width / 400)`, which is the
/// `_DesignScale` trap doc 12 §10.3 names. A block reflows its *layout* and
/// leaves its type alone.
library;

import 'package:flutter/material.dart';

import '../../media_ref.dart';

/// A trimmed, non-empty string from [map], or null.
///
/// Wrong type, missing, blank and whitespace-only all read as absent, because
/// to a renderer they mean the same thing: there is nothing to draw.
String? blockText(Map<String, Object?> map, String key) {
  final Object? value = map[key];
  if (value is! String) return null;

  final String trimmed = value.trim();
  return trimmed.isEmpty ? null : trimmed;
}

/// A usable tap target from a payload `action`, or null.
///
/// `none`, an empty kind, a non-map and a missing key all mean "no tap". A
/// block with a dead tap target is worse than one that does not invite a tap,
/// so this is deliberately strict.
Map<String, Object?>? blockAction(Object? value) {
  if (value is! Map) return null;

  final Map<String, Object?> action = Map<String, Object?>.from(value);
  final Object? kind = action['kind'];

  if (kind is! String || kind.isEmpty || kind == 'none') return null;

  return action;
}

/// A block item's image, or null when the row carries none a renderer can use.
///
/// A remote URL keeps [fallbackAsset] behind it as the placeholder and error
/// image — the panel's media. A bundled asset path (a compiled-in default
/// payload) stands on its own, with no network: that is what lets a generic
/// block be the tier-3 fallback, so the offline screen is the same blocks the
/// online screen is, only the JSON's origin differs
/// (12-sdui-generic-catalogue.md §2, H4 reframed).
///
/// A row with neither — a relative path, an unknown scheme, the wrong type —
/// has no image, and the caller drops the item rather than rendering a gap.
MediaRef? blockImage(
  Map<String, Object?> row,
  String key,
  String fallbackAsset,
) {
  final MediaRef resolved = MediaRef.fromJson(
    row[key],
    fallback: const MediaRef(),
  );

  if (!resolved.hasRemote && resolved.asset == null) return null;

  return resolved.hasRemote
      ? MediaRef(asset: fallbackAsset, url: resolved.url)
      : resolved;
}

/// Coerces a raw payload list of maps into the typed `List<Map<String,Object?>>`
/// the block parsers expect — the same coercion [SectionModel.listFrom] applies
/// to a surface's `sections`, lifted so a **nested** items field can get it.
///
/// `item_schema` was a flat list of flat maps until `tab_strip` (§5.6), whose
/// tabs each carry their own `products`. Those nested rows do not pass through
/// [SectionModel]'s top-level coercion, so a block that nests items coerces
/// them itself, here, so the parsers downstream see the same shape whether the
/// JSON came from a const payload or a `jsonDecode`.
List<Map<String, Object?>> blockItems(Object? raw) {
  if (raw is! List) return const <Map<String, Object?>>[];

  final List<Map<String, Object?>> rows = <Map<String, Object?>>[];
  for (final Object? row in raw) {
    if (row is Map) {
      rows.add(
        Map<String, Object?>.fromEntries(
          row.entries
              .where((MapEntry<Object?, Object?> e) => e.key is String)
              .map((MapEntry<Object?, Object?> e) =>
                  MapEntry<String, Object?>(e.key! as String, e.value)),
        ),
      );
    }
  }
  return rows;
}

/// A block's heading, and its tagline when it has one.
///
/// Whether this is drawn at all is the `show_heading` token's business, which
/// the block decides — this widget only draws what it is given.
class BlockHeading extends StatelessWidget {
  const BlockHeading({super.key, this.heading, this.tagline, this.trailing});

  final String? heading;
  final String? tagline;

  /// An optional action on the right, for a block whose config carries one.
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final Widget text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (heading != null)
          Text(
            heading!,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 16,
              height: 1.25,
              fontWeight: FontWeight.w700,
              color: Color(0xFF152033),
            ),
          ),
        if (tagline != null) ...<Widget>[
          const SizedBox(height: 2),
          Text(
            tagline!,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
              height: 1.3,
              color: Color(0xFF5B657A),
            ),
          ),
        ],
      ],
    );

    if (trailing == null) return text;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Expanded(child: text),
        const SizedBox(width: 8),
        trailing!,
      ],
    );
  }
}

/// A price and, when there is one, the struck-through price above it.
///
/// Both are strings from the payload, never formatted here: these blocks point
/// at categories and campaigns as often as at a single SKU, so "₹149 onwards"
/// is real copy and parsing it into a number would lose it.
class BlockPrice extends StatelessWidget {
  const BlockPrice({super.key, this.price, this.mrp});

  final String? price;
  final String? mrp;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: <Widget>[
        if (price != null)
          Text(
            price!,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: Color(0xFF152033),
            ),
          ),
        if (price != null && mrp != null) const SizedBox(width: 4),
        if (mrp != null)
          Text(
            mrp!,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 11,
              color: Color(0xFF8B95A8),
              decoration: TextDecoration.lineThrough,
            ),
          ),
      ],
    );
  }
}

/// A discount flash over a tile or card.
///
/// Its colours are fixed, not tokens. An offer badge is one of the things
/// 10-sdui.md §3 keeps out of the vocabulary: it has to stay recognisable
/// across every placement, and §4.4's contrast check cannot run against
/// arbitrary artwork underneath it.
class BlockBadge extends StatelessWidget {
  const BlockBadge({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: Color(0xFFE85D04),
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(6),
          bottomRight: Radius.circular(6),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        child: Text(
          text,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 10,
            height: 1.3,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
