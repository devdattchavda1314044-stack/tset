import 'package:flutter/material.dart';

import '../models/story_model.dart';
import 'story_ring.dart';

class StoryItem extends StatelessWidget {
  const StoryItem({
    super.key,
    required this.story,
    this.onTap,
    this.textColor,
  });

  final StoryModel story;
  final ValueChanged<StoryModel>? onTap;
  final Color? textColor;

  static const double itemWidth = 60.0;
  static const double itemHeight = 86.0;
  static const double avatarSize = 52.0;
  static const double ringSize = 60.0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onTap?.call(story),
      child: SizedBox(
        width: itemWidth,
        height: itemHeight,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            StoryRing(
              isViewed: story.isViewed,
              size: ringSize,
              child: ClipOval(
                child: Image.asset(
                  story.avatarAsset,
                  width: avatarSize,
                  height: avatarSize,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 6.0),
            SizedBox(
              width: itemWidth,
              child: Text(
                story.username,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 11.0,
                  fontWeight: FontWeight.w500,
                  height: 16.0 / 11.0,
                  color: textColor ?? const Color(0xFFEEEEEF),
                  letterSpacing: 0,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
