enum VideoSourceType {
  asset,
  network,
  file,
}

class ReelModel {
  const ReelModel({
    required this.id,
    required this.videoSource,
    required this.sourceType,
    required this.creatorName,
    required this.creatorAvatar,
    required this.caption,
    this.location,
    this.audioLabel,
    this.likesCount = '0',
    this.commentsCount = '0',
    this.sharesCount = '0',
    this.ctaLabel,
    this.isLiked = false,
    this.isMuted = false,
    this.thumbnailUrl,
    this.showTabs = true,
    this.categoryId,
    this.sellerId,
    this.viewCount,
  });

  final String id;
  final String videoSource;
  final VideoSourceType sourceType;
  final String creatorName;
  final String creatorAvatar;
  final String caption;
  final String? location;
  final String? audioLabel;
  final String likesCount;
  final String commentsCount;
  final String sharesCount;
  final String? ctaLabel;
  final bool isLiked;
  final bool isMuted;
  final String? thumbnailUrl;
  final bool showTabs;
  final String? categoryId;
  final String? sellerId;
  final int? viewCount;

  ReelModel copyWith({
    String? id,
    String? videoSource,
    VideoSourceType? sourceType,
    String? creatorName,
    String? creatorAvatar,
    String? caption,
    String? location,
    String? audioLabel,
    String? likesCount,
    String? commentsCount,
    String? sharesCount,
    String? ctaLabel,
    bool? isLiked,
    bool? isMuted,
    String? thumbnailUrl,
    bool? showTabs,
    String? categoryId,
    String? sellerId,
    int? viewCount,
  }) {
    return ReelModel(
      id: id ?? this.id,
      videoSource: videoSource ?? this.videoSource,
      sourceType: sourceType ?? this.sourceType,
      creatorName: creatorName ?? this.creatorName,
      creatorAvatar: creatorAvatar ?? this.creatorAvatar,
      caption: caption ?? this.caption,
      location: location ?? this.location,
      audioLabel: audioLabel ?? this.audioLabel,
      likesCount: likesCount ?? this.likesCount,
      commentsCount: commentsCount ?? this.commentsCount,
      sharesCount: sharesCount ?? this.sharesCount,
      ctaLabel: ctaLabel ?? this.ctaLabel,
      isLiked: isLiked ?? this.isLiked,
      isMuted: isMuted ?? this.isMuted,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      showTabs: showTabs ?? this.showTabs,
      categoryId: categoryId ?? this.categoryId,
      sellerId: sellerId ?? this.sellerId,
      viewCount: viewCount ?? this.viewCount,
    );
  }
}
