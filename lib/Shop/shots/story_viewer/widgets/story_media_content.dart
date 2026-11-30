import 'package:flutter/material.dart';
import '../../../../shared/widgets/skeleton_loading/skeleton_loading.dart';
import '../models/story_slide_model.dart';

class StoryMediaContent extends StatelessWidget {
  const StoryMediaContent({
    super.key,
    required this.slide,
  });

  final StorySlideModel slide;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: SkeletonImage(
        asset: slide.mediaAsset,
        fit: BoxFit.cover,
      ),
    );
  }
}
