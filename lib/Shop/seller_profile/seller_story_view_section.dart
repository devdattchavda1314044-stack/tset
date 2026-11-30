import 'package:flutter/material.dart';

import '../shots/data/stories_data.dart';
import '../shots/models/story_model.dart';
import '../shots/stories/stories_section.dart';
import '../shots/story_viewer/story_viewer_screen.dart';
import 'seller_profile_common.dart';

typedef StoryViewSection = SellerStoryViewSection;

/// Story View section for the Seller Profile screen.
///
/// Reuses the existing [StoriesSection] component matching the Shop Home
/// Story View dimensions, ring styling, scrolling behavior, and full-screen viewer.
class SellerStoryViewSection extends StatelessWidget {
  const SellerStoryViewSection({
    super.key,
    this.stories = StoriesData.defaultStories,
    this.onStoryTap,
  });

  final List<StoryModel> stories;
  final ValueChanged<StoryModel>? onStoryTap;

  void _openStoryViewer(BuildContext context, StoryModel story) {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => StoryViewerScreen(
          initialStoryUsername: story.username,
          initialSlideIndex: 0,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return StoriesSection(
      stories: stories,
      showFilter: false,
      textColor: sellerInk,
      onStoryTap: (StoryModel story) {
        if (onStoryTap != null) {
          onStoryTap!(story);
        } else {
          _openStoryViewer(context, story);
        }
      },
    );
  }
}
