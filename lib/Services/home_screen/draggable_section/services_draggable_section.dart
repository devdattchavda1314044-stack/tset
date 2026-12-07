import 'package:flutter/material.dart';

import 'services_draggable_content.dart';
import 'services_draggable_controller.dart';

/// Permanent Justdial-style sheet for the Services home screen.
///
/// It is placed as a sibling of the page scroll view inside a [Stack] that
/// starts directly below the fixed header, so expanding it overlays the
/// video banner and category grid instead of pushing them away. At full
/// expansion the sheet top stops exactly at the header bottom.
class ServicesDraggableSection extends StatelessWidget {
  const ServicesDraggableSection({super.key, required this.controller});

  final ServicesDraggableController controller;

  static const double cornerRadius = 20;
  static const Color borderColor = Color(0xFFEEEEEE);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: DraggableScrollableSheet(
        controller: controller.sheetController,
        expand: false,
        initialChildSize: controller.initialSize,
        minChildSize: controller.minSize,
        maxChildSize: controller.maxSize,
        builder: (BuildContext context, ScrollController scrollController) {
          return DecoratedBox(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(cornerRadius),
              ),
              border: const Border(
                top: BorderSide(color: borderColor, width: 1),
                left: BorderSide(color: borderColor, width: 1),
                right: BorderSide(color: borderColor, width: 1),
              ),
              // No upward shadow: this sheet is a later Stack sibling, so a
              // negative-offset blur paints over the bottom of the category
              // section and darkens its pure-white background. The 1px border
              // above is enough separation without tinting the category.
            ),
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(cornerRadius),
              ),
              child: ServicesDraggableContent(
                scrollController: scrollController,
              ),
            ),
          );
        },
      ),
    );
  }
}
