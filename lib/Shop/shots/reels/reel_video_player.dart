import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import '../../../shared/widgets/skeleton_loading/skeleton_loading.dart';

/// Renders a reel video without rebuilding on every playback position tick.
///
/// The controller notifies listeners several times per second while a reel
/// plays. Only initialization state and intrinsic video size affect this
/// widget's tree, so a direct listener compares those two values and calls
/// [setState] only when they change. Playback progress is consumed by
/// `ReelProgressBar`'s own leaf listener, which stays independent.
class ReelVideoPlayer extends StatefulWidget {
  const ReelVideoPlayer({
    super.key,
    required this.controller,
    required this.isPaused,
    required this.onCenterTap,
  });

  final VideoPlayerController? controller;
  final bool isPaused;
  final VoidCallback onCenterTap;

  @override
  State<ReelVideoPlayer> createState() => _ReelVideoPlayerState();
}

class _ReelVideoPlayerState extends State<ReelVideoPlayer> {
  VideoPlayerController? _controller;
  bool _isInitialized = false;
  Size _videoSize = Size.zero;

  @override
  void initState() {
    super.initState();
    _attach(widget.controller);
  }

  @override
  void didUpdateWidget(covariant ReelVideoPlayer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(widget.controller, oldWidget.controller)) {
      _detach();
      _attach(widget.controller);
    }
  }

  @override
  void dispose() {
    _detach();
    super.dispose();
  }

  void _attach(VideoPlayerController? controller) {
    _controller = controller;
    if (controller == null) {
      _isInitialized = false;
      _videoSize = Size.zero;
      return;
    }
    _syncFrom(controller.value);
    controller.addListener(_onControllerValue);
  }

  void _detach() {
    _controller?.removeListener(_onControllerValue);
  }

  void _syncFrom(VideoPlayerValue value) {
    _isInitialized = value.isInitialized;
    _videoSize = value.size;
  }

  void _onControllerValue() {
    final VideoPlayerController? controller = _controller;
    if (controller == null) return;
    final VideoPlayerValue value = controller.value;
    if (value.isInitialized != _isInitialized || value.size != _videoSize) {
      setState(() => _syncFrom(value));
    }
  }

  @override
  Widget build(BuildContext context) {
    final VideoPlayerController? c = _controller;

    if (c == null) {
      return GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onCenterTap,
        child: const SkeletonShimmerScope(
          child: Center(
            child: SkeletonBox(
              width: 220,
              height: 360,
              color: Color(0xFF191919),
              highlightColor: Color(0xFF2A2A2A),
            ),
          ),
        ),
      );
    }

    Widget playerContent;
    if (_isInitialized) {
      playerContent = FittedBox(
        fit: BoxFit.cover,
        clipBehavior: Clip.hardEdge,
        child: SizedBox(
          width: _videoSize.width,
          height: _videoSize.height,
          child: VideoPlayer(c),
        ),
      );
    } else {
      playerContent = const SkeletonShimmerScope(
        child: Center(
          child: SkeletonBox(
            width: 220,
            height: 360,
            color: Color(0xFF191919),
            highlightColor: Color(0xFF2A2A2A),
          ),
        ),
      );
    }

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: widget.onCenterTap,
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          playerContent,
          if (widget.isPaused && _isInitialized)
            Center(
              child: AnimatedOpacity(
                opacity: widget.isPaused ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 200),
                child: Container(
                  width: 64,
                  height: 64,
                  decoration: const BoxDecoration(
                    color: Color(0x66000000),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.play_arrow_rounded,
                    color: Colors.white,
                    size: 40,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
