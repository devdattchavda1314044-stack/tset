/// Token -> Flutter value.
///
/// The vocabulary is fixed by UDUR Backend Docs/03-design-system.md §4.2 and
/// is not extended here: adding a token is a design-system change, not a
/// section change (12-sdui-generic-catalogue.md §9).
///
/// **Why the literals live here.** §4.2 says every token "resolves to
/// constants that already exist in `lib/core/theme/`". That directory does not
/// exist in this app — there is no theme layer at all — so the hex values and
/// step scales documented in §4.2 are reproduced here verbatim. When a theme
/// layer lands, this file is the one place to repoint.
///
/// **Fail-soft rule 2** (10-sdui.md §6.3): an unknown token *value* resolves
/// to that token's default. Never an exception, never a blank band. Every
/// `parse` below therefore takes a default and returns it for anything it does
/// not recognise — including the wrong JSON type, null, and a value that is
/// deliberately locked out.
///
/// **Colour is locked.** `success`, `warning` and `danger`, the checkout CTA,
/// out-of-stock and error text are not in the vocabulary and cannot be themed
/// by anyone (10-sdui.md §3, doc 12 §4). They are listed in
/// [lockedColourNames] and are rejected by [SectionBackground.parse] and
/// [SectionAccent.parse] like any other unknown value.
library;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Names that must never resolve to a background or accent, however they
/// arrive. Kept as data so a test can assert the lock rather than trusting a
/// reviewer to notice one being added to an enum.
const Set<String> lockedColourNames = <String>{
  'success',
  'warning',
  'danger',
  'error',
  'checkout_cta',
  'out_of_stock',
};

/// Every token key in the §4.2 vocabulary.
///
/// The mirror of `StyleTokens::keys()` on the server. It exists so
/// [SectionStyle.fromJson] can record which keys a payload actually named
/// without that list drifting from the fields it then parses.
const List<String> styleTokenKeys = <String>[
  'background',
  'ink',
  'accent',
  'gutter',
  'item_gap',
  'card_size',
  'aspect',
  'corner',
  'columns',
  'bleed_right',
  'divider',
  'show_heading',
  'show_action',
  'autoplay',
];

/// The UDUR brand teal — `primary` in 03-design-system.md §1, and
/// `AppColors.primary` in `udur-customer/lib/core/theme/app_colors.dart`.
///
/// There is one brand teal. Naming it here, once, is what stops a token
/// resolving to a colour nobody chose: the three accent and gradient values
/// below were previously `#00A86B` and `#FF6B2C`, which appear in no document
/// and in no other app in this ecosystem.
const Color brandPrimary = Color(0xFF0C6B58);

/// `primary-dark` in §1 — the hover/pressed step, and the gradient's far end.
const Color brandPrimaryDark = Color(0xFF085544);

/// `accent` in §1. Used for the offer/publish accent rule, never for anything
/// in [lockedColourNames].
const Color brandAccent = Color(0xFFE85D04);

/// `background` — the ground a section paints behind itself (§4.2).
enum SectionBackground {
  surface('surface', Color(0xFFFFFFFF)),
  canvas('canvas', Color(0xFFF3F5F7)),
  muted('muted', Color(0xFFEEF1F6)),
  primarySoft('primary_soft', Color(0xFFE6F5F1)),
  accentSoft('accent_soft', Color(0xFFFFF0E6)),
  peach('peach', Color(0xFFF7D7C3)),
  darkBand('dark_band', Color(0xFF152033)),
  gradientPrimary('gradient_primary', brandPrimary),
  custom('custom', Color(0xFFFFFFFF));

  const SectionBackground(this.token, this.color);

  final String token;

  /// The flat colour. For [gradientPrimary] this is the gradient's first stop,
  /// so a caller that cannot paint a gradient still gets a sane ground.
  final Color color;

  /// `gradient_primary` -> `AppGradients.primary` in §4.2. The stops are the
  /// brand pair from §1 — `primary` into `primary-dark` — so the gradient is
  /// derived, not invented. A flat [color] is the fallback for callers that
  /// take a `Color`.
  ///
  /// Worth knowing when a real theme layer lands: `udur-customer`'s
  /// `AppColors.gradientPrimaryEnd` is `#12A389`, a *lighter* teal, so that
  /// app's primary gradient runs the other way. §1 names no gradient-end
  /// token, so the two will need reconciling; until then the documented
  /// `primary-dark` is the only sourced value.
  Gradient? get gradient => this == SectionBackground.gradientPrimary
      ? const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[brandPrimary, brandPrimaryDark],
        )
      : null;

  static SectionBackground parse(
    Object? value, {
    SectionBackground fallback = SectionBackground.surface,
  }) {
    if (value is! String) return fallback;
    final String token = value.trim().toLowerCase();
    if (lockedColourNames.contains(token)) return fallback;
    for (final SectionBackground candidate in SectionBackground.values) {
      if (candidate.token == token) return candidate;
    }
    return fallback;
  }
}

