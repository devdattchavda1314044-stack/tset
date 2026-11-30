import 'package:flutter/material.dart';

/// "List your business" banner shown inside the Services draggable sheet.
class ServicesBusinessListingBanner extends StatelessWidget {
  const ServicesBusinessListingBanner({super.key});

  static const Color background = Color(0xFFEAF3FE);
  static const Color border = Color(0xFF3B82F6);
  static const Color freeLabel = Color(0xFFF04444);
  static const Color startButton = Color(0xFF1A73E8);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
          color: background,
          border: Border.all(color: border, width: 1),
          borderRadius: BorderRadius.circular(10),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          children: <Widget>[
            const Expanded(
              child: Row(
                children: <Widget>[
                  Flexible(
                    child: Text(
                      'List your business',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  _FreeLabel(),
                ],
              ),
            ),
            const SizedBox(width: 8),
            const _StartNowButton(),
          ],
        ),
      ),
    );
  }
}

class _FreeLabel extends StatelessWidget {
  const _FreeLabel();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: ServicesBusinessListingBanner.freeLabel,
        borderRadius: BorderRadius.circular(4),
      ),
      child: const Text(
        'Free',
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
    );
  }
}

class _StartNowButton extends StatelessWidget {
  const _StartNowButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: ServicesBusinessListingBanner.startButton,
        borderRadius: BorderRadius.circular(6),
      ),
      child: const Text(
        'Start Now',
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
    );
  }
}
