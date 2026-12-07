import '../../shared/platform/recent_searches_storage.dart';

/// Manages persistence and in-memory cache for user search history.
///
/// Only stores terms explicitly submitted by the user or selected from
/// search suggestions/recent searches. Case-insensitive and trimmed.
class RecentSearchesRepository {
  RecentSearchesRepository._();
  static final RecentSearchesRepository instance = RecentSearchesRepository._();

  static const int maxRecentSearches = 10;

  final RecentSearchesStorage _storage = RecentSearchesStorage();

  List<String> _cached = <String>[];
  bool _isLoaded = false;

  List<String> get searches => List<String>.unmodifiable(_cached);

  Future<List<String>> load() async {
    if (_isLoaded) return searches;
    try {
      final List<String> stored = await _storage.read();
      _cached = stored
          .map((String item) => item.trim())
          .where((String item) => item.isNotEmpty)
          .toList(growable: true);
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
      await _storage.write(_cached);
    } catch (_) {}
  }
}