/// `ink` — `auto` derives from the background's luminance (§4.2). The app
/// stays light-themed; this only inverts a band.
enum SectionInk {
  auto('auto'),
  dark('dark'),
  light('light');

  const SectionInk(this.token);

  final String token;

  static SectionInk parse(
    Object? value, {
    SectionInk fallback = SectionInk.auto,
  }) {
    if (value is! String) return fallback;
    final String token = value.trim().toLowerCase();
    for (final SectionInk candidate in SectionInk.values) {
      if (candidate.token == token) return candidate;
    }
    return fallback;
  }
}

/// `accent` — the 3px rule left of a heading (§4.2).
enum SectionAccent {
  none('none', null),
  primary('primary', brandPrimary),
  accent('accent', brandAccent),
  custom('custom', null);

  const SectionAccent(this.token, this.color);

  final String token;
  final Color? color;

  static SectionAccent parse(
    Object? value, {
    SectionAccent fallback = SectionAccent.none,
  }) {
    if (value is! String) return fallback;
    final String token = value.trim().toLowerCase();
    if (lockedColourNames.contains(token)) return fallback;
    for (final SectionAccent candidate in SectionAccent.values) {
      if (candidate.token == token) return candidate;
    }
    return fallback;
  }
}

/// `gutter` and `item_gap` — the §4.2 spacing steps.
enum SpacingToken {
  none('none', 0),
  xs('xs', 4),
  sm('sm', 8),
  md('md', 12),
  lg('lg', 16),
  xl('xl', 20),
  xxl('xxl', 24);

  const SpacingToken(this.token, this.value);

  final String token;
  final double value;

  static SpacingToken parse(
    Object? value, {
    SpacingToken fallback = SpacingToken.md,
  }) {
    if (value is! String) return fallback;
    final String token = value.trim().toLowerCase();
    for (final SpacingToken candidate in SpacingToken.values) {
      if (candidate.token == token) return candidate;
    }
    return fallback;
  }
}

/// `corner` -> `AppRadius` in §4.2. Default `md`, the card radius.
enum CornerToken {
  none('none', 0),
  xs('xs', 6),
  sm('sm', 8),
  md('md', 12),
  lg('lg', 16),
  xl('xl', 20),
  full('full', 9999);

  const CornerToken(this.token, this.value);

  final String token;
  final double value;

  BorderRadius get radius => BorderRadius.circular(value);

  static CornerToken parse(
    Object? value, {
    CornerToken fallback = CornerToken.md,
  }) {
    if (value is! String) return fallback;
    final String token = value.trim().toLowerCase();
    for (final CornerToken candidate in CornerToken.values) {
      if (candidate.token == token) return candidate;
    }
    return fallback;
  }
}

/// `card_size` — logical px of card width in a rail (§4.2). Grids ignore it
/// and use `columns`.
enum CardSizeToken {
  s('s', 140),
  m('m', 164),
  l('l', 188),
  xl('xl', 220);

  const CardSizeToken(this.token, this.width);

  final String token;
  final double width;

  static CardSizeToken parse(
    Object? value, {
    CardSizeToken fallback = CardSizeToken.m,
  }) {
    if (value is! String) return fallback;
    final String token = value.trim().toLowerCase();
    for (final CardSizeToken candidate in CardSizeToken.values) {
      if (candidate.token == token) return candidate;
    }
    return fallback;
  }
}

/// `aspect` — media frames only (§4.2).
enum AspectToken {
  square('1:1', 1),
  fourFive('4:5', 4 / 5),
  threeFour('3:4', 3 / 4),
  sixteenNine('16:9', 16 / 9),
  nineSixteen('9:16', 9 / 16);

  const AspectToken(this.token, this.ratio);

  final String token;

  /// Width divided by height, ready for `AspectRatio.aspectRatio`.
  final double ratio;

  static AspectToken parse(
    Object? value, {
    AspectToken fallback = AspectToken.sixteenNine,
  }) {
    if (value is! String) return fallback;
    final String token = value.trim().toLowerCase();
    for (final AspectToken candidate in AspectToken.values) {
      if (candidate.token == token) return candidate;
    }
    return fallback;
  }
}

