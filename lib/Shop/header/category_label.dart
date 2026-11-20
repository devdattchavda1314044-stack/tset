import 'package:flutter/material.dart';

/// Category label matching Figma text nodes under 98:42.
///
/// Selected ("All"): Inter Bold 10px #FFFFFF
/// Unselected: Inter Regular 10px #FFFFFF
class CategoryLabel extends StatelessWidget {
  const CategoryLabel({
    super.key,
    required this.text,
    this.isSelected = false,
    this.fontSize = referenceFontSize,
  });

  final String text;
  final bool isSelected;
  final double fontSize;

  static const double referenceFontSize = 10.0;
  static const Color textColor = Colors.white;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: 1,
      softWrap: false,
      overflow: TextOverflow.visible,
      textAlign: TextAlign.center,
      style: TextStyle(
        fontFamily: 'Inter',
        fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
        fontSize: fontSize,
        color: textColor,
        height: 1.2,
      ),
    );
  }
}
