import 'package:flutter/material.dart';

/// Services header profile action icon matching the Shop Category header.
///
/// Mirrors Figma nodes 98:32 / 98:33 / 98:34: a 36 x 36 px circle with the
/// same exported white person vector. The shared icon asset is screen
/// agnostic; the widget itself is Services-specific.
class ServicesProfileIcon extends StatelessWidget {
  const ServicesProfileIcon({super.key, this.size = 36.0, this.onTap});

  final double size;
  final VoidCallback? onTap;

  static const Color backgroundColor = Color(0xFF273037);

  @override
  Widget build(BuildContext context) {
    final Widget icon = SizedBox(
      width: size,
      height: size,
      child: Image.asset(
        'assets/header/profile_icon.png',
        width: size,
        height: size,
        fit: BoxFit.contain,
      ),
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
