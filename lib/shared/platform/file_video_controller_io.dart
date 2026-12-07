import 'dart:io';

import 'package:video_player/video_player.dart';

/// Creates a video controller for a local file path on VM platforms.
VideoPlayerController createFileVideoController(
  String path, {
  VideoPlayerOptions? options,
}) {
  return VideoPlayerController.file(File(path), videoPlayerOptions: options);
}