/// One section's resolved style.
///
/// Built only through [SectionStyle.fromJson], which cannot throw and cannot
/// produce an out-of-vocabulary value. [defaults] is what every section gets
/// when the payload carries no `style` at all — which is the common case and
/// the one [isDefault] exists to make free.
@immutable
class SectionStyle {
  const SectionStyle({
    this.background = SectionBackground.surface,
    this.ink = SectionInk.auto,
    this.accent = SectionAccent.none,
    this.gutter = SpacingToken.md,
    this.itemGap = SpacingToken.md,
    this.cardSize = CardSizeToken.m,
    // 16:9, the one ratio §4.2 names (it pins `banner_video` to it). The
    // mirror of StyleTokens::vocabulary()'s default, and deliberately the
    // only one: the server strips a token equal to its default, so a block
    // that kept its own fallback would make an explicit choice of that
    // value unreachable.
    this.aspect = AspectToken.sixteenNine,
    this.corner = CornerToken.md,
    this.columns,
    this.bleedRight = true,
    this.divider = false,
    this.showHeading = true,
    this.showAction = true,
    this.autoplay = false,
    this.customBackground,
    this.customAccent,
    this.explicitTokens = const <String>{},
  });

  /// Every token at its §4.2 default.
  static const SectionStyle defaults = SectionStyle();

  /// The token keys the payload actually carried.
  ///
  /// A resolved value cannot tell you whether it was *chosen*. Every token has
  /// a default, so `gutter` reads as `md` whether the panel asked for `md` or
  /// said nothing at all — and the two must render differently: saying nothing
  /// means "leave this band's own padding alone", while asking for `md` means
  /// "inset it by 12".
  ///
  /// Inferring it from the value is what broke: a payload of only
  /// `{"background": "dark_band"}` resolved `gutter` to its `md` default and
  /// the frame then indented the band 12px on each side, on top of whatever
  /// internal padding the band already had. Nobody asked for that and nothing
  /// in the payload said it.
  ///
  /// Only keys in the §4.2 vocabulary are recorded, so an unknown key still
  /// costs nothing (rule 5).
  final Set<String> explicitTokens;

  /// Whether the payload named [token] at all, as opposed to leaving it to its
  /// default. Use this, never a comparison against the default value.
  bool wasSet(String token) => explicitTokens.contains(token);

  /// True when the payload asked for a horizontal inset. The frame pads only
  /// then — see [explicitTokens].
  bool get hasExplicitGutter => wasSet('gutter');

  final SectionBackground background;
  final SectionInk ink;
  final SectionAccent accent;

  /// §4.2: "The heading and its content always share the same gutter … the
  /// decoder forces them equal." [gutter] is therefore the only horizontal
  /// inset; [itemGap] is the space *between* items.
  final SpacingToken gutter;
  final SpacingToken itemGap;
  final CardSizeToken cardSize;
  final AspectToken aspect;
  final CornerToken corner;

  /// Grid types only; null for rails (§4.2).
  final int? columns;

  final bool bleedRight;
  final bool divider;
  final bool showHeading;
  final bool showAction;
  final bool autoplay;

  /// Set only when [background] is [SectionBackground.custom] and the hex
  /// parsed. A `custom` with no usable hex stays on the default ground rather
  /// than painting an arbitrary colour.
  final Color? customBackground;

  /// Set only when [accent] is [SectionAccent.custom] and the hex parsed.
  final Color? customAccent;

  /// Reads a payload `style` object. Unknown *keys* are ignored (rule 5),
  /// unknown *values* fall back token by token (rule 2), and a `style` that is
  /// not an object at all yields [fallback].
  static SectionStyle fromJson(
    Object? value, {
    SectionStyle fallback = SectionStyle.defaults,
  }) {
    if (value is! Map) return fallback;

    // Which vocabulary keys the payload named, before any of them is
    // resolved — this is the one place the distinction still exists.
    final Set<String> explicit = <String>{
      for (final String token in styleTokenKeys)
        if (value.containsKey(token)) token,
    };

    final SectionBackground background = SectionBackground.parse(
      value['background'],
      fallback: fallback.background,
    );
    final SectionAccent accent = SectionAccent.parse(
      value['accent'],
      fallback: fallback.accent,
    );

    return SectionStyle(
      background: background,
      ink: SectionInk.parse(value['ink'], fallback: fallback.ink),
      accent: accent,
      gutter: SpacingToken.parse(value['gutter'], fallback: fallback.gutter),
      itemGap:
          SpacingToken.parse(value['item_gap'], fallback: fallback.itemGap),
      cardSize:
          CardSizeToken.parse(value['card_size'], fallback: fallback.cardSize),
      aspect: AspectToken.parse(value['aspect'], fallback: fallback.aspect),
      corner: CornerToken.parse(value['corner'], fallback: fallback.corner),
      columns: _columns(value['columns'], fallback.columns),
      bleedRight: _bool(value['bleed_right'], fallback.bleedRight),
      divider: _bool(value['divider'], fallback.divider),
      showHeading: _bool(value['show_heading'], fallback.showHeading),
      showAction: _bool(value['show_action'], fallback.showAction),
      autoplay: _bool(value['autoplay'], fallback.autoplay),
      customBackground: background == SectionBackground.custom
          ? parseHex(value['background_hex']) ?? fallback.customBackground
          : null,
      customAccent: accent == SectionAccent.custom
          ? parseHex(value['accent_hex']) ?? fallback.customAccent
          : null,
      // Union with the fallback's, so layering a payload over an already
      // explicit style does not quietly un-set what the first one chose.
      explicitTokens: <String>{...fallback.explicitTokens, ...explicit},
    );
  }

