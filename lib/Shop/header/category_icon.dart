import 'package:flutter/material.dart';

import '../sdui/media_ref.dart';

/// Category icon matching Figma icon frames (23 x 23 px).
///
/// Takes a [MediaRef] since Step 3 of 11-home-sdui-build.md, so an icon may
/// come from the server. The bundled asset inside the ref stays the
/// placeholder and the error fallback, so the row never shows a gap.
class CategoryIcon extends StatelessWidget {
  const CategoryIcon({
    super.key,
    required this.media,
    this.size = referenceSize,
  });

  final MediaRef media;
  final double size;

  static const double referenceSize = 23.0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: media.build(width: size, height: size, fit: BoxFit.contain),
    );
  }
}
