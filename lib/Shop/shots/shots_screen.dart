import 'package:flutter/material.dart';

import 'data/reels_data.dart';
import 'data/stories_data.dart';
import 'header/shots_header.dart';
import 'models/reel_model.dart';
import 'models/story_model.dart';
import 'reels/reels_feed.dart';
import 'services/reels_playback_controller.dart';
import 'story_viewer/story_viewer_screen.dart';

class ShotsScreen extends StatefulWidget {
  const ShotsScreen({
    super.key,
    this.isInShell = false,
    this.isActive = true,
    this.stories = StoriesData.defaultStories,
    this.reels = ReelsData.defaultReels,
    this.onStoryTap,
    this.onCameraTap,
    this.onCommentTap,
    this.onShareTap,
    this.onMoreTap,
    this.onCtaTap,
    this.onCreatorTap,
  });

  final bool isInShell;
  final bool isActive;
  final List<StoryModel> stories;
  final List<ReelModel> reels;
  final ValueChanged<StoryModel>? onStoryTap;
  final VoidCallback? onCameraTap;
  final ValueChanged<ReelModel>? onCommentTap;
  final ValueChanged<ReelModel>? onShareTap;
  final ValueChanged<ReelModel>? onMoreTap;
  final ValueChanged<ReelModel>? onCtaTap;
  final ValueChanged<ReelModel>? onCreatorTap;

  @override
  State<ShotsScreen> createState() => _ShotsScreenState();
}

class _ShotsScreenState extends State<ShotsScreen>
    with WidgetsBindingObserver {
  late List<StoryModel> _stories;
  late final ReelsPlaybackController _playbackController;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _stories = widget.stories;
    _playbackController = ReelsPlaybackController(reels: widget.reels);
    if (widget.isActive) {
      _playbackController.onScreenVisibilityChanged(true);
    }
  }

  @override
  void didUpdateWidget(covariant ShotsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isActive != widget.isActive) {
      _playbackController.onScreenVisibilityChanged(widget.isActive);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    final bool isInForeground = state == AppLifecycleState.resumed;
    _playbackController.onAppLifecycleChanged(isInForeground);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _playbackController.dispose();
    super.dispose();
  }

  void _handleStoryTap(StoryModel story) {
    _playbackController.onScreenVisibilityChanged(false);
    
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => StoryViewerScreen(
          initialStoryUsername: story.username,
          initialSlideIndex: 0,
        ),
      ),
    ).then((_) {
      if (mounted && widget.isActive) {
        _playbackController.onScreenVisibilityChanged(true);
      }
    });
    
    widget.onStoryTap?.call(story);
  }

  @override
  Widget build(BuildContext context) {
    final Widget content = ColoredBox(
      color: const Color(0xFF000000),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          ShotsHeader(
            stories: _stories,
            onStoryTap: _handleStoryTap,
            onCameraTap: widget.onCameraTap,
          ),
          Expanded(
            child: ReelsFeed(
              playbackController: _playbackController,
              onCommentTap: widget.onCommentTap,
              onShareTap: widget.onShareTap,
              onMoreTap: widget.onMoreTap,
              onCtaTap: widget.onCtaTap,
              onCreatorTap: widget.onCreatorTap,
            ),
          ),
        ],
      ),
    );

    if (widget.isInShell) {
      return content;
    }

    return Scaffold(
      backgroundColor: const Color(0xFF000000),
      body: content,
    );
  }
}
