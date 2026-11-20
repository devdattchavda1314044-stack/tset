import 'package:flutter/material.dart';

import '../models/reel_model.dart';
import '../services/reels_playback_controller.dart';
import 'reel_item.dart';

class ReelsFeed extends StatefulWidget {
  const ReelsFeed({
    super.key,
    required this.playbackController,
    this.onCommentTap,
    this.onShareTap,
    this.onMoreTap,
    this.onCtaTap,
    this.onCreatorTap,
  });

  final ReelsPlaybackController playbackController;
  final ValueChanged<ReelModel>? onCommentTap;
  final ValueChanged<ReelModel>? onShareTap;
  final ValueChanged<ReelModel>? onMoreTap;
  final ValueChanged<ReelModel>? onCtaTap;
  final ValueChanged<ReelModel>? onCreatorTap;

  @override
  State<ReelsFeed> createState() => _ReelsFeedState();
}

class _ReelsFeedState extends State<ReelsFeed> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(
      initialPage: widget.playbackController.currentIndex,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.playbackController,
      builder: (BuildContext context, Widget? child) {
        final List<ReelModel> reels = widget.playbackController.reels;
        final int activeIndex = widget.playbackController.currentIndex;
        final bool isMuted = widget.playbackController.isMuted;
        final bool isPaused = widget.playbackController.manuallyPaused;

        return PageView.builder(
          controller: _pageController,
          scrollDirection: Axis.vertical,
          itemCount: reels.length,
          onPageChanged: (int index) {
            widget.playbackController.onPageChanged(index);
          },
          itemBuilder: (BuildContext context, int index) {
            final ReelModel reel = reels[index];
            final bool isActive = index == activeIndex;

            return ReelItem(
              key: ValueKey<String>(reel.id),
              reel: reel,
              controller: widget.playbackController.getController(index),
              isActive: isActive,
              isMuted: isMuted,
              isPaused: isActive ? isPaused : true,
              onCenterTap: () {
                if (isActive) {
                  widget.playbackController.togglePlayPause();
                }
              },
              onLikeTap: () {
                widget.playbackController.toggleLike(index);
              },
              onMuteTap: () {
                widget.playbackController.toggleMute();
              },
              onCommentTap: () => widget.onCommentTap?.call(reel),
              onShareTap: () => widget.onShareTap?.call(reel),
              onMoreTap: () => widget.onMoreTap?.call(reel),
              onCtaTap: () => widget.onCtaTap?.call(reel),
              onCreatorTap: () => widget.onCreatorTap?.call(reel),
            );
          },
        );
      },
    );
  }
}
