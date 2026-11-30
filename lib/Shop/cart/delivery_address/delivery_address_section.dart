import 'package:flutter/material.dart';

import '../../profile/address_book/address_controller.dart';
import '../../profile/address_book/address_model.dart';

class DeliveryAddressSection extends StatelessWidget {
  const DeliveryAddressSection({
    super.key,
    this.title = 'Delivering to Home',
    this.address =
        'B/h nature park, 130 manas shanti park, Subhashnagar Bhavnagar...',
    this.onChange,
  });

  final String title;
  final String address;
  final VoidCallback? onChange;

  static const double referenceWidth = 1080;
  static const double sectionHeight = 120;

  @override
  Widget build(BuildContext context) {
    final double s = MediaQuery.sizeOf(context).width / referenceWidth;

    // Checkout reads the same primary address selected in the Address Book;
    // the hardcoded values remain as fallbacks before any address is saved.
    return ListenableBuilder(
      listenable: AddressController.instance,
      builder: (BuildContext context, Widget? _) {
        final primary = AddressController.instance.primary;
        final String resolvedTitle =
            primary == null ? title : 'Delivering to ${primary.type.label}';
        final String resolvedAddress = primary?.displayAddress ?? address;
        return Container(
      width: double.infinity,
      height: sectionHeight * s,
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FD),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: const Color(0x33000000),
            offset: Offset(0, -8 * s),
            blurRadius: 10 * s,
          ),
        ],
      ),
      child: Stack(
        children: <Widget>[
          Positioned(
            left: 36 * s,
            top: 22 * s,
            width: 58 * s,
            height: 72 * s,
            child: CustomPaint(painter: _HomePinPainter(s)),
          ),
          Positioned(
            left: 134 * s,
            top: 22 * s,
            child: Text(
              resolvedTitle,
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 30 * s,
                fontWeight: FontWeight.w700,
                height: 38.4 / 30,
                color: const Color(0xFF363636),
              ),
            ),
          ),
          Positioned(
            left: 134 * s,
            top: 68 * s,
            right: 140 * s,
            child: Text(
              resolvedAddress,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 24 * s,
                fontWeight: FontWeight.w400,
                height: 32 / 24,
                color: const Color(0xFF748095),
              ),
            ),
          ),
          Positioned(
            right: 37 * s,
            top: 46 * s,
            child: GestureDetector(
              onTap: onChange,
              behavior: HitTestBehavior.opaque,
              child: Text(
                'Change',
                style: TextStyle(
                  fontFamily: 'Montserrat',
                  fontSize: 26 * s,
                  fontWeight: FontWeight.w600,
                  height: 35.84 / 26,
                  color: const Color(0xFF328616),
                ),
              ),
            ),
          ),
        ],
      ),
        );
      },
    );
  }
}

class _HomePinPainter extends CustomPainter {
  const _HomePinPainter(this.scale);
  final double scale;

  @override
  void paint(Canvas canvas, Size size) {
    final double s = scale;

    final Paint fillPaint = Paint()
      ..color = const Color(0xFFF7D15D)
      ..style = PaintingStyle.fill;

    final Paint strokePaint = Paint()
      ..color = const Color(0xFF7C681E)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2 * s
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;

    final Path houseBody = Path()
      ..moveTo(9.66 * s, 69 * s)
      ..lineTo(9.66 * s, 21 * s)
      ..lineTo(29 * s, 6 * s)
      ..lineTo(45.91 * s, 21 * s)
      ..lineTo(45.91 * s, 69 * s)
      ..close();
    canvas.drawPath(houseBody, fillPaint);
    canvas.drawPath(houseBody, strokePaint);

    final Path chimney = Path()
      ..moveTo(31.41 * s, 12 * s)
      ..lineTo(31.41 * s, 0)
      ..lineTo(41.08 * s, 0)
      ..lineTo(41.08 * s, 15 * s);
    canvas.drawPath(chimney, fillPaint);
    canvas.drawPath(chimney, strokePaint);

    final Path door = Path()
      ..moveTo(21.75 * s, 69 * s)
      ..lineTo(21.75 * s, 48 * s)
      ..lineTo(33.83 * s, 48 * s)
      ..lineTo(33.83 * s, 69 * s);
    canvas.drawPath(door, strokePaint);

    final Path lines = Path()
      ..moveTo(4.83 * s, 69 * s)
      ..lineTo(53.16 * s, 69 * s)
      ..moveTo(9.66 * s, 21 * s)
      ..lineTo(45.91 * s, 21 * s)
      ..moveTo(14.5 * s, 33 * s)
      ..lineTo(26.58 * s, 24 * s)
      ..lineTo(41.08 * s, 33 * s);
    canvas.drawPath(lines, strokePaint);
  }

  @override
  bool shouldRepaint(covariant _HomePinPainter oldDelegate) =>
      oldDelegate.scale != scale;
}
