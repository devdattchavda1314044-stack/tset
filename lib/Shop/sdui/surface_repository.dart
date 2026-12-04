import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'surface_client.dart';

/// Three-tier resolution for **one** surface, whichever surface that is
/// (UDUR Backend Docs/11-home-sdui-build.md §8).
///
///   1. **Network** — a fresh payload, written to disk with its ETag.
///   2. **Disk cache** — the last good payload, shown *immediately* on launch.
///   3. **Compiled-in defaults** — the app's own constants, so a first launch
///      with no network renders a correct, complete screen.
///
/// The ordering matters as much as the tiers: [load] never awaits the network,
/// so a screen is never gated on a request. [refresh] arrives later and swaps
/// in, which is why a slow connection costs nothing visible.
///
/// ## Why this is generic
///
/// This was `HomeConfigRepository`, with `surfaceKey = 'shops.home'` and two
/// `SharedPreferences` keys spelled out as constants. A second surface had two
/// possible shapes: copy the file and change three strings, or parameterise
/// it. The copy loses immediately — every one of the careful behaviours below
/// is a bug fixed once and then available to be un-fixed in the duplicate:
///
/// * nothing in [refresh] may throw, because it runs unawaited from
///   `initState` and `SharedPreferences` needs a platform channel a widget
///   test does not have;
/// * a cache that cannot be *written* must not discard a good payload;
/// * a cache that cannot be *read* must fall through to tier 3, not fail;
/// * parsing falls back to the defaults rather than throwing during a build.
///
/// So: one implementation, parameterised by key, parse function and defaults.
/// `T` is whatever a surface's config type happens to be — the home screen's
/// carries a header beside its sections, the offers screen's carries only
/// sections — and this class never looks inside it.
///
/// ## Its own cache entry and its own ETag
///
/// Derived from the key, so two surfaces can never share a cache line: for
/// `shops.home` they are `sdui.shops_home.payload` and `sdui.shops_home.etag`,
/// which are **exactly** the strings the home screen has always used. An
/// install upgrading to this build keeps the cache it already had, which
/// matters because tier 2 is what makes a cold launch instant.
class SurfaceRepository<T> {
  // `prefer_initializing_formals` cannot apply here: the fields are private,
  // and an initializing formal for a private field would have to be named
  // `_defaults` / `_parse`, which Dart forbids for a *named* parameter. The
  // fields stay private because nothing outside this class may read them.
  // ignore: prefer_initializing_formals
  SurfaceRepository({
    required this.surfaceKey,
    required T defaults,
    required T Function(Map<String, dynamic> payload) parse,
    SurfaceClient? client,
    this.clearOnMissing = false,
  })
      :
        // ignore: prefer_initializing_formals
        _defaults = defaults,
        // ignore: prefer_initializing_formals
        _parse = parse,
        _client = client ?? SurfaceClient();

  /// Which surface this repository reads: `shops.home`, `shops.offers`.
  final String surfaceKey;

  /// Whether a "nothing published" answer drops the saved copy and returns the
  /// defaults. Off for a screen, which keeps the last page it was given; on for
  /// a header tab's page, which exists only while the panel publishes it.
  final bool clearOnMissing;

  final T _defaults;
  final T Function(Map<String, dynamic> payload) _parse;
  final SurfaceClient _client;

  /// The disk-cache key for a surface, so a test can seed tier 2 or prove
  /// tier 3 with it empty.
  ///
  /// Dots become underscores because a `SharedPreferences` key is opaque and a
  /// dotted one reads like a path when it is not. The shape is fixed here
  /// rather than passed in, so adding a surface cannot accidentally collide
  /// with another's cache — the key *is* the namespace.
  static String payloadKeyFor(String surfaceKey) =>
      'sdui.${_slug(surfaceKey)}.payload';

  static String etagKeyFor(String surfaceKey) =>
      'sdui.${_slug(surfaceKey)}.etag';

  static String _slug(String surfaceKey) => surfaceKey.replaceAll('.', '_');

  String get _payloadPrefsKey => payloadKeyFor(surfaceKey);

  String get _etagPrefsKey => etagKeyFor(surfaceKey);

  /// Tier 2 then 3. Fast, synchronous-feeling, never touches the network.
  Future<T> load() async {
    final Map<String, dynamic>? cached = await _readCache();
    if (cached == null) return _defaults;

    return _parsed(cached);
  }

  /// Tier 1. Returns null when nothing changed or nothing could be fetched,
  /// so a caller can skip a rebuild.
  ///
  /// Nothing in here is allowed to throw. `SharedPreferences` needs a platform
  /// channel, which a widget test does not have, and this runs unawaited from
  /// `initState` — an escaping error there is an unhandled async failure that
  /// takes the test, or the frame, with it.
  Future<T?> refresh() async {
    SharedPreferences? prefs;
    String? etag;

    try {
      prefs = await SharedPreferences.getInstance();
      etag = prefs.getString(_etagPrefsKey);
    } catch (error) {
      // No storage available. Still worth fetching; it just cannot be
      // conditional, and the result cannot be cached.
      debugPrint('SurfaceRepository($surfaceKey): preferences unavailable ($error)');
    }

    final SurfaceResult? result = await _client.fetch(surfaceKey, etag: etag);

    if (result == null || result.notModified) return null;

    if (result.missing) {
      if (!clearOnMissing) return null;
      await clearCache();
      return _defaults;
    }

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
        debugPrint('SurfaceRepository($surfaceKey): cache write failed ($error)');
      }
    }

    return _parsed(payload);
  }

  /// Drops this surface's cache and its ETag. Useful after a sign-out or a
  /// city change, and the obvious thing to call if a payload is ever
  /// suspected bad.
  ///
  /// One surface only: clearing the home screen's cache must not clear the
  /// offers screen's, because they are independent pages with independent
  /// version numbers.
  Future<void> clearCache() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.remove(_payloadPrefsKey);
      await prefs.remove(_etagPrefsKey);
    } catch (error) {
      debugPrint('SurfaceRepository($surfaceKey): cache clear failed ($error)');
    }
  }

  /// Parsing always falls back to the compiled-in defaults, so a malformed
  /// payload degrades to the app's own look rather than throwing on a build.
  T _parsed(Map<String, dynamic> payload) {
    try {
      return _parse(payload);
    } catch (error) {
      debugPrint('SurfaceRepository($surfaceKey): payload unusable ($error)');
      return _defaults;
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
      debugPrint('SurfaceRepository($surfaceKey): cache unreadable ($error)');
      return null;
    }
  }

  void dispose() => _client.dispose();
}