  /// True when nothing was themed and nothing was asked for.
  bool get isDefault => this == SectionStyle.defaults;

  /// Whether the section frame has anything to do.
  ///
  /// Narrower than `!isDefault` on purpose. The frame draws a ground, a
  /// divider and an explicit gutter, and nothing else; tokens like
  /// `card_size`, `aspect` and `columns` are a block's own business. Deciding
  /// on `!isDefault` would wrap a block in a frame that paints nothing just
  /// because the payload set a token the frame does not own.
  bool get needsFrame =>
      backgroundColor != null ||
      backgroundGradient != null ||
      divider ||
      hasExplicitGutter;

  /// The ground to paint, or null for [SectionBackground.surface] — the
  /// default, where painting white over white only costs a layer.
  Color? get backgroundColor {
    if (background == SectionBackground.custom) return customBackground;
    if (background == SectionBackground.surface) return null;
    return background.color;
  }

  Gradient? get backgroundGradient => background.gradient;

  /// `ink: auto` resolved against the ground (§4.2). A dark ground gets light
  /// ink and the other way round; with no ground at all the app's own dark ink
  /// stands.
  Color get inkColor {
    switch (ink) {
      case SectionInk.dark:
        return const Color(0xFF152033);
      case SectionInk.light:
        return const Color(0xFFFFFFFF);
      case SectionInk.auto:
        final Color ground = backgroundColor ?? SectionBackground.surface.color;
        return ground.computeLuminance() < 0.45
            ? const Color(0xFFFFFFFF)
            : const Color(0xFF152033);
    }
  }

  /// The accent rule's colour, or null for `none`.
  Color? get accentColor =>
      accent == SectionAccent.custom ? customAccent : accent.color;

  EdgeInsets get gutterInsets => EdgeInsets.symmetric(horizontal: gutter.value);

  /// `#RRGGBB` or `#AARRGGBB`, with or without the hash. Anything else is
  /// absent rather than guessed at — §4.4 gates `custom` behind a permission
  /// and a contrast check on the server, so a value arriving malformed here is
  /// a bug upstream and the default is the safer answer.
  static Color? parseHex(Object? value) {
    if (value is! String) return null;
    final String hex = value.replaceFirst('#', '').trim();
    if (hex.length != 6 && hex.length != 8) return null;
    final int? parsed =
        int.tryParse(hex.length == 6 ? 'FF$hex' : hex, radix: 16);
    return parsed == null ? null : Color(parsed);
  }

  static int? _columns(Object? value, int? fallback) {
    if (value == null) return null;
    if (value is! num) return fallback;
    final int columns = value.toInt();
    // §4.2 permits 2, 3 or 4. Anything else is not a grid the app can draw.
    return (columns >= 2 && columns <= 4) ? columns : fallback;
  }

  static bool _bool(Object? value, bool fallback) =>
      value is bool ? value : fallback;

  @override
  bool operator ==(Object other) =>
      other is SectionStyle &&
      other.background == background &&
      other.ink == ink &&
      other.accent == accent &&
      other.gutter == gutter &&
      other.itemGap == itemGap &&
      other.cardSize == cardSize &&
      other.aspect == aspect &&
      other.corner == corner &&
      other.columns == columns &&
      other.bleedRight == bleedRight &&
      other.divider == divider &&
      other.showHeading == showHeading &&
      other.showAction == showAction &&
      other.autoplay == autoplay &&
      other.customBackground == customBackground &&
      other.customAccent == customAccent &&
      // Part of identity, not metadata: two styles that resolve to the same
      // values but differ in what was asked for render differently, because
      // the frame pads only an explicit gutter. This is also what keeps
      // `isDefault` honest — a payload of `{"gutter": "md"}` resolves to the
      // defaults but is not default, and must still get its inset.
      setEquals(other.explicitTokens, explicitTokens);

  @override
  int get hashCode => Object.hash(
        background,
        ink,
        accent,
        gutter,
        itemGap,
        cardSize,
        aspect,
        corner,
        columns,
        bleedRight,
        divider,
        showHeading,
        showAction,
        autoplay,
        customBackground,
        customAccent,
        Object.hashAllUnordered(explicitTokens),
      );
}
