import 'package:flutter/material.dart';

import 'media_ref.dart';
import 'render/section_model.dart';
import 'surface_body.dart';

/// The Shop home screen's server-driven content
/// (UDUR Backend Docs/11-home-sdui-build.md §5).
///
/// Parsing rule throughout: **every `fromJson` takes the defaults and falls
/// back field by field.** A missing key, a wrong type or a bad value costs
/// that one field, never the section and never the screen. This is the app
/// half of fail-soft rules 1, 2 and 5 in 10-sdui.md §6.3.
@immutable
class HomeConfig {
  const HomeConfig({required this.header, required this.sections});

  /// The header. Always rendered, always first, never reorderable — see
  /// `ShopHomeSections` for why its placement is not server-driven even
  /// though its content is.
  final HeaderConfig header;

  /// The body, in the order it renders. Never empty: with no payload, or a
  /// payload that does not compose this surface, it is the app's own
  /// compiled-in list.
  final List<SectionModel> sections;

  /// The payload key that hands the body over to the server.
  ///
  /// See [HomeConfig.fromPayload] for what it means and why it has to exist.
  /// The rule itself lives in [SurfaceBody], shared with every other surface.
  static const String composedKey = SurfaceBody.composedKey;

  /// The one section type whose placement the app owns rather than the panel,
  /// **on this surface**. Chrome is per surface: the offers screen has no
  /// header band at all, and its own chrome was never a section type. See
  /// `SurfaceRegistry::chrome()` for the server's half of the same fact.
  static const String headerType = 'home_header';

  /// This surface's chrome, in the shape [SurfaceBody.sectionsFrom] takes.
  static const Set<String> chrome = <String>{headerType};

  /// Builds from a `/surfaces/shops.home` payload.
  ///
  /// Two separate things happen here, and they have different rules.
  ///
  /// **The header's content** is merged field by field over [fallback], as it
  /// always was: a key the payload omits keeps the app's default, which is
  /// what lets the server send only what it means to change.
  ///
  /// **The body** is taken wholesale, but only when the payload says
  /// `"composed": true`. That flag is the difference between "the panel is
  /// overriding some content" and "the panel owns this page", and it exists
  /// because the two cannot be told apart from an omission:
  ///
  /// * Without it, a payload listing fewer blocks than the app ships is
  ///   ambiguous — it could mean *hide the rest*, or it could simply be an
  ///   older payload from before those blocks were placed. Reading it as
  ///   "hide" would blank most of the home screen the moment a cached v4
  ///   payload (which carries only `home_header`) was replayed on a build
  ///   that understands ordering. Reading it as "keep" would make hiding
  ///   impossible, which is half of what Step D is for.
  /// * With it, both work: an un-composed payload drives content only and the
  ///   app's own body renders, while a composed payload is authoritative over
  ///   order *and* membership, so a block removed in the panel disappears.
  ///
  /// `composed` is additive, so an old build ignores it and keeps its own
  /// body — exactly the degradation rule 4 requires.
  factory HomeConfig.fromPayload(
    Map<String, dynamic> payload, {
    required HomeConfig fallback,
  }) {
    HeaderConfig header = fallback.header;

    // The chrome's *content*, picked out by type rather than by position —
    // chrome is excluded from the orderable body, so where the header sits in
    // `sections` carries no meaning.
    final Map<String, dynamic>? headerSection =
        SurfaceBody.sectionOfType(payload, headerType);

    if (headerSection != null) {
      final Object? config = headerSection['config'];
      header = HeaderConfig.fromJson(
        config is Map
            ? Map<String, dynamic>.from(config)
            : const <String, dynamic>{},
        items: headerSection['items'] is List
            ? headerSection['items'] as List<Object?>
            : const <Object?>[],
        fallback: fallback.header,
      );
    }

    return HomeConfig(
      // The body, through the one implementation of §3.1 every surface shares.
      sections: SurfaceBody.sectionsFrom(
        payload,
        fallback: fallback.sections,
        chrome: chrome,
      ),
      header: header,
    );
  }
}

