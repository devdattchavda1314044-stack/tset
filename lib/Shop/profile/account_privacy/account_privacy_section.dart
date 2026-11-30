import 'package:flutter/material.dart';

import '../profile_theme.dart';
import '../widgets/profile_icons.dart';
import '../widgets/profile_info_dropdown.dart';

class AccountPrivacySection extends StatelessWidget {
  const AccountPrivacySection({super.key, required this.scale});

  final double scale;

  @override
  Widget build(BuildContext context) {
    return ProfileInfoDropdown(
      scale: scale,
      icon: ProfileGlyph(ProfileIcons.privacyLock, size: 22 * scale),
      label: 'Account privacy',
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          _heading('Your Account & Privacy'),
          _body(
            'Your privacy is important to us. UDUR aims to provide a safe and convenient digital experience.',
          ),
          _heading('Personal Information'),
          _body(
            'Your phone number, email address, and profile information may be used to support account-related functionality.',
          ),
          _heading('Account Security'),
          _body(
            'Keep your login credentials confidential and avoid sharing your password with others.',
          ),
          _heading('Location Information'),
          _body(
            'Location information may be used to help discover relevant nearby shops and services.',
          ),
          _heading('Your Privacy Choices'),
          _body(
            'You can manage applicable permissions through your mobile device settings.',
          ),
          _body(
            'This is temporary informational content, not a finalized legal privacy policy.',
          ),
        ],
      ),
    );
  }

  Widget _heading(String text) {
    return Padding(
      padding: EdgeInsets.only(top: 2 * scale, bottom: 5 * scale),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: ProfileTheme.fontFamily,
          fontSize: 12 * scale,
          fontWeight: FontWeight.w800,
          height: 1.2,
          color: ProfileTheme.textPrimary,
        ),
      ),
    );
  }

  Widget _body(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 7 * scale),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: ProfileTheme.fontFamily,
          fontSize: 11.5 * scale,
          fontWeight: FontWeight.w600,
          height: 1.45,
          color: ProfileTheme.textPrimary,
        ),
      ),
    );
  }
}
