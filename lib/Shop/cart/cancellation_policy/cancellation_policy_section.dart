import 'package:flutter/material.dart';

class CancellationPolicySection extends StatelessWidget {
  const CancellationPolicySection({super.key});

  static const double referenceWidth = 1080;
  static const double sectionWidth = 1014;
  static const double sectionHeight = 210;
  static const double sectionRadius = 48;
  static const double sectionLeft = 35;

  @override
  Widget build(BuildContext context) {
    final double s = MediaQuery.sizeOf(context).width / referenceWidth;

    return Container(
      width: sectionWidth * s,
      height: sectionHeight * s,
      margin: EdgeInsets.only(left: sectionLeft * s),
      padding: EdgeInsets.only(
        left: 33 * s,
        top: 36 * s,
        right: 33 * s,
        bottom: 26 * s,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(sectionRadius * s),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            'Cancellation Policy',
            style: TextStyle(
              fontFamily: 'Montserrat',
              fontSize: 28 * s,
              fontWeight: FontWeight.w700,
              height: 35.84 / 28,
              color: const Color(0xFF363636),
            ),
          ),
          SizedBox(height: 4 * s),
          Text(
            'Once order placed, any cancellation may result in a fee. In case of\n'
            'unexpected delays leading to order cancellation, a complete refund will\n'
            'be provided.',
            style: TextStyle(
              fontFamily: 'Montserrat',
              fontSize: 26 * s,
              fontWeight: FontWeight.w400,
              height: 36 / 26,
              color: const Color(0xFF6D778B),
            ),
          ),
        ],
      ),
    );
  }
}
