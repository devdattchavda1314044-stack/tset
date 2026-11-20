class StoryModel {
  const StoryModel({
    required this.id,
    required this.username,
    required this.avatarAsset,
    this.isViewed = false,
  });

  final String id;
  final String username;
  final String avatarAsset;
  final bool isViewed;

  StoryModel copyWith({
    String? id,
    String? username,
    String? avatarAsset,
    bool? isViewed,
  }) {
    return StoryModel(
      id: id ?? this.id,
      username: username ?? this.username,
      avatarAsset: avatarAsset ?? this.avatarAsset,
      isViewed: isViewed ?? this.isViewed,
    );
  }
}
