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
    this.onClearFilters,
  });

  final ReelsPlaybackController playbackController;
  final ValueChanged<ReelModel>? onCommentTap;
  final ValueChanged<ReelModel>? onShareTap;
  final ValueChanged<ReelModel>? onMoreTap;
  final ValueChanged<ReelModel>? onCtaTap;
  final ValueChanged<ReelModel>? onCreatorTap;
  final VoidCallback? onClearFilters;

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
    widget.playbackController.addListener(_onControllerUpdate);
  }

  void _onControllerUpdate() {
    if (_pageController.hasClients) {
      final int activeIndex = widget.playbackController.currentIndex;
      final int count = widget.playbackController.reels.length;
      if (count > 0 && _pageController.page?.round() != activeIndex) {
        _pageController.jumpToPage(activeIndex);
      }
    }
  }

  @override
  void dispose() {
    widget.playbackController.removeListener(_onControllerUpdate);
    _pageController.dispose();
    super.dispose();
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          const Icon(
            Icons.search_off_rounded,
            size: 52.0,
            color: Color(0xFF51515A),
          ),
          const SizedBox(height: 16.0),
          const Text(
            'No shots found',
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 18.0,
              fontWeight: FontWeight.w600,
              color: Color(0xFFFFFFFF),
            ),
          ),
          const SizedBox(height: 8.0),
          const Text(
            'Try adjusting your filters to find shots',
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 13.0,
              color: Color(0xFFA1A1AA),
            ),
          ),
          if (widget.onClearFilters != null) ...<Widget>[
            const SizedBox(height: 20.0),
            ElevatedButton(
              onPressed: widget.onClearFilters,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFF3870),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24.0,
                  vertical: 12.0,
                ),
              ),
              child: const Text(
                'Clear filters',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 14.0,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Only a filter/list change rebuilds the PageView itself. Playback
    // changes are consumed by each visible item's narrow listeners below.
    return ValueListenableBuilder<int>(
      valueListenable: widget.playbackController.uiReelsRevision,
      builder: (BuildContext context, int revision, Widget? child) {
        final List<ReelModel> reels = widget.playbackController.reels;
        if (reels.isEmpty) {
          return _buildEmptyState();
        }

        return PageView.builder(
          controller: _pageController,
          scrollDirection: Axis.vertical,
          itemCount: reels.length,
          onPageChanged: (int index) {
            widget.playbackController.onPageChanged(index);
          },
          itemBuilder: (BuildContext context, int index) {
            return _ReelStateScope(
              playbackController: widget.playbackController,
              index: index,
              reel: reels[index],
              onCommentTap: widget.onCommentTap,
              onShareTap: widget.onShareTap,
              onMoreTap: widget.onMoreTap,
              onCtaTap: widget.onCtaTap,
              onCreatorTap: widget.onCreatorTap,
            );
          },
        );
      },
    );
  }
}

/// Listens to only the playback properties a single reel needs, so a
/// play/pause or audio-focus change no longer rebuilds the entire feed.
class _ReelStateScope extends StatelessWidget {
  const _ReelStateScope({
    required this.playbackController,
    required this.index,
    required this.reel,
    this.onCommentTap,
    this.onShareTap,
    this.onMoreTap,
    this.onCtaTap,
    this.onCreatorTap,
  });

  final ReelsPlaybackController playbackController;
  final int index;
  final ReelModel reel;
  final ValueChanged<ReelModel>? onCommentTap;
  final ValueChanged<ReelModel>? onShareTap;
  final ValueChanged<ReelModel>? onMoreTap;
  final ValueChanged<ReelModel>? onCtaTap;
  final ValueChanged<ReelModel>? onCreatorTap;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: playbackController.uiIndex,
      builder: (BuildContext context, int activeIndex, Widget? child) {
        return ValueListenableBuilder<bool>(
          valueListenable: playbackController.uiMuted,
          builder: (BuildContext context, bool isMuted, Widget? child) {
            return ValueListenableBuilder<bool>(
              valueListenable: playbackController.uiPaused,
              builder: (BuildContext context, bool isPaused, Widget? child) {
                final bool isActive = index == activeIndex;
                final bool activePaused = isPaused;
                return ReelItem(
                  key: ValueKey<String>(reel.id),
                  reel: reel,
                  controller: playbackController.getController(index),
                  isActive: isActive,
                  isMuted: isMuted,
                  isPaused: isActive ? activePaused : true,
                  onCenterTap: () {
                    if (isActive) playbackController.togglePlayPause();
                  },
                  onLikeTap: () => playbackController.toggleLike(index),
                  onMuteTap: () => playbackController.toggleMute(),
                  onCommentTap: () => onCommentTap?.call(reel),
                  onShareTap: () => onShareTap?.call(reel),
                  onMoreTap: () => onMoreTap?.call(reel),
                  onCtaTap: () => onCtaTap?.call(reel),
                  onCreatorTap: () => onCreatorTap?.call(reel),
                );
              },
            );
          },
        );
      },
    );
  }
}
