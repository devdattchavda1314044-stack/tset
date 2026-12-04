import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

/// What a surface fetch produced.
@immutable
class SurfaceResult {
  const SurfaceResult._({
    this.payload,
    this.etag,
    required this.notModified,
    this.missing = false,
  });

  /// The server's copy is newer; [payload] holds it.
  const SurfaceResult.fresh(Map<String, dynamic> payload, String? etag)
      : this._(payload: payload, etag: etag, notModified: false);

  /// 304 — whatever is cached is still current.
  const SurfaceResult.unchanged() : this._(notModified: true);

  /// 404 — the panel answered, and has nothing published for this surface.
  const SurfaceResult.missing() : this._(notModified: false, missing: true);

  final Map<String, dynamic>? payload;
  final String? etag;
  final bool notModified;
  final bool missing;
}

/// Reads one CMS surface from the panel
/// (UDUR Backend Docs/11-home-sdui-build.md §6.3).
///
/// Every failure returns null rather than throwing. A surface is merchandising:
/// it must never be able to break a launch, so "no answer" and "a bad answer"
/// are the same thing here, and the caller falls back.
class SurfaceClient {
  SurfaceClient({http.Client? client, String? baseUrl})
      : _client = client ?? http.Client(),
        _baseUrl = baseUrl ?? defaultBaseUrl;

  final http.Client _client;
  final String _baseUrl;

  /// Overridable at build time:
  ///   flutter run --dart-define=UDUR_API_BASE=https://panel.udur.in
  ///
  /// The default is the Android emulator's alias for the host machine, which
  /// is what a local `php artisan serve` on port 8000 looks like from a
  /// device. It is a development default and must be set for any real build.
  static const String defaultBaseUrl = String.fromEnvironment(
    'UDUR_API_BASE',
    defaultValue: 'http://10.0.2.2:8000',
  );

  static const Duration _timeout = Duration(seconds: 6);

  /// Fetches `key`, sending [etag] so an unchanged surface costs a 304.
  Future<SurfaceResult?> fetch(String key, {String? etag}) async {
    final Uri uri = Uri.parse('$_baseUrl/api/v1/surfaces/$key');

    try {
      final http.Response response = await _client
          .get(uri, headers: <String, String>{
            'Accept': 'application/json',
            if (etag != null && etag.isNotEmpty) 'If-None-Match': etag,
            'X-Platform': _platform,
          })
          .timeout(_timeout);

      if (response.statusCode == HttpStatus.notModified) {
        return const SurfaceResult.unchanged();
      }

      // 404 means nothing is published for this surface. That is a normal
      // state, not an error; what to do about it is the caller's choice.
      if (response.statusCode == HttpStatus.notFound) {
        return const SurfaceResult.missing();
      }

      if (response.statusCode != HttpStatus.ok) return null;

      final Object? decoded = jsonDecode(utf8.decode(response.bodyBytes));
      if (decoded is! Map) return null;

      final Object? data = decoded['data'];
      if (data is! Map) return null;

      return SurfaceResult.fresh(
        Map<String, dynamic>.from(data),
        response.headers['etag'],
      );
    } catch (error) {
      // Offline, DNS failure, timeout, malformed JSON — all the same answer.
      debugPrint('SurfaceClient: $key unavailable ($error)');
      return null;
    }
  }

  static String get _platform {
    if (kIsWeb) return 'web';
    if (Platform.isAndroid) return 'android';
    if (Platform.isIOS) return 'ios';
    return 'other';
  }

  void dispose() => _client.close();
}
