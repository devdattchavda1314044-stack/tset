import 'package:flutter/material.dart';

import '../profile_theme.dart';

/// Muted "blinkit" wordmark and build number at the bottom of the page.
class ProfileBranding extends StatelessWidget {
  const ProfileBranding({
    super.key,
    required this.scale,
    this.version = 'v18.41.0',
  });

  final double scale;
  final String version;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(
          'blinkit',
          style: TextStyle(
            fontFamily: ProfileTheme.fontFamily,
            fontSize: 30 * scale,
            fontWeight: FontWeight.w900,
            height: 1.0,
            letterSpacing: -1.62 * scale,
            color: ProfileTheme.branding,
          ),
        ),
        Text(
          version,
          style: TextStyle(
            fontFamily: ProfileTheme.fontFamily,
            fontSize: 10.5 * scale,
            fontWeight: FontWeight.w600,
            height: 1.1,
            letterSpacing: 0.1 * scale,
            color: const Color(0xFFC1C3C6),
          ),
        ),
      ],
    );
  }
}
