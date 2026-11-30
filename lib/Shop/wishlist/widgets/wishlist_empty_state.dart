import 'package:flutter/material.dart';

class WishlistEmptyState extends StatelessWidget {
  const WishlistEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    final double scale = MediaQuery.sizeOf(context).width / 566.0;
    return SizedBox.expand(
      child: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24 * scale),
          child: Text(
            'Your wishlist is empty',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 19 * scale,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF282830),
            ),
          ),
        ),
      ),
    );
  }
}
