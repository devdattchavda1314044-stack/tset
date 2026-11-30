import 'package:flutter/material.dart';

import '../data/stories_data.dart';
import '../models/story_model.dart';
import '../stories/stories_section.dart';
import 'shots_header_actions.dart';

class ShotsHeader extends StatelessWidget {
  const ShotsHeader({
    super.key,
    this.stories = StoriesData.defaultStories,
    this.onStoryTap,
    this.onCameraTap,
    this.onFilterTap,
    this.isFilterActive = false,
  });

  final List<StoryModel> stories;
  final ValueChanged<StoryModel>? onStoryTap;
  final VoidCallback? onCameraTap;
  final VoidCallback? onFilterTap;
  final bool isFilterActive;

  static const Color backgroundColor = Color(0xFF000000);
  static const Color dividerColor = Color(0xFF242428);
  static const Color titleColor = Color(0xFFFFFFFF);

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: backgroundColor,
      child: SafeArea(
        bottom: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.only(
                left: 20.0,
                right: 16.0,
                top: 8.0,
                bottom: 15.0,
              ),
              child: SizedBox(
                height: 40.0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    const Text(
                      'Discover',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 24.0,
                        fontWeight: FontWeight.w600,
                        height: 30.0 / 24.0,
                        color: titleColor,
                        letterSpacing: -0.3,
                      ),
                    ),
                    ShotsHeaderActions(
                      onCameraTap: onCameraTap,
                    ),
                  ],
                ),
              ),
            ),
            StoriesSection(
              stories: stories,
              onStoryTap: onStoryTap,
              onFilterTap: onFilterTap,
              isFilterActive: isFilterActive,
            ),
            const SizedBox(height: 9.0),
            const Divider(
              height: 1.0,
              thickness: 1.0,
              color: dividerColor,
            ),
          ],
        ),
      ),
    );
  }
}
