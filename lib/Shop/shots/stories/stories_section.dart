import 'package:flutter/material.dart';

import '../data/stories_data.dart';
import '../models/story_model.dart';
import 'story_item.dart';

class StoriesSection extends StatelessWidget {
  const StoriesSection({
    super.key,
    this.stories = StoriesData.defaultStories,
    this.onStoryTap,
  });

  final List<StoryModel> stories;
  final ValueChanged<StoryModel>? onStoryTap;

  static const double sectionHeight = 100.0;
  static const double horizontalPadding = 18.0;
  static const double itemSpacing = 12.0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: sectionHeight,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(
          horizontal: horizontalPadding,
          vertical: 2.0,
        ),
        itemCount: stories.length,
        separatorBuilder: (BuildContext context, int index) =>
            const SizedBox(width: itemSpacing),
        itemBuilder: (BuildContext context, int index) {
          final StoryModel story = stories[index];
          return StoryItem(
            story: story,
            onTap: onStoryTap,
          );
        },
      ),
    );
  }
}
