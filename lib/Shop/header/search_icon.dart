import 'package:flutter/material.dart';

class SearchIcon extends StatelessWidget {
  const SearchIcon({super.key, this.size = 21.0, this.onTap});

  final double size;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final Widget icon = SizedBox(
      width: size,
      height: size,
      child: Image.asset(
        'assets/header/search_icon.png',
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
