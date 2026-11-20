import 'package:flutter/material.dart';

class ReelCreatorInfo extends StatelessWidget {
  const ReelCreatorInfo({
    super.key,
    required this.creatorName,
    required this.creatorAvatar,
    required this.caption,
    this.location,
    this.audioLabel,
    this.ctaLabel,
    this.onCreatorTap,
    this.onFollowTap,
    this.onCtaTap,
  });

  final String creatorName;
  final String creatorAvatar;
  final String caption;
  final String? location;
  final String? audioLabel;
  final String? ctaLabel;
  final VoidCallback? onCreatorTap;
  final VoidCallback? onFollowTap;
  final VoidCallback? onCtaTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        // Location / Tag
        if (location != null && location!.isNotEmpty) ...<Widget>[
          Text(
            location!,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.8,
              height: 16 / 11,
              color: Color(0xFFD4D4D8),
            ),
          ),
          const SizedBox(height: 8),
        ],

        // Creator & Follow / CTA row
        Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            // Avatar
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onCreatorTap,
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0x33FFFFFF),
                    width: 1,
                  ),
                  image: DecorationImage(
                    image: AssetImage(creatorAvatar),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            // Username
            Flexible(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: onCreatorTap,
                child: Text(
                  creatorName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    height: 20 / 14,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            if (ctaLabel != null && ctaLabel!.isNotEmpty) ...<Widget>[
              const SizedBox(width: 12),
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: onCtaTap ?? onFollowTap,
                child: Container(
                  height: 28,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: ctaLabel == 'View Business'
                        ? const Color(0x33FFFFFF)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: const Color(0x66FFFFFF),
                      width: 1,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    ctaLabel!,
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      height: 16 / 12,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 10),

        // Caption
        Text(
          caption,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontFamily: 'Inter',
            fontSize: 14,
            fontWeight: FontWeight.w400,
            height: 20 / 14,
            color: Color(0xFFF4F4F5),
          ),
        ),
        const SizedBox(height: 10),

        // Audio Note / Attribution
        if (audioLabel != null && audioLabel!.isNotEmpty)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              const Icon(
                Icons.music_note_rounded,
                size: 14,
                color: Color(0xFFD4D4D8),
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  audioLabel!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    height: 16 / 12,
                    color: Color(0xFFD4D4D8),
                  ),
                ),
              ),
            ],
          ),
      ],
    );
  }
}
