import 'package:flutter/material.dart';

class SearchPlaceholderText extends StatelessWidget {
  const SearchPlaceholderText({
    super.key,
    this.text = 'Search "healthy snacks"',
  });

  final String text;

  static const TextStyle defaultStyle = TextStyle(
    fontFamily: 'Inter',
    fontSize: 13.0,
    fontWeight: FontWeight.w400,
    color: Color(0xFF333333),
    letterSpacing: 0.0,
  );

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: defaultStyle,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}
