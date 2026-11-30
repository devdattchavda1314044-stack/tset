import 'package:flutter/material.dart';

/// Small grey drag handle centred at the top of the Services sheet.
class ServicesDraggableHandle extends StatelessWidget {
  const ServicesDraggableHandle({super.key});

  static const double handleWidth = 44;
  static const double handleHeight = 4;
  static const double handleRadius = 2;
  static const Color handleColor = Color(0xFFBDBDBD);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 14),
      child: Center(
        child: Container(
          width: handleWidth,
          height: handleHeight,
          decoration: BoxDecoration(
            color: handleColor,
            borderRadius: BorderRadius.circular(handleRadius),
          ),
        ),
      ),
    );
  }
}
