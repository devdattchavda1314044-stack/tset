class StoryModel {
  const StoryModel({
    required this.id,
    required this.username,
    required this.avatarAsset,
    this.isViewed = false,
    this.categoryId,
    this.sellerId,
    this.viewCount,
    this.likesCount,
  });

  final String id;
  final String username;
  final String avatarAsset;
  final bool isViewed;
  final String? categoryId;
  final String? sellerId;
  final int? viewCount;
  final String? likesCount;

  StoryModel copyWith({
    String? id,
    String? username,
    String? avatarAsset,
    bool? isViewed,
    String? categoryId,
    String? sellerId,
    int? viewCount,
    String? likesCount,
  }) {
    return StoryModel(
      id: id ?? this.id,
      username: username ?? this.username,
      avatarAsset: avatarAsset ?? this.avatarAsset,
      isViewed: isViewed ?? this.isViewed,
      categoryId: categoryId ?? this.categoryId,
      sellerId: sellerId ?? this.sellerId,
      viewCount: viewCount ?? this.viewCount,
      likesCount: likesCount ?? this.likesCount,
    );
  }
}
