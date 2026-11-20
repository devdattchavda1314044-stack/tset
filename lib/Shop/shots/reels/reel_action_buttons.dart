import 'package:flutter/material.dart';

class ReelActionButtons extends StatelessWidget {
  const ReelActionButtons({
    super.key,
    required this.likesCount,
    required this.commentsCount,
    required this.sharesCount,
    required this.isLiked,
    required this.onLikeTap,
    this.onCommentTap,
    this.onShareTap,
    this.onMoreTap,
  });

  final String likesCount;
  final String commentsCount;
  final String sharesCount;
  final bool isLiked;
  final VoidCallback onLikeTap;
  final VoidCallback? onCommentTap;
  final VoidCallback? onShareTap;
  final VoidCallback? onMoreTap;

  Widget _buildActionButton({
    required Widget icon,
    required String label,
    required VoidCallback? onTap,
  }) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          SizedBox(
            width: 48,
            height: 28,
            child: Center(child: icon),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 11,
              fontWeight: FontWeight.w600,
              height: 16 / 11,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 48,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          // Like
          _buildActionButton(
            icon: Icon(
              isLiked ? Icons.favorite_rounded : Icons.favorite_border_rounded,
              color: isLiked ? const Color(0xFFFF2D55) : Colors.white,
              size: 26,
            ),
            label: likesCount,
            onTap: onLikeTap,
          ),
          const SizedBox(height: 14),
          // Comment
          _buildActionButton(
            icon: const Icon(
              Icons.mode_comment_outlined,
              color: Colors.white,
              size: 24,
            ),
            label: commentsCount,
            onTap: onCommentTap,
          ),
          const SizedBox(height: 14),
          // Share
          _buildActionButton(
            icon: const Icon(
              Icons.send_rounded,
              color: Colors.white,
              size: 24,
            ),
            label: sharesCount,
            onTap: onShareTap,
          ),
        ],
      ),
    );
  }
}
