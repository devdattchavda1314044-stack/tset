class StorySlideModel {
  const StorySlideModel({
    required this.id,
    required this.creatorId,
    required this.creatorUsername,
    required this.creatorAvatar,
    required this.slideIndex,
    required this.mediaAsset,
    required this.mediaType,
    this.duration = const Duration(seconds: 5),
    this.caption,
    this.location,
    this.ctaLabel,
    this.footerCreatorUsername = 'ella.roams',
    this.footerCreatorAvatar = 'assets/shop/shots/story_viewer/images/ella_roams_creator.png',
    this.isViewed = false,
  });

  final String id;
  final String creatorId;
  final String creatorUsername;
  final String creatorAvatar;
  final int slideIndex;
  final String mediaAsset;
  final StoryMediaType mediaType;
  final Duration duration;
  final String? caption;
  final String? location;
  final String? ctaLabel;
  final String? footerCreatorUsername;
  final String? footerCreatorAvatar;
  final bool isViewed;

  StorySlideModel copyWith({
    String? id,
    String? creatorId,
    String? creatorUsername,
    String? creatorAvatar,
    int? slideIndex,
    String? mediaAsset,
    StoryMediaType? mediaType,
    Duration? duration,
    String? caption,
    String? location,
    String? ctaLabel,
    String? footerCreatorUsername,
    String? footerCreatorAvatar,
    bool? isViewed,
  }) {
    return StorySlideModel(
      id: id ?? this.id,
      creatorId: creatorId ?? this.creatorId,
      creatorUsername: creatorUsername ?? this.creatorUsername,
      creatorAvatar: creatorAvatar ?? this.creatorAvatar,
      slideIndex: slideIndex ?? this.slideIndex,
      mediaAsset: mediaAsset ?? this.mediaAsset,
      mediaType: mediaType ?? this.mediaType,
      duration: duration ?? this.duration,
      caption: caption ?? this.caption,
      location: location ?? this.location,
      ctaLabel: ctaLabel ?? this.ctaLabel,
      footerCreatorUsername:
          footerCreatorUsername ?? this.footerCreatorUsername,
      footerCreatorAvatar: footerCreatorAvatar ?? this.footerCreatorAvatar,
      isViewed: isViewed ?? this.isViewed,
    );
  }
}

enum StoryMediaType {
  image,
  video,
}
