import 'package:flutter/material.dart';

class OrderRecipientSection extends StatelessWidget {
  const OrderRecipientSection({super.key});

  static const double referenceWidth = 1080;
  static const Color _textColor = Color(0xFF363636);
  static const Color _changeColor = Color(0xFF328616);

  @override
  Widget build(BuildContext context) {
    final double scale = MediaQuery.sizeOf(context).width / referenceWidth;
    return Container(
      width: 1014 * scale,
      height: 100 * scale,
      margin: EdgeInsets.only(left: 33 * scale),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(38 * scale),
      ),
      child: Stack(
        children: <Widget>[
          Positioned(
            left: 33 * scale,
            top: 34 * scale,
            width: 527 * scale,
            height: 36 * scale,
            child: Text(
              'Order for Devdatt chavda, 7878331246',
              style: TextStyle(
                color: _textColor,
                fontFamily: 'Montserrat',
                fontSize: 27 * scale,
                fontWeight: FontWeight.w600,
                height: 35.84 / 27,
              ),
            ),
          ),
          Positioned(
            left: 881 * scale,
            top: 34 * scale,
            width: 105 * scale,
            height: 36 * scale,
            child: Text(
              'Change',
              style: TextStyle(
                color: _changeColor,
                fontFamily: 'Montserrat',
                fontSize: 26 * scale,
                fontWeight: FontWeight.w600,
                height: 35.84 / 26,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
