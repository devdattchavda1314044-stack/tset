/// Platform-specific storage for recent search terms.
///
/// Android and other VM targets keep the original JSON-file behaviour; the
/// web build uses `shared_preferences` because `dart:io` is unavailable there.
library;

export 'recent_searches_storage_io.dart'
    if (dart.library.js_interop) 'recent_searches_storage_web.dart';
