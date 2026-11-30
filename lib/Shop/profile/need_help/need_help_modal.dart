import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../widgets/app_bottom_sheet/app_bottom_sheet.dart';
import 'support_chat_section.dart';
import 'support_contact_section.dart';

/// Opens the Need Help sheet with support contact details and a local chat.
Future<void> showNeedHelpModal(BuildContext context) async {
  await showAppBottomSheet<void>(
    context: context,
    title: 'Need Help',
    bodyBuilder: (BuildContext context, double scale, double maxBodyHeight) {
      final double chatBudget = math.max(200.0, maxBodyHeight - 400.0 * scale);
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          SupportContactSection(scale: scale),
          SizedBox(height: 24.0 * scale),
          SupportChatSection(scale: scale, maxBodyHeight: chatBudget),
        ],
      );
    },
  );
}
