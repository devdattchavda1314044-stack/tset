import 'package:flutter/material.dart';

import '../../widgets/app_bottom_sheet/app_bottom_sheet.dart';

/// Configurable UDUR support details.
///
/// No support contact details exist anywhere in the current application, so
/// these remain empty on purpose. Nothing is invented; set the two constants
/// when the real values are supplied.
abstract final class SupportContact {
  static const String email = '';
  static const String phone = '';

  static bool get hasEmail => email.trim().isNotEmpty;
  static bool get hasPhone => phone.trim().isNotEmpty;
}

/// Introductory copy and the two support contact rows.
class SupportContactSection extends StatelessWidget {
  const SupportContactSection({super.key, required this.scale});

  final double scale;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(
          'How can we help you?',
          style: TextStyle(
            fontFamily: AppBottomSheetStyle.fontFamily,
            fontSize: 32.0 * scale,
            fontWeight: FontWeight.w600,
            color: AppBottomSheetStyle.titleColor,
          ),
        ),
        SizedBox(height: 8.0 * scale),
        Text(
          'Have a question or need assistance? Contact our support team or '
          'describe your issue below.',
          style: TextStyle(
            fontFamily: AppBottomSheetStyle.fontFamily,
            fontSize: 28.0 * scale,
            fontWeight: FontWeight.w400,
            height: 1.4,
            color: const Color(0xFF767C8C),
          ),
        ),
        SizedBox(height: 18.0 * scale),
        _ContactRow(
          scale: scale,
          icon: Icons.email_outlined,
          label: 'Support email',
          value: SupportContact.hasEmail ? SupportContact.email : 'Not configured',
          configured: SupportContact.hasEmail,
        ),
        SizedBox(height: 10.0 * scale),
        _ContactRow(
          scale: scale,
          icon: Icons.phone_outlined,
          label: 'Support phone',
          value: SupportContact.hasPhone ? SupportContact.phone : 'Not configured',
          configured: SupportContact.hasPhone,
        ),
      ],
    );
  }
}

class _ContactRow extends StatelessWidget {
  const _ContactRow({
    required this.scale,
    required this.icon,
    required this.label,
    required this.value,
    required this.configured,
  });

  final double scale;
  final IconData icon;
  final String label;
  final String value;
  final bool configured;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 92.0 * scale,
      padding: EdgeInsets.symmetric(horizontal: 20.0 * scale),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.0 * scale),
        border: Border.all(
          color: const Color(0xFFE4E7EF),
          width: 1.6 * scale,
        ),
      ),
      child: Row(
        children: <Widget>[
          Icon(
            icon,
            size: 34.0 * scale,
            color: configured
                ? const Color(0xFF328616)
                : const Color(0xFF9CA1A6),
          ),
          SizedBox(width: 16.0 * scale),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  label,
                  style: TextStyle(
                    fontFamily: AppBottomSheetStyle.fontFamily,
                    fontSize: 23.0 * scale,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF9CA1A6),
                  ),
                ),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: AppBottomSheetStyle.fontFamily,
                    fontSize: 28.0 * scale,
                    fontWeight: FontWeight.w500,
                    color: configured
                        ? AppBottomSheetStyle.titleColor
                        : const Color(0xFF9CA1A6),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
