import '../models/story_slide_model.dart';

class StoryViewerData {
  const StoryViewerData._();

  static const Map<String, List<StorySlideModel>> storySlidesByCreator = {
    'maya.coast': [
      StorySlideModel(
        id: 'maya_slide_1',
        creatorId: '4:43',
        creatorUsername: 'maya.coast',
        creatorAvatar: 'assets/shop/shots/stories/maya_coast.png',
        slideIndex: 0,
        mediaAsset: 'assets/shop/shots/story_viewer/images/maya_coast_story.png',
        mediaType: StoryMediaType.image,
        duration: Duration(seconds: 5),
        caption: 'The kind of view that makes you\nforget to check your phone.',
        location: 'Glossary, Electonics',
        ctaLabel: 'View Business',
        footerCreatorUsername: 'ella.roams',
        footerCreatorAvatar: 'assets/shop/shots/story_viewer/images/ella_roams_creator.png',
      ),
      StorySlideModel(
        id: 'maya_slide_2',
        creatorId: '4:43',
        creatorUsername: 'maya.coast',
        creatorAvatar: 'assets/shop/shots/stories/maya_coast.png',
        slideIndex: 1,
        mediaAsset: 'assets/shop/shots/story_viewer/images/maya_coast_story.png',
        mediaType: StoryMediaType.image,
        duration: Duration(seconds: 5),
        caption: 'The kind of view that makes you\nforget to check your phone.',
        location: 'Glossary, Electonics',
        ctaLabel: 'View Business',
        footerCreatorUsername: 'ella.roams',
        footerCreatorAvatar: 'assets/shop/shots/story_viewer/images/ella_roams_creator.png',
      ),
      StorySlideModel(
        id: 'maya_slide_3',
        creatorId: '4:43',
        creatorUsername: 'maya.coast',
        creatorAvatar: 'assets/shop/shots/stories/maya_coast.png',
        slideIndex: 2,
        mediaAsset: 'assets/shop/shots/story_viewer/images/maya_coast_story.png',
        mediaType: StoryMediaType.image,
        duration: Duration(seconds: 5),
        caption: 'The kind of view that makes you\nforget to check your phone.',
        location: 'Glossary, Electonics',
        ctaLabel: 'View Business',
        footerCreatorUsername: 'ella.roams',
        footerCreatorAvatar: 'assets/shop/shots/story_viewer/images/ella_roams_creator.png',
      ),
      StorySlideModel(
        id: 'maya_slide_4',
        creatorId: '4:43',
        creatorUsername: 'maya.coast',
        creatorAvatar: 'assets/shop/shots/stories/maya_coast.png',
        slideIndex: 3,
        mediaAsset: 'assets/shop/shots/story_viewer/images/maya_coast_story.png',
        mediaType: StoryMediaType.image,
        duration: Duration(seconds: 5),
        caption: 'The kind of view that makes you\nforget to check your phone.',
        location: 'Glossary, Electonics',
        ctaLabel: 'View Business',
        footerCreatorUsername: 'ella.roams',
        footerCreatorAvatar: 'assets/shop/shots/story_viewer/images/ella_roams_creator.png',
      ),
    ],
    'leo.brews': [],
    'yuki.frames': [],
    'nia.waves': [],
    'noah.clay': [],
    'ella.roams': [],
  };

  static List<StorySlideModel> getSlidesForCreator(String username) {
    return storySlidesByCreator[username] ?? [];
  }

  static int getTotalSlideCount(String username) {
    return storySlidesByCreator[username]?.length ?? 0;
  }

  static bool hasStoryContent(String username) {
    final List<StorySlideModel>? slides = storySlidesByCreator[username];
    return slides != null && slides.isNotEmpty;
  }
}
