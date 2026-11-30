import 'package:flutter/material.dart';

import '../profile_theme.dart';
import '../widgets/profile_icons.dart';
import '../widgets/profile_info_dropdown.dart';

class AboutUsSection extends StatelessWidget {
  const AboutUsSection({super.key, required this.scale});

  final double scale;

  @override
  Widget build(BuildContext context) {
    return ProfileInfoDropdown(
      scale: scale,
      icon: ProfileGlyph(ProfileIcons.info, size: 22 * scale),
      label: 'About us',
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          _heading('About UDUR'),
          _body(
            'UDUR is a digital platform designed to connect customers with local shops, professional service providers, and emerging startups.',
          ),
          _body(
            'Our goal is to simplify everyday shopping, make local services easily accessible, and help businesses grow through technology.',
          ),
          _heading('Our Platform'),
          _bullet('Shops', 'Discover products from local businesses.'),
          _bullet('Services', 'Find professional service providers.'),
          _bullet('Startups', 'Discover innovative products and emerging businesses.'),
          _heading('Our Mission'),
          _body(
            'Connecting people, businesses, and opportunities through one digital platform.',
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

  Widget _bullet(String label, String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 6 * scale),
      child: Text.rich(
        TextSpan(
          children: <TextSpan>[
            TextSpan(
              text: '$label \u2014 ',
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
            TextSpan(
              text: text,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ],
        ),
        style: TextStyle(
          fontFamily: ProfileTheme.fontFamily,
          fontSize: 11.5 * scale,
          height: 1.45,
          color: ProfileTheme.textPrimary,
        ),
      ),
    );
  }
}
