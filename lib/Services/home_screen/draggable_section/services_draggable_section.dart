import 'package:flutter/material.dart';

import 'services_draggable_content.dart';
import 'services_draggable_controller.dart';

/// Permanent Justdial-style sheet for the Services home screen.
///
/// It is placed as a sibling of the page scroll view inside a [Stack] that
/// starts directly below the fixed header, so expanding it overlays the
/// advertisement and category sections instead of pushing them away. At full
/// expansion the sheet top stops exactly at the header bottom.
class ServicesDraggableSection extends StatelessWidget {
  const ServicesDraggableSection({super.key, required this.controller});

  final ServicesDraggableController controller;

  static const double cornerRadius = 20;
  static const Color borderColor = Color(0xFFEEEEEE);
  static const Color shadowColor = Color(0x1A000000);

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
              boxShadow: const <BoxShadow>[
                BoxShadow(
                  color: shadowColor,
                  blurRadius: 12,
                  offset: Offset(0, -2),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(cornerRadius),
              ),
              child: ServicesDraggableContent(
                scrollController: scrollController,
                sheetController: controller.sheetController,
              ),
            ),
          );
        },
      ),
    );
  }
}
