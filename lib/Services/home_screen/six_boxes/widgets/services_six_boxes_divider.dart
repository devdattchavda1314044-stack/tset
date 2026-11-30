import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Services-specific copy of the decorative divider beneath the six boxes.
/// [top] is the already re-anchored Figma y of the divider bar.
class ServicesSixBoxesDivider extends StatelessWidget {
  const ServicesSixBoxesDivider({
    super.key,
    required this.scale,
    required this.top,
  });

  final double scale;
  final double top;

  static const String ornamentAsset =
      'assets/services/startup/six_boxes/services_startup_divider_ornament.svg';
  static const double barHeight = 44;
  static const double ornamentOffset = 14;
  static const double ornamentSize = 17;
  static const double ornamentStep = 29;

  @override
  Widget build(BuildContext context) {
    final List<Widget> ornaments = <Widget>[];
    for (double x = -5; x <= 1068; x += ornamentStep) {
      ornaments.add(
        Positioned(
          left: x * scale,
          top: (top + ornamentOffset) * scale,
          width: ornamentSize * scale,
          height: ornamentSize * scale,
          child: SvgPicture.asset(ornamentAsset, fit: BoxFit.contain),
        ),
      );
    }

    return Stack(
      children: <Widget>[
        Positioned(
          left: 0,
          top: top * scale,
          width: 1080 * scale,
          height: barHeight * scale,
          child: const ColoredBox(color: Color(0xFFFFE8AF)),
        ),
        ...ornaments,
      ],
    );
  }
}
