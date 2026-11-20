import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import '../models/reel_model.dart';
import 'reel_overlay.dart';
import 'reel_video_player.dart';

class ReelItem extends StatelessWidget {
  const ReelItem({
    super.key,
    required this.reel,
    required this.controller,
    required this.isActive,
    required this.isMuted,
    required this.isPaused,
    required this.onCenterTap,
    required this.onLikeTap,
    required this.onMuteTap,
    this.onCommentTap,
    this.onShareTap,
    this.onMoreTap,
    this.onCtaTap,
    this.onCreatorTap,
  });

  final ReelModel reel;
  final VideoPlayerController? controller;
  final bool isActive;
  final bool isMuted;
  final bool isPaused;
  final VoidCallback onCenterTap;
  final VoidCallback onLikeTap;
  final VoidCallback onMuteTap;
  final VoidCallback? onCommentTap;
  final VoidCallback? onShareTap;
  final VoidCallback? onMoreTap;
  final VoidCallback? onCtaTap;
  final VoidCallback? onCreatorTap;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Colors.black,
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          // Video background with center-tap play/pause
          ReelVideoPlayer(
            controller: controller,
            isPaused: isPaused,
            onCenterTap: onCenterTap,
          ),

          // Overlays: Gradients, Tabs, Audio Button, Creator Info, Action Buttons
          ReelOverlay(
            reel: reel,
            isMuted: isMuted,
            onLikeTap: onLikeTap,
            onMuteTap: onMuteTap,
            onCommentTap: onCommentTap,
            onShareTap: onShareTap,
            onMoreTap: onMoreTap,
            onCtaTap: onCtaTap,
            onCreatorTap: onCreatorTap,
          ),
        ],
      ),
    );
  }
}
