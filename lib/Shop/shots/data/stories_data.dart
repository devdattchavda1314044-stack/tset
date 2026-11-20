import '../models/story_model.dart';

class StoriesData {
  const StoriesData._();

  static const List<StoryModel> defaultStories = <StoryModel>[
    StoryModel(
      id: '4:43',
      username: 'maya.coast',
      avatarAsset: 'assets/shop/shots/stories/maya_coast.png',
      isViewed: false,
    ),
    StoryModel(
      id: '4:51',
      username: 'leo.brews',
      avatarAsset: 'assets/shop/shots/stories/leo_brews.png',
      isViewed: false,
    ),
    StoryModel(
      id: '4:59',
      username: 'yuki.frames',
      avatarAsset: 'assets/shop/shots/stories/yuki_frames.png',
      isViewed: false,
    ),
    StoryModel(
      id: '4:67',
      username: 'nia.waves',
      avatarAsset: 'assets/shop/shots/stories/nia_waves.png',
      isViewed: false,
    ),
    StoryModel(
      id: '4:75',
      username: 'noah.clay',
      avatarAsset: 'assets/shop/shots/stories/noah_clay.png',
      isViewed: true,
    ),
    StoryModel(
      id: '4:83',
      username: 'ella.roams',
      avatarAsset: 'assets/shop/shots/stories/ella_roams.png',
      isViewed: true,
    ),
  ];
}
