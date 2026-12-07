import 'package:video_player/video_player.dart';

/// Local-file playback is not available on the web.
///
/// All reels bundled with the app use asset sources, so this branch is only
/// reachable if a caller explicitly provides a file source on the web.
VideoPlayerController createFileVideoController(
  String path, {
  VideoPlayerOptions? options,
}) {
  throw UnsupportedError(
    'VideoSourceType.file is not supported on the web: $path',
  );
}
