import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class ReelVideoPlayer extends StatelessWidget {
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
  Widget build(BuildContext context) {
    final VideoPlayerController? c = controller;

    if (c == null) {
      return GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onCenterTap,
        child: const ColoredBox(
          color: Colors.black,
        ),
      );
    }

    return ValueListenableBuilder<VideoPlayerValue>(
      valueListenable: c,
      builder: (BuildContext context, VideoPlayerValue value, Widget? child) {
        Widget playerContent;
        if (value.isInitialized) {
          playerContent = FittedBox(
            fit: BoxFit.cover,
            clipBehavior: Clip.hardEdge,
            child: SizedBox(
              width: value.size.width,
              height: value.size.height,
              child: VideoPlayer(c),
            ),
          );
        } else {
          playerContent = const ColoredBox(
            color: Colors.black,
          );
        }

        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onCenterTap,
          child: Stack(
            fit: StackFit.expand,
            children: <Widget>[
              playerContent,
              if (isPaused && value.isInitialized)
                Center(
                  child: AnimatedOpacity(
                    opacity: isPaused ? 1.0 : 0.0,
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
      },
    );
  }
}
