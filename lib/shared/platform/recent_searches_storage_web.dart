import 'package:shared_preferences/shared_preferences.dart';

/// Web recent-search storage backed by `shared_preferences` (localStorage).
///
/// The public surface matches `recent_searches_storage_io.dart` so the
/// repository code stays platform-agnostic.
class RecentSearchesStorage {
  static const String _key = 'udur_recent_searches';

  Future<List<String>> read() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      return prefs.getStringList(_key) ?? <String>[];
    } catch (_) {
      return <String>[];
    }
  }

  Future<void> write(List<String> items) async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(_key, items);
    } catch (_) {}
  }
}
