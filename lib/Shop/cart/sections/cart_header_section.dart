import 'package:flutter/material.dart';

import '../data/cart_tokens.dart';

class CartHeaderSection extends StatelessWidget {
  const CartHeaderSection({
    super.key,
    required this.scale,
    required this.topInset,
    required this.onBack,
  });

  final double scale;
  final double topInset;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final double headerBody = 246 * scale;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: CartTokens.white,
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: const Color(0x1A000000),
            blurRadius: 10 * scale,
            offset: Offset(0, 6 * scale),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.only(top: topInset),
        child: SizedBox(
          height: headerBody,
          child: Stack(
            children: <Widget>[
              Positioned(
                left: 34 * scale,
                top: 110 * scale,
                child: _CircleButton(
                  scale: scale,
                  size: 112,
                  onTap: onBack,
                  child: Icon(
                    Icons.arrow_back_ios_new_rounded,
                    size: 28 * scale,
                    color: CartTokens.text,
                  ),
                ),
              ),
              Positioned(
                left: 180 * scale,
                top: 146 * scale,
                child: Text(
                  'Checkout',
                  style: CartTokens.textStyle(
                    size: 34,
                    weight: FontWeight.w600,
                    color: CartTokens.text,
                    heightPx: 48.64,
                    scale: scale,
                  ),
                ),
              ),
              Positioned(
                left: 718 * scale,
                top: 110 * scale,
                child: _CircleButton(
                  scale: scale,
                  size: 112,
                  onTap: () {},
                  child: Icon(
                    Icons.search,
                    size: 34 * scale,
                    color: CartTokens.text,
                  ),
                ),
              ),
              Positioned(
                left: 844 * scale,
                top: 110 * scale,
                child: _ShareButton(scale: scale),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CircleButton extends StatelessWidget {
  const _CircleButton({
    required this.scale,
    required this.size,
    required this.onTap,
    required this.child,
  });

  final double scale;
  final double size;
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: size * scale,
        height: size * scale,
        decoration: BoxDecoration(
          color: CartTokens.white,
          shape: BoxShape.circle,
          border: Border.all(
            color: CartTokens.border,
            width: 2 * scale,
          ),
        ),
        alignment: Alignment.center,
        child: child,
      ),
    );
  }
}

class _ShareButton extends StatelessWidget {
  const _ShareButton({required this.scale});

  final double scale;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 202 * scale,
      height: 112 * scale,
      decoration: BoxDecoration(
        color: CartTokens.white,
        borderRadius: BorderRadius.circular(56 * scale),
        border: Border.all(color: CartTokens.border, width: 2 * scale),
      ),
      padding: EdgeInsets.symmetric(horizontal: 16 * scale),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Icon(Icons.ios_share_rounded, size: 28 * scale, color: CartTokens.text),
            SizedBox(width: 8 * scale),
            Text(
              'Share',
              style: CartTokens.textStyle(
                size: 34,
                weight: FontWeight.w600,
                color: CartTokens.text,
                heightPx: 48.64,
                scale: scale,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
