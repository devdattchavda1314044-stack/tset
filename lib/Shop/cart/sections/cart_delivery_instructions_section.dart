import 'package:flutter/material.dart';

import '../data/cart_tokens.dart';
import '../widgets/cart_section_card.dart';

class CartDeliveryInstructionsSection extends StatelessWidget {
  const CartDeliveryInstructionsSection({super.key, required this.scale});

  final double scale;

  @override
  Widget build(BuildContext context) {
    return CartSectionCard(
      scale: scale,
      height: 420,
      child: Stack(
        children: <Widget>[
          Positioned(
            left: 33 * scale,
            top: 36 * scale,
            child: Text(
              'Delivery instructions',
              style: CartTokens.textStyle(
                size: 36,
                weight: FontWeight.w800,
                color: CartTokens.text,
                heightPx: 51.2,
                scale: scale,
              ),
            ),
          ),
          Positioned(
            left: 33 * scale,
            top: 116 * scale,
            child: _InstructionCard(
              scale: scale,
              topChild: Row(
                children: <Widget>[
                  Icon(Icons.mic, color: CartTokens.green, size: 28 * scale),
                  SizedBox(width: 6 * scale),
                  Text(
                    'Record',
                    style: CartTokens.textStyle(
                      size: 28,
                      weight: FontWeight.w500,
                      color: CartTokens.green,
                      heightPx: 35.84,
                      scale: scale,
                    ),
                  ),
                ],
              ),
              bottomText: 'Press here and\nhold',
            ),
          ),
          Positioned(
            left: 361 * scale,
            top: 116 * scale,
            child: _InstructionCard(
              scale: scale,
              topChild: Row(
                children: <Widget>[
                  Icon(Icons.meeting_room_outlined, color: CartTokens.text, size: 28 * scale),
                  const Spacer(),
                  _Checkbox(scale: scale),
                ],
              ),
              bottomText: 'Leave at door',
            ),
          ),
          Positioned(
            left: 687 * scale,
            top: 116 * scale,
            child: _InstructionCard(
              scale: scale,
              topChild: Row(
                children: <Widget>[
                  Icon(Icons.security, color: CartTokens.text, size: 28 * scale),
                  const Spacer(),
                  _Checkbox(scale: scale),
                ],
              ),
              bottomText: 'Leave with\nguard',
            ),
          ),
        ],
      ),
    );
  }
}

class _InstructionCard extends StatelessWidget {
  const _InstructionCard({
    required this.scale,
    required this.topChild,
    required this.bottomText,
  });

  final double scale;
  final Widget topChild;
  final String bottomText;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 292 * scale,
      height: 270 * scale,
      padding: EdgeInsets.all(24 * scale),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FD),
        borderRadius: BorderRadius.circular(36 * scale),
        border: Border.all(color: const Color(0xFFF0F1F5), width: 2 * scale),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          topChild,
          const Spacer(),
          Text(
            bottomText,
            style: CartTokens.textStyle(
              size: 28,
              weight: FontWeight.w400,
              color: CartTokens.text,
              heightPx: 36,
              scale: scale,
            ),
          ),
        ],
      ),
    );
  }
}

class _Checkbox extends StatelessWidget {
  const _Checkbox({required this.scale});

  final double scale;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44 * scale,
      height: 44 * scale,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4 * scale),
        border: Border.all(color: CartTokens.green, width: 4 * scale),
      ),
    );
  }
}
