/// Platform-specific factory for local-file video controllers.
///
/// `VideoPlayerController.file` requires `dart:io`, which is unavailable on
/// the web. Reels bundled with the app use asset sources, so the web build
/// only needs this factory to report an unsupported source type.
library;

export 'file_video_controller_io.dart'
    if (dart.library.js_interop) 'file_video_controller_web.dart';
