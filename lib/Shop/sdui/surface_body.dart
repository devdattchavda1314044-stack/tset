import 'package:flutter/foundation.dart';

import 'render/section_model.dart';

/// The app half of `composed` — who owns a surface's body
/// (12-sdui-generic-catalogue.md §3.1).
///
/// ## Why this is its own file
///
/// The rule used to live inline in `HomeConfig.fromPayload`, which was correct
/// and invisible while `shops.home` was the only surface the app rendered. A
/// second surface would have meant a second copy, and this is the single worst
/// rule in the contract to have two of: §3.1 spells out that both ways of
/// misreading an omission are catastrophic, and a divergence between two
/// copies is exactly how one of them starts misreading it.
///
/// So there is one implementation, and every surface's config calls it.
///
/// ## Chrome is passed in, not assumed
///
/// [chrome] is the set of types the *calling screen* draws outside the
/// orderable body. On the home screen that is `home_header`, because
/// `screen.dart` derives both sticky-scroll thresholds from
/// `HeaderSection.referenceHeight`. On the offers screen it is empty — its own
/// chrome is a status bar, a vertical category rail and a filter bar, none of
/// which was ever a section type.
///
/// The server computes the same thing from `SurfaceRegistry::chrome()` when it
/// decides `composed`. The two have to agree about a given surface, and the
/// reason it is stated on both sides rather than sent over the wire is that
/// each side needs it at a different moment: the server before a payload
/// exists, and the app for a payload from a build that predates the surface.
@immutable
class SurfaceBody {
  const SurfaceBody._();

  /// The payload key that hands a surface's body to the server.
  static const String composedKey = 'composed';

  /// The body a payload asks for, or [fallback] when it is not composing.
  ///
  /// **`composed: true` means the panel owns this body**: the app renders
  /// exactly the blocks listed, in the order listed, and nothing else.
  /// **Absent or false means content override only**: each block's `config`
  /// and `style` may be used, but the app keeps its own list and order.
  ///
  /// Both readings of an omission are catastrophic, which is why the server
  /// states which it is (§3.1):
  ///
  /// * Read a short list as *hide the rest* and a header-only payload
  ///   published before the body was placed blanks the screen the first time
  ///   a build that understands ordering replays it from disk cache. A cached
  ///   payload outlives the release that made it.
  /// * Read a short list as *keep the rest* and hiding a block is impossible,
  ///   which is half of what Step D exists to deliver.
  ///
  /// `composed` is additive, so a build older than it ignores the key and
  /// keeps its own body — the degradation 10-sdui.md §6.3 rule 4 requires.
  ///
  /// Chrome is filtered out of the result because the screen draws it itself:
  /// leaving `home_header` in the body would render the header twice, once in
  /// its fixed place and once wherever the payload happened to put it.
  static List<SectionModel> sectionsFrom(
    Map<String, dynamic> payload, {
    required List<SectionModel> fallback,
    Set<String> chrome = const <String>{},
  }) {
    if (payload[composedKey] != true) return fallback;

    return SectionModel.listFrom(payload['sections'])
        .where((SectionModel section) => !chrome.contains(section.type))
        .toList(growable: false);
  }

  /// The payload's section of type [type], or null.
  ///
  /// How a screen reaches its chrome's *content*: the header's placement is
  /// the app's, but its copy and category row come from the payload, so the
  /// home config picks that one section out by type rather than by position.
  /// Position would be the wrong key — chrome is excluded from the orderable
  /// body, so where it sits in `sections` carries no meaning.
  static Map<String, dynamic>? sectionOfType(
    Map<String, dynamic> payload,
    String type,
  ) {
    final Object? sections = payload['sections'];
    if (sections is! List) return null;

    for (final Object? section in sections) {
      if (section is! Map) continue;
      if (section['type'] != type) continue;
      return Map<String, dynamic>.from(section);
    }

    return null;
  }
}
