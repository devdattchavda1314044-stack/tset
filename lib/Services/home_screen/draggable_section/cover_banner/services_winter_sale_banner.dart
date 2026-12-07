import 'package:flutter/material.dart';

/// Winter Sale promotional banner shown immediately below the Services header.
///
/// The artwork is 3:1 while the video strip it replaces is 4:1. The banner
/// keeps the exact same [aspectRatio] (and therefore the exact same height),
/// spans the full available width and uses [BoxFit.cover] so it is never
/// stretched or distorted. [cropAlignment] trims only the empty blue margin at
/// the top and the decorative snow band at the bottom, keeping every marketing
/// line of the artwork visible.
class ServicesWinterSaleBanner extends StatelessWidget {
  const ServicesWinterSaleBanner({super.key});

  /// Keeps the compact 4:1 footprint of the video banner it replaces.
  static const double aspectRatio = 4.0;

  static const String asset =
      'assets/services/draggable_section/cover_banner/services_winter_sale_banner.png';

  /// Maps the 3:1 source into the 4:1 slot: the visible band is source rows
  /// 14..164 of 200, so the crop touches only the artwork's empty top margin
  /// and its white snow edge, keeping every line of copy complete.
  static const Alignment cropAlignment = Alignment(0, -0.44);

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: Semantics(
        image: true,
        label: 'Winter Sale banner: up to 50% off',
        child: AspectRatio(
          aspectRatio: aspectRatio,
          child: Image.asset(
            asset,
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
            alignment: cropAlignment,
            filterQuality: FilterQuality.high,
            gaplessPlayback: true,
          ),
        ),
      ),
    );
  }
}
