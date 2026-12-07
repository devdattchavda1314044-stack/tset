import 'dart:convert';
import 'dart:io';

/// File-based recent-search storage used on Android, iOS, desktop and tests.
///
/// Preserves the original persistence path used by
/// `RecentSearchesRepository` so existing search history survives the refactor.
class RecentSearchesStorage {
  static const String _fileName = 'recent_searches.json';

  Future<List<String>> read() async {
    try {
      final File? file = await _resolveStorageFile();
      if (file == null || !await file.exists()) return <String>[];
      final dynamic decoded = jsonDecode(await file.readAsString());
      if (decoded is List) {
        return decoded
            .map((dynamic item) => item.toString())
            .toList(growable: false);
      }
    } catch (_) {}
    return <String>[];
  }

  Future<void> write(List<String> items) async {
    try {
      final File? file = await _resolveStorageFile();
      if (file != null) {
        await file.writeAsString(jsonEncode(items), flush: true);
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
