import '../models/story_model.dart';

class StoriesData {
  const StoriesData._();

  static const List<StoryModel> defaultStories = <StoryModel>[
    StoryModel(
      id: '4:43',
      username: 'maya.coast',
      avatarAsset: 'assets/shop/shots/stories/maya_coast.png',
      isViewed: false,
      categoryId: '2:28',
      sellerId: 'ella.roams',
      viewCount: 45000,
      likesCount: '6.2K',
    ),
    StoryModel(
      id: '4:51',
      username: 'leo.brews',
      avatarAsset: 'assets/shop/shots/stories/leo_brews.png',
      isViewed: false,
      categoryId: '2:51',
      sellerId: 'leo.brews',
      viewCount: 22000,
      likesCount: '3.4K',
    ),
    StoryModel(
      id: '4:59',
      username: 'yuki.frames',
      avatarAsset: 'assets/shop/shots/stories/yuki_frames.png',
      isViewed: false,
      categoryId: '2:42',
      sellerId: 'yuki.frames',
      viewCount: 88000,
      likesCount: '15.1K',
    ),
    StoryModel(
      id: '4:67',
      username: 'nia.waves',
      avatarAsset: 'assets/shop/shots/stories/nia_waves.png',
      isViewed: false,
      categoryId: '2:48',
      sellerId: 'nia.waves',
      viewCount: 35000,
      likesCount: '5.8K',
    ),
    StoryModel(
      id: '4:75',
      username: 'noah.clay',
      avatarAsset: 'assets/shop/shots/stories/noah_clay.png',
      isViewed: true,
      categoryId: '2:28',
      sellerId: 'noah.clay',
      viewCount: 15000,
      likesCount: '2.1K',
    ),
    StoryModel(
      id: '4:83',
      username: 'ella.roams',
      avatarAsset: 'assets/shop/shots/stories/ella_roams.png',
      isViewed: true,
      categoryId: '2:48',
      sellerId: 'ella.roams',
      viewCount: 92000,
      likesCount: '18.4K',
    ),
  ];
}
