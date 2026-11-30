import 'package:flutter/material.dart';

import '../../widgets/app_bottom_sheet/app_bottom_sheet.dart';
import 'support_message_model.dart';

/// Rounded chat bubble with a small timestamp. Support messages sit on the
/// left, messages typed by the user on the right.
class SupportMessageBubble extends StatelessWidget {
  const SupportMessageBubble({
    super.key,
    required this.message,
    required this.scale,
  });

  final SupportMessage message;
  final double scale;

  @override
  Widget build(BuildContext context) {
    final bool isUser = message.isFromUser;
    final BorderRadius radius = BorderRadius.only(
      topLeft: Radius.circular(25.2 * scale),
      topRight: Radius.circular(25.2 * scale),
      bottomLeft: Radius.circular((isUser ? 25.2 : 6.0) * scale),
      bottomRight: Radius.circular((isUser ? 6.0 : 25.2) * scale),
    );

    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 760.0 * scale),
        child: Column(
          crossAxisAlignment:
              isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: 26.0 * scale,
                vertical: 18.0 * scale,
              ),
              decoration: BoxDecoration(
                color: isUser ? const Color(0xFFE2F2EF) : Colors.white,
                borderRadius: radius,
                border: isUser
                    ? null
                    : Border.all(
                        color: const Color(0xFFE4E7EF),
                        width: 1.6 * scale,
                      ),
              ),
              child: Text(
                message.text,
                style: TextStyle(
                  fontFamily: AppBottomSheetStyle.fontFamily,
                  fontSize: 30.0 * scale,
                  fontWeight: FontWeight.w400,
                  height: 1.35,
                  color: AppBottomSheetStyle.titleColor,
                ),
              ),
            ),
            SizedBox(height: 5.0 * scale),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 6.0 * scale),
              child: Text(
                message.timeLabel,
                style: TextStyle(
                  fontFamily: AppBottomSheetStyle.fontFamily,
                  fontSize: 23.0 * scale,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xFF9CA1A6),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
