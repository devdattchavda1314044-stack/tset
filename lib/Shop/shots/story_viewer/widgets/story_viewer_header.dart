import 'package:flutter/material.dart';

class StoryViewerHeader extends StatelessWidget {
  const StoryViewerHeader({
    super.key,
    required this.username,
    required this.avatarAsset,
    required this.timestamp,
    required this.onClose,
  });

  final String username;
  final String avatarAsset;
  final String timestamp;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18.0, 66.0, 18.0, 0),
      child: Row(
        children: <Widget>[
          Container(
            width: 34.0,
            height: 34.0,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white,
                width: 1.0,
              ),
            ),
            child: ClipOval(
              child: Image.asset(
                avatarAsset,
                width: 34.0,
                height: 34.0,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 9.0),
          Text(
            username,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 14.0,
              fontWeight: FontWeight.w600,
              height: 20.0 / 14.0,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 9.0),
          Text(
            timestamp,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontSize: 12.0,
              fontWeight: FontWeight.w400,
              height: 16.0 / 12.0,
              color: Color(0xFFDEDEE3),
            ),
          ),
          const Spacer(),
          GestureDetector(
            onTap: onClose,
            behavior: HitTestBehavior.opaque,
            child: Container(
              width: 44.0,
              height: 44.0,
              alignment: Alignment.center,
              child: const Icon(
                Icons.close,
                color: Colors.white,
                size: 24.0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
