import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ShotsHeaderActions extends StatelessWidget {
  const ShotsHeaderActions({
    super.key,
    this.onCameraTap,
  });

  final VoidCallback? onCameraTap;

  static const String _cameraIconSvg = 'assets/shop/shots/icons/camera_icon.svg';

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onCameraTap,
      child: SizedBox(
        width: 40.0,
        height: 40.0,
        child: Center(
          child: SvgPicture.asset(
            _cameraIconSvg,
            width: 24.0,
            height: 24.0,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