/// The header section: `lib/Shop/header/header_section.dart`.
@immutable
class HeaderConfig {
  const HeaderConfig({
    required this.background,
    required this.brand,
    required this.deliveryTime,
    required this.address,
    required this.profileIcon,
    required this.searchPlaceholder,
    required this.categories,
  });

  final BackgroundSpec background;
  final String brand;
  final String deliveryTime;
  final String address;
  final MediaRef profileIcon;
  final String searchPlaceholder;
  final List<HeaderCategory> categories;

  /// The key of the tab that shows the home page: `all`, or the first tab when
  /// the panel's header has no `all`.
  String get homeKey {
    const String all = 'all';
    if (categories.isEmpty) return all;

    return categories.any((HeaderCategory category) => category.key == all)
        ? all
        : categories.first.key;
  }

  /// The header as the tab [key] shows it: with the tab's own background when
  /// it has one, otherwise unchanged.
  HeaderConfig forTab(String key) {
    for (final HeaderCategory category in categories) {
      final BackgroundSpec? own = category.background;
      if (category.key != key || own == null) continue;

      return HeaderConfig(
        background: own,
        brand: brand,
        deliveryTime: deliveryTime,
        address: address,
        profileIcon: profileIcon,
        searchPlaceholder: searchPlaceholder,
        categories: categories,
      );
    }

    return this;
  }

  factory HeaderConfig.fromJson(
    Map<String, dynamic> config, {
    required List<Object?> items,
    required HeaderConfig fallback,
  }) {
    final List<HeaderCategory> parsed = <HeaderCategory>[];
    for (final Object? item in items) {
      if (item is! Map) continue;
      final HeaderCategory? category = HeaderCategory.fromJson(
        Map<String, dynamic>.from(item),
        fallback: fallback.categories,
      );
      if (category != null) parsed.add(category);
    }

    return HeaderConfig(
      background: BackgroundSpec.fromJson(
        config['background'],
        fallback: fallback.background,
      ),
      brand: _string(config['brand'], fallback.brand),
      deliveryTime: _string(config['delivery_time'], fallback.deliveryTime),
      address: _string(config['address'], fallback.address),
      profileIcon: MediaRef.fromJson(
        config['profile_icon'],
        fallback: fallback.profileIcon,
      ),
      searchPlaceholder:
          _string(config['search_placeholder'], fallback.searchPlaceholder),
      // An empty list is far more likely a payload mistake than an intent to
      // ship a header with no navigation, so the bundled set is kept.
      categories: parsed.isEmpty ? fallback.categories : parsed,
    );
  }
}

/// One entry in the header's category row.
@immutable
class HeaderCategory {
  const HeaderCategory({
    required this.key,
    required this.label,
    required this.icon,
    this.background,
  });

  /// Stable identity. Selection matches on this, never on [label] — see
  /// 11-home-sdui-build.md §4.1, where renaming a category must not change
  /// which content a tap shows.
  final String key;
  final String label;
  final MediaRef icon;

  /// The header's colour while this tab is selected; null follows the header.
  final BackgroundSpec? background;

  /// Returns null for a row with no usable label, so a malformed entry
  /// disappears instead of rendering as a blank tab.
  static HeaderCategory? fromJson(
    Map<String, dynamic> json, {
    required List<HeaderCategory> fallback,
  }) {
    final String label = _string(json['label'], '');
    if (label.isEmpty) return null;

    final String key = _string(json['key'], label.toLowerCase());

    // If the server sends no icon for a key the app already ships, reuse the
    // bundled one rather than rendering an empty square.
    MediaRef bundled = const MediaRef();
    for (final HeaderCategory candidate in fallback) {
      if (candidate.key == key) {
        bundled = candidate.icon;
        break;
      }
    }

    return HeaderCategory(
      key: key,
      label: label,
      icon: MediaRef.fromJson(json['icon'], fallback: bundled),
      background: _tabBackground(json['background']),
    );
  }

