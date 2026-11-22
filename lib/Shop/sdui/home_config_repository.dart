import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'home_config.dart';
import 'home_config_defaults.dart';
import 'surface_client.dart';

/// Three-tier resolution for the Shop home screen
/// (UDUR Backend Docs/11-home-sdui-build.md §8).
///
///   1. **Network** — a fresh payload, written to disk with its ETag.
///   2. **Disk cache** — the last good payload, shown *immediately* on launch.
///   3. **Compiled-in defaults** — [HomeConfigDefaults], the app's own
///      constants. A first launch with no network renders a correct, complete
///      home screen.
///
/// The ordering matters as much as the tiers: [load] never awaits the network,
/// so the home screen is never gated on a request. [refresh] arrives later and
/// swaps in, which is why a slow connection costs nothing visible.
class HomeConfigRepository {
  HomeConfigRepository({SurfaceClient? client})
      : _client = client ?? SurfaceClient();

  static const String surfaceKey = 'shops.home';

  static const String _payloadPrefsKey = 'sdui.shops_home.payload';
  static const String _etagPrefsKey = 'sdui.shops_home.etag';

  /// The disk-cache keys, so a test can seed tier 2 or prove tier 3 with it
  /// empty. Exposed rather than duplicated: a test that hardcoded the string
  /// would keep passing after a rename while testing nothing.
  @visibleForTesting
  static const String payloadCacheKey = _payloadPrefsKey;

  @visibleForTesting
  static const String etagCacheKey = _etagPrefsKey;

  final SurfaceClient _client;

  /// Tier 2 then 3. Fast, synchronous-feeling, never touches the network.
  Future<HomeConfig> load() async {
    final Map<String, dynamic>? cached = await _readCache();
    if (cached == null) return HomeConfigDefaults.config;

    return _parse(cached);
  }

  /// Tier 1. Returns null when nothing changed or nothing could be fetched,
  /// so a caller can skip a rebuild.
  ///
  /// Nothing in here is allowed to throw. `SharedPreferences` needs a
  /// platform channel, which a widget test does not have, and this runs
  /// unawaited from `initState` — an escaping error there is an unhandled
  /// async failure that takes the test, or the frame, with it.
  Future<HomeConfig?> refresh() async {
    SharedPreferences? prefs;
    String? etag;

    try {
      prefs = await SharedPreferences.getInstance();
      etag = prefs.getString(_etagPrefsKey);
    } catch (error) {
      // No storage available. Still worth fetching; it just cannot be
      // conditional, and the result cannot be cached.
      debugPrint('HomeConfigRepository: preferences unavailable ($error)');
    }

    final SurfaceResult? result = await _client.fetch(surfaceKey, etag: etag);

    if (result == null || result.notModified) return null;

    final Map<String, dynamic> payload = result.payload!;

    if (prefs != null) {
      try {
        await prefs.setString(_payloadPrefsKey, jsonEncode(payload));
        if (result.etag != null) {
          await prefs.setString(_etagPrefsKey, result.etag!);
        }
      } catch (error) {
        // A cache that cannot be written is not a reason to drop a good
        // payload; it only costs the next launch its head start.
        debugPrint('HomeConfigRepository: cache write failed ($error)');
      }
    }

    return _parse(payload);
  }

  /// Drops the cache and its ETag. Useful after a sign-out or a city change,
  /// and the obvious thing to call if a payload is ever suspected bad.
  Future<void> clearCache() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.remove(_payloadPrefsKey);
      await prefs.remove(_etagPrefsKey);
    } catch (error) {
      debugPrint('HomeConfigRepository: cache clear failed ($error)');
    }
  }

  /// Parsing always falls back to the compiled-in defaults, field by field,
  /// so a malformed payload degrades to the app's own look rather than
  /// throwing on a build.
  HomeConfig _parse(Map<String, dynamic> payload) {
    try {
      return HomeConfig.fromPayload(
        payload,
        fallback: HomeConfigDefaults.config,
      );
    } catch (error) {
      debugPrint('HomeConfigRepository: payload unusable ($error)');
      return HomeConfigDefaults.config;
    }
  }

  Future<Map<String, dynamic>?> _readCache() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final String? raw = prefs.getString(_payloadPrefsKey);
      if (raw == null || raw.isEmpty) return null;

      final Object? decoded = jsonDecode(raw);
      return decoded is Map ? Map<String, dynamic>.from(decoded) : null;
    } catch (error) {
      debugPrint('HomeConfigRepository: cache unreadable ($error)');
      return null;
    }
  }

  void dispose() => _client.dispose();
}
