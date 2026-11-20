import 'package:flutter/material.dart';

class SearchDivider extends StatelessWidget {
  const SearchDivider({super.key, this.width = 1.0, this.height = 19.0});

  final double width;
  final double height;

  static const Color dividerColor = Color(0xFFF1F1F3);

  @override
  Widget build(BuildContext context) {
    return Container(width: width, height: height, color: dividerColor);
  }
}
