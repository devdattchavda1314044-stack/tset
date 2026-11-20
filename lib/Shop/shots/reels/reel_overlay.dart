import 'package:flutter/material.dart';

import '../models/reel_model.dart';
import 'reel_action_buttons.dart';
import 'reel_audio_button.dart';
import 'reel_creator_info.dart';

class ReelOverlay extends StatelessWidget {
  const ReelOverlay({
    super.key,
    required this.reel,
    required this.isMuted,
    required this.onLikeTap,
    required this.onMuteTap,
    this.onCommentTap,
    this.onShareTap,
    this.onMoreTap,
    this.onCtaTap,
    this.onCreatorTap,
  });

  final ReelModel reel;
  final bool isMuted;
  final VoidCallback onLikeTap;
  final VoidCallback onMuteTap;
  final VoidCallback? onCommentTap;
  final VoidCallback? onShareTap;
  final VoidCallback? onMoreTap;
  final VoidCallback? onCtaTap;
  final VoidCallback? onCreatorTap;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        // Top readability gradient (114px)
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          height: 114,
          child: IgnorePointer(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: <Color>[
                    Color(0x99000000),
                    Color(0x00000000),
                  ],
                ),
              ),
            ),
          ),
        ),

        // Bottom readability gradient (340px)
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          height: 340,
          child: IgnorePointer(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: <Color>[
                    Color(0xCC000000),
                    Color(0x66000000),
                    Color(0x00000000),
                  ],
                  stops: <double>[0.0, 0.55, 1.0],
                ),
              ),
            ),
          ),
        ),

        // Top right: Audio toggle button
        Positioned(
          top: 14,
          right: 18,
          child: ReelAudioButton(
            isMuted: isMuted,
            onTap: onMuteTap,
          ),
        ),

        // Bottom left: Creator Info & Caption
        Positioned(
          left: 18,
          right: 76,
          bottom: 24,
          child: ReelCreatorInfo(
            creatorName: reel.creatorName,
            creatorAvatar: reel.creatorAvatar,
            caption: reel.caption,
            location: reel.location,
            audioLabel: reel.audioLabel,
            ctaLabel: reel.ctaLabel,
            onCreatorTap: onCreatorTap,
            onCtaTap: onCtaTap,
          ),
        ),

        // Bottom right: Engagement Action Buttons
        Positioned(
          right: 14,
          bottom: 24,
          child: ReelActionButtons(
            likesCount: reel.likesCount,
            commentsCount: reel.commentsCount,
            sharesCount: reel.sharesCount,
            isLiked: reel.isLiked,
            onLikeTap: onLikeTap,
            onCommentTap: onCommentTap,
            onShareTap: onShareTap,
            onMoreTap: onMoreTap,
          ),
        ),
      ],
    );
  }
}
