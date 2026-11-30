import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

/// Thin playback progress bar pinned to the bottom of every reel's video.
///
/// Visibility:
///  * rendered as the last child of the reel [Stack], so it paints above the
///    video, gradients and all bottom controls;
///  * raised by the platform bottom inset so it is never hidden behind system
///    chrome or the shell navigation bar;
///  * opaque white track / full-white progress with enough contrast to be
///    clearly visible over the dark bottom gradient.
///
/// Playback:
///  * reads position and duration from the reel's existing controller;
///  * only this leaf rebuilds while the video plays — no timers, no extra
///    controllers, no listeners left behind on disposed controllers;
///  * seeking (tap or drag) goes through the same controller.
class ReelProgressBar extends StatelessWidget {
  const ReelProgressBar({
    super.key,
    required this.controller,
    this.height = 3.0,
    this.bottomInset = 0.0,
  });

  final VideoPlayerController? controller;

  /// Visual thickness in logical pixels (stays in the 2–3px range).
  final double height;

  /// Extra bottom spacing so the bar clears system/navigation overlays.
  final double bottomInset;

  static const Color trackColor = Color(0x7AFFFFFF);
  static const Color progressColor = Color(0xFFFFFFFF);

  static const double _touchHeight = 18.0;

  @override
  Widget build(BuildContext context) {
    final VideoPlayerController? c = controller;

    return RepaintBoundary(
      child: Padding(
        padding: EdgeInsets.only(bottom: bottomInset),
        child: c == null
            ? _bar(context, 0.0, null, null)
            : ValueListenableBuilder<VideoPlayerValue>(
                valueListenable: c,
                builder: (
                  BuildContext context,
                  VideoPlayerValue value,
                  Widget? child,
                ) {
                  final int durationMicros = value.duration.inMicroseconds;
                  final double progress = value.isInitialized && durationMicros > 0
                      ? (value.position.inMicroseconds / durationMicros)
                          .clamp(0.0, 1.0)
                          .toDouble()
                      : 0.0;
                  return _bar(context, progress, c, value);
                },
              ),
      ),
    );
  }

  Widget _bar(
    BuildContext context,
    double progress,
    VideoPlayerController? c,
    VideoPlayerValue? value,
  ) {
    return SizedBox(
      height: _touchHeight + height,
      width: double.infinity,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: c == null
            ? null
            : (TapDownDetails details) =>
                _seek(c, value, details.globalPosition, context),
        onHorizontalDragStart: c == null
            ? null
            : (DragStartDetails details) =>
                _seek(c, value, details.globalPosition, context),
        onHorizontalDragUpdate: c == null
            ? null
            : (DragUpdateDetails details) =>
                _seek(c, value, details.globalPosition, context),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.max,
          children: <Widget>[
            SizedBox(
              height: height,
              child: LayoutBuilder(
                builder: (BuildContext context, BoxConstraints constraints) {
                  final double width = constraints.maxWidth;
                  return DecoratedBox(
                    decoration: const BoxDecoration(color: trackColor),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: SizedBox(
                        width: (width * progress).clamp(0.0, width),
                        height: height,
                        child: const DecoratedBox(
                          decoration: BoxDecoration(color: progressColor),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _seek(
    VideoPlayerController controller,
    VideoPlayerValue? value,
    Offset globalPosition,
    BuildContext context,
  ) {
    if (value == null ||
        !value.isInitialized ||
        value.duration.inMicroseconds <= 0) {
      return;
    }
    final RenderObject? renderObject = context.findRenderObject();
    if (renderObject is! RenderBox || !renderObject.hasSize) return;

    final double localX = renderObject.globalToLocal(globalPosition).dx;
    final double width = renderObject.size.width;
    if (width <= 0) return;

    final double fraction = (localX / width).clamp(0.0, 1.0).toDouble();
    controller.seekTo(value.duration * fraction);
  }
}
