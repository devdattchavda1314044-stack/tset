import 'package:flutter/material.dart';

import '../data/stories_data.dart';
import '../models/story_model.dart';
import 'story_filter_item.dart';
import 'story_item.dart';

class StoriesSection extends StatelessWidget {
  const StoriesSection({
    super.key,
    this.stories = StoriesData.defaultStories,
    this.onStoryTap,
    this.onFilterTap,
    this.isFilterActive = false,
    this.showFilter,
    this.textColor,
  });

  final List<StoryModel> stories;
  final ValueChanged<StoryModel>? onStoryTap;
  final VoidCallback? onFilterTap;
  final bool isFilterActive;
  final bool? showFilter;
  final Color? textColor;

  static const double sectionHeight = 100.0;
  static const double horizontalPadding = 18.0;
  static const double itemSpacing = 12.0;

  @override
  Widget build(BuildContext context) {
    final bool hasFilter = showFilter ?? (onFilterTap != null);
    return SizedBox(
      height: sectionHeight,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(
          horizontal: horizontalPadding,
          vertical: 2.0,
        ),
        itemCount: hasFilter ? stories.length + 1 : stories.length,
        separatorBuilder: (BuildContext context, int index) =>
            const SizedBox(width: itemSpacing),
        itemBuilder: (BuildContext context, int index) {
          if (hasFilter && index == 0) {
            return StoryFilterItem(
              onTap: onFilterTap,
              isActive: isFilterActive,
            );
          }
          final StoryModel story = stories[hasFilter ? index - 1 : index];
          return StoryItem(
            story: story,
            onTap: onStoryTap,
            textColor: textColor,
          );
        },
      ),
    );
  }
}
