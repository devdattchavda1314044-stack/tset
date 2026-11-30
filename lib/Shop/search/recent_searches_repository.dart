import 'dart:convert';
import 'dart:io';

/// Manages persistence and in-memory cache for user search history.
///
/// Only stores terms explicitly submitted by the user or selected from
/// search suggestions/recent searches. Case-insensitive and trimmed.
class RecentSearchesRepository {
  RecentSearchesRepository._();
  static final RecentSearchesRepository instance = RecentSearchesRepository._();

  static const int maxRecentSearches = 10;
  static const String _fileName = 'recent_searches.json';

  List<String> _cached = <String>[];
  bool _isLoaded = false;

  List<String> get searches => List<String>.unmodifiable(_cached);

  Future<List<String>> load() async {
    if (_isLoaded) return searches;
    try {
      final File? file = await _resolveStorageFile();
      if (file != null && await file.exists()) {
        final String content = await file.readAsString();
        final dynamic decoded = jsonDecode(content);
        if (decoded is List) {
          _cached = decoded
              .map((dynamic item) => item.toString().trim())
              .where((String item) => item.isNotEmpty)
              .toList(growable: true);
        }
      }
    } catch (_) {}
    _isLoaded = true;
    return searches;
  }

  Future<void> addSearch(String rawQuery) async {
    final String query = rawQuery.trim();
    if (query.isEmpty) return;

    if (!_isLoaded) {
      await load();
    }

    // Remove any case-insensitive duplicate so newest is moved to the top.
    final String needle = query.toLowerCase();
    _cached.removeWhere((String item) => item.toLowerCase() == needle);
    _cached.insert(0, query);

    if (_cached.length > maxRecentSearches) {
      _cached = _cached.sublist(0, maxRecentSearches);
    }

    await _persist();
  }

  Future<void> removeSearch(String rawQuery) async {
    final String needle = rawQuery.trim().toLowerCase();
    if (!_isLoaded) {
      await load();
    }
    _cached.removeWhere((String item) => item.toLowerCase() == needle);
    await _persist();
  }

  Future<void> clearAll() async {
    _cached.clear();
    await _persist();
  }

  Future<void> _persist() async {
    try {
      final File? file = await _resolveStorageFile();
      if (file != null) {
        await file.writeAsString(jsonEncode(_cached), flush: true);
      }
    } catch (_) {}
  }

  Future<File?> _resolveStorageFile() async {
    final List<String> candidates = <String>[
      '/data/user/0/com.example.main_user_app/files/$_fileName',
      '/data/data/com.example.main_user_app/files/$_fileName',
      '${Directory.systemTemp.path}/$_fileName',
    ];

    for (final String path in candidates) {
      try {
        final File file = File(path);
        if (!file.parent.existsSync()) {
          file.parent.createSync(recursive: true);
        }
        return file;
      } catch (_) {}
    }
    return null;
  }
}