  /// A tab's background is a gradient or nothing: anything else, or one with
  /// too few usable colours, leaves the tab on the shared header.
  static BackgroundSpec? _tabBackground(Object? value) {
    if (value is! Map || value['kind'] != 'gradient') return null;

    final BackgroundSpec spec = BackgroundSpec.fromJson(
      value,
      fallback: const BackgroundSpec(),
    );
    return spec.isGradient ? spec : null;
  }
}

/// A section background: an image or GIF, or a gradient.
@immutable
class BackgroundSpec {
  const BackgroundSpec({this.media, this.gradient});

  final MediaRef? media;
  final Gradient? gradient;

  bool get isGradient => gradient != null;

  static BackgroundSpec fromJson(
    Object? value, {
    required BackgroundSpec fallback,
  }) {
    if (value is! Map) return fallback;

    final String kind = _string(value['kind'], 'image');

    if (kind == 'gradient') {
      final Gradient? gradient = _gradient(value['stops'], value['direction']);
      return gradient == null ? fallback : BackgroundSpec(gradient: gradient);
    }

    return BackgroundSpec(
      media: MediaRef.fromJson(
        value,
        fallback: fallback.media ?? const MediaRef(),
      ),
    );
  }

  /// The panel's direction tokens (`HeaderFill::DIRECTIONS` on the server).
  /// A missing or unknown token runs top to bottom, as every gradient did
  /// before there was a choice.
  static const Map<String, (Alignment, Alignment)> _directions =
      <String, (Alignment, Alignment)>{
    'down': (Alignment.topCenter, Alignment.bottomCenter),
    'up': (Alignment.bottomCenter, Alignment.topCenter),
    'right': (Alignment.centerLeft, Alignment.centerRight),
    'left': (Alignment.centerRight, Alignment.centerLeft),
    'down_right': (Alignment.topLeft, Alignment.bottomRight),
    'down_left': (Alignment.topRight, Alignment.bottomLeft),
    'up_right': (Alignment.bottomLeft, Alignment.topRight),
    'up_left': (Alignment.bottomRight, Alignment.topLeft),
  };

  /// `[{"color": "#RRGGBB", "at": 0.0}, …]`. Needs at least two usable stops;
  /// anything less is not a gradient, and falling back beats guessing.
  static Gradient? _gradient(Object? raw, Object? direction) {
    if (raw is! List || raw.length < 2) return null;

    final List<Color> colors = <Color>[];
    final List<double> stops = <double>[];
    bool allPlaced = true;

    for (final Object? entry in raw) {
      if (entry is! Map) continue;
      final Color? color = _color(entry['color']);
      if (color == null) continue;
      final Object? at = entry['at'];
      colors.add(color);
      if (at is num) {
        stops.add(at.toDouble().clamp(0.0, 1.0));
      } else {
        allPlaced = false;
      }
    }

    if (colors.length < 2) return null;

    final (Alignment begin, Alignment end) =
        _directions[direction] ?? _directions['down']!;

    return LinearGradient(
      begin: begin,
      end: end,
      colors: colors,
      // Null spreads the colours evenly.
      stops: allPlaced ? stops : null,
    );
  }

  static Color? _color(Object? value) {
    if (value is! String) return null;
    final String hex = value.replaceFirst('#', '').trim();
    if (hex.length != 6 && hex.length != 8) return null;
    final int? parsed =
        int.tryParse(hex.length == 6 ? 'FF$hex' : hex, radix: 16);
    return parsed == null ? null : Color(parsed);
  }
}

String _string(Object? value, String fallback) {
  if (value is! String) return fallback;
  final String trimmed = value.trim();
  return trimmed.isEmpty ? fallback : trimmed;
}
