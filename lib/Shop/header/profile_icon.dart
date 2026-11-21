import 'package:flutter/material.dart';

import '../sdui/home_config_defaults.dart';
import '../sdui/media_ref.dart';

/// Original profile action icon matching Figma nodes 98:32 / 98:33 / 98:34.
///
/// Inspected Figma Properties:
/// - Node ID: 98:33 (Profile frame) / 98:34 (Person vector)
/// - Dimensions: 36 x 36 px circle (cornerRadius: 100)
/// - Background: Solid #273037 (Color(0xFF273037))
/// - Person vector: 22 x 26 px, Solid #FFFFFF
/// - Original asset: exported directly from Figma live design
class ProfileIcon extends StatelessWidget {
  const ProfileIcon({super.key, this.size = 36.0, this.onTap, this.media});

  final double size;
  final VoidCallback? onTap;

  /// Server-driven icon (Step 3). Null renders the bundled export, and a
  /// remote URL that fails to load falls back to it too — see [MediaRef].
  final MediaRef? media;

  static const Color backgroundColor = Color(0xFF273037);

  @override
  Widget build(BuildContext context) {
    final MediaRef source = media ?? HomeConfigDefaults.header.profileIcon;

    final Widget icon = SizedBox(
      width: size,
      height: size,
      child: source.build(width: size, height: size, fit: BoxFit.contain),
    );

    if (onTap != null) {
      return GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: icon,
      );
    }

    return icon;
  }
}
