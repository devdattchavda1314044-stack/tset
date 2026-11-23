import 'package:flutter/foundation.dart';

import 'home_config.dart';
import 'home_config_defaults.dart';
import 'surface_client.dart';
import 'surface_repository.dart';

/// Three-tier resolution for the Shop home screen
/// (UDUR Backend Docs/11-home-sdui-build.md §8).
///
/// **The tiers now live in [SurfaceRepository]**, which is generic over the
/// surface key and the config type. This class is what is left once the
/// home-specific part is separated out: which key, which defaults, and how to
/// parse. Nothing about its public API changed, which is the point — the home
/// screen and its tests did not move a line (doc 12 §8 step F: a second
/// surface must not be a second copy of the three-tier logic).
///
/// The cache keys are unchanged too, and deliberately so:
/// `SurfaceRepository.payloadKeyFor('shops.home')` is
/// `sdui.shops_home.payload`, exactly the string this class used to spell out.
/// An install upgrading to this build keeps the cache it already had, so a
/// cold launch stays instant instead of falling to tier 3 once.
class HomeConfigRepository {
  HomeConfigRepository({SurfaceClient? client})
      : _surface = SurfaceRepository<HomeConfig>(
          surfaceKey: surfaceKey,
          defaults: HomeConfigDefaults.config,
          parse: _parse,
          client: client,
        );

  static const String surfaceKey = 'shops.home';

  final SurfaceRepository<HomeConfig> _surface;

  /// The disk-cache keys, so a test can seed tier 2 or prove tier 3 with it
  /// empty. Exposed rather than duplicated: a test that hardcoded the string
  /// would keep passing after a rename while testing nothing.
  @visibleForTesting
  static final String payloadCacheKey =
      SurfaceRepository.payloadKeyFor(surfaceKey);

  @visibleForTesting
  static final String etagCacheKey = SurfaceRepository.etagKeyFor(surfaceKey);

  /// Tier 2 then 3. Fast, synchronous-feeling, never touches the network.
  Future<HomeConfig> load() => _surface.load();

  /// Tier 1. Returns null when nothing changed or nothing could be fetched,
  /// so a caller can skip a rebuild.
  Future<HomeConfig?> refresh() => _surface.refresh();

  /// Drops the home screen's cache and its ETag — not the offers screen's.
  Future<void> clearCache() => _surface.clearCache();

  /// Parsing falls back to the compiled-in defaults field by field, so a
  /// malformed payload degrades to the app's own look rather than throwing on
  /// a build.
  static HomeConfig _parse(Map<String, dynamic> payload) =>
      HomeConfig.fromPayload(payload, fallback: HomeConfigDefaults.config);

  void dispose() => _surface.dispose();
}
