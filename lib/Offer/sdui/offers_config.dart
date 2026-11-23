import 'package:flutter/foundation.dart';

import '../../Shop/sdui/render/section_model.dart';
import '../../Shop/sdui/surface_body.dart';
import '../../Shop/sdui/surface_client.dart';
import '../../Shop/sdui/surface_repository.dart';
import 'offer_sections.dart';

/// The Shop offers screen's server-driven content — the second surface
/// (12-sdui-generic-catalogue.md §8 step F).
///
/// ## Why this is so much smaller than `HomeConfig`
///
/// `HomeConfig` carries a `header` beside its sections, because the home
/// screen's chrome is a *section type* whose content is server-driven while
/// its placement is not. This surface has no such thing: the offers screen's
/// chrome — the status/navigation bar, the vertical category rail, the filter
/// bar — are compiled-in widgets that were never section types and are not
/// server-driven at all. So the config is the body and nothing else.
///
/// That asymmetry is the shape of the generalisation. What the two surfaces
/// share is the `composed` rule, which lives once in [SurfaceBody], and the
/// three tiers, which live once in [SurfaceRepository]. What they do not share
/// is which chrome they have — and that is passed in rather than assumed.
@immutable
class OffersConfig {
  const OffersConfig({required this.sections});

  /// The body, in the order it renders. Never empty: with no payload, or a
  /// payload that does not compose this surface, it is the app's own
  /// compiled-in list.
  final List<SectionModel> sections;

  /// The app's compiled-in body. Tier 3.
  static const OffersConfig defaults =
      OffersConfig(sections: OfferSections.defaults);

  /// This surface's chrome: **none**.
  ///
  /// Not an oversight, and stated explicitly rather than left as an empty
  /// literal at the call site. The offers screen draws three things outside
  /// its body, and not one of them is a section type, so there is no type key
  /// to exclude from the body. If its status bar is ever made server-driven,
  /// its key goes here and `SurfaceRegistry::chrome('shops.offers')` on the
  /// server, and nothing else changes.
  static const Set<String> chrome = <String>{};

  /// Builds from a `/surfaces/shops.offers` payload.
  ///
  /// Through the same [SurfaceBody.sectionsFrom] the home screen uses, so
  /// `composed` means exactly one thing in this app. See §3.1 for why an
  /// omission cannot be read without that flag.
  factory OffersConfig.fromPayload(
    Map<String, dynamic> payload, {
    required OffersConfig fallback,
  }) {
    return OffersConfig(
      sections: SurfaceBody.sectionsFrom(
        payload,
        fallback: fallback.sections,
        chrome: chrome,
      ),
    );
  }

  /// This surface's three-tier repository.
  ///
  /// A factory rather than a class: there is no `OffersConfigRepository`,
  /// because a second copy of the three-tier logic is exactly what Step F
  /// says not to write. [SurfaceRepository] is generic over the key and the
  /// config type; this supplies the three things that are specific to the
  /// offers surface and nothing more.
  static SurfaceRepository<OffersConfig> repository({SurfaceClient? client}) {
    return SurfaceRepository<OffersConfig>(
      surfaceKey: surfaceKey,
      defaults: defaults,
      parse: _parse,
      client: client,
    );
  }

  static const String surfaceKey = 'shops.offers';

  /// The disk-cache keys, exposed for the same reason the home screen's are:
  /// a test that hardcoded the string would keep passing after a rename while
  /// testing nothing. They are distinct from the home screen's by
  /// construction — the key is the namespace — so publishing one surface can
  /// never invalidate the other's cache.
  @visibleForTesting
  static final String payloadCacheKey =
      SurfaceRepository.payloadKeyFor(surfaceKey);

  @visibleForTesting
  static final String etagCacheKey = SurfaceRepository.etagKeyFor(surfaceKey);

  static OffersConfig _parse(Map<String, dynamic> payload) =>
      OffersConfig.fromPayload(payload, fallback: defaults);
}
