import 'package:flutter/material.dart';

class DeliveryAndCartItemsSection extends StatelessWidget {
  const DeliveryAndCartItemsSection({super.key});

  static const double referenceWidth = 1080;
  static const Color _divider = Color(0xFFF4F4F7);

  static const List<_ReferenceCartItem> _referenceItems = <_ReferenceCartItem>[
    _ReferenceCartItem(
      id: 'figma-ajmal-ascend',
      image: 'assets/shop/cart/ajmal_ascend_perfume.png',
      name: 'Ajmal Ascend Unisex Perfume\n(Ascend)',
      unit: '100 ml',
      mrp: '₹1,500',
      price: '₹749',
    ),
    _ReferenceCartItem(
      id: 'figma-bla-bli-blu',
      image: 'assets/shop/cart/bla_bli_blu_gift_set.png',
      name: 'Bla Bli Blu Men Perfume Gift Set',
      unit: '3 x 30 ml',
      mrp: '₹900',
      price: '₹699',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final double scale = MediaQuery.sizeOf(context).width / referenceWidth;
    return Container(
      width: 1014 * scale,
      height: 708 * scale,
      margin: EdgeInsets.only(left: 33 * scale),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(40 * scale),
      ),
      child: Stack(
        children: <Widget>[
          _DeliveryHeader(scale: scale),
          Positioned(
            left: 0,
            top: 154 * scale,
            child: Container(
              width: 1014 * scale,
              height: 2 * scale,
              color: _divider,
            ),
          ),
          for (int index = 0; index < _referenceItems.length; index++)
            _CartItemRow(
              item: _referenceItems[index],
              scale: scale,
              top: index == 0 ? 190 : 466,
            ),
          Positioned(
            left: 0,
            top: 430 * scale,
            child: Container(
              width: 1014 * scale,
              height: 2 * scale,
              color: _divider,
            ),
          ),
        ],
      ),
    );
  }
}

class _DeliveryHeader extends StatelessWidget {
  const _DeliveryHeader({required this.scale});

  final double scale;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        Positioned(
          left: 33 * scale,
          top: 34 * scale,
          child: Container(
            width: 90 * scale,
            height: 88 * scale,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFFF7F8FC),
              borderRadius: BorderRadius.circular(24 * scale),
            ),
            child: CustomPaint(
              size: Size.square(56 * scale),
              painter: _ClockPainter(scale),
            ),
          ),
        ),
        Positioned(
          left: 157 * scale,
          top: 36 * scale,
          width: 427 * scale,
          height: 52 * scale,
          child: Text(
            'Delivery in 22 minutes',
            style: TextStyle(
              fontFamily: 'Montserrat',
              fontSize: 36 * scale,
              fontWeight: FontWeight.w800,
              height: 51.2 / 36,
              color: const Color(0xFF363636),
            ),
          ),
        ),
        Positioned(
          left: 157 * scale,
          top: 92 * scale,
          width: 263 * scale,
          height: 34 * scale,
          child: Text(
            'Shipment of 2 items',
            style: TextStyle(
              fontFamily: 'Montserrat',
              fontSize: 26 * scale,
              fontWeight: FontWeight.w400,
              height: 33.28 / 26,
              color: const Color(0xFF737D91),
            ),
          ),
        ),
      ],
    );
  }
}

class _CartItemRow extends StatelessWidget {
  const _CartItemRow({
    required this.item,
    required this.scale,
    required this.top,
  });

  final _ReferenceCartItem item;
  final double scale;
  final double top;

  @override
  Widget build(BuildContext context) {
    const int quantity = 1;
    return Stack(
      children: <Widget>[
        Positioned(
          left: 33 * scale,
          top: top * scale,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(36 * scale),
            child: Image.asset(
              item.image,
              width: 208 * scale,
              height: 208 * scale,
              fit: BoxFit.contain,
            ),
          ),
        ),
        Positioned(
          left: 275 * scale,
          top: (top + 34) * scale,
          width: 490 * scale,
          height: item.name.contains('\n') ? 80 * scale : 40 * scale,
          child: Text(
            item.name,
            style: TextStyle(
              fontFamily: 'Montserrat',
              fontSize: 28 * scale,
              fontWeight: FontWeight.w600,
              height: 40 / 28,
              color: const Color(0xFF363636),
            ),
          ),
        ),
        Positioned(
          left: 275 * scale,
          top: (top + (item.name.contains('\n') ? 116 : 64)) * scale,
          width: 180 * scale,
          height: 36 * scale,
          child: Text(
            item.unit,
            style: TextStyle(
              fontFamily: 'Montserrat',
              fontSize: 28 * scale,
              fontWeight: FontWeight.w400,
              height: 35.84 / 28,
              color: const Color(0xFF737D91),
            ),
          ),
        ),
        Positioned(
          left: 275 * scale,
          top: (top + (item.name.contains('\n') ? 150 : 96)) * scale,
          width: 212 * scale,
          height: 35 * scale,
          child: GestureDetector(
            onTap: () {},
            child: Text(
              'Move to wishlist',
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 26 * scale,
                fontWeight: FontWeight.w500,
                height: 34.56 / 26,
                color: const Color(0xFF737D91),
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ),
        Positioned(
          left: 814 * scale,
          top: (top + 34) * scale,
          child: _QuantityControl(
            scale: scale,
            quantity: quantity,
            onMinus: () {},
            onPlus: () {},
            plusEnabled: true,
          ),
        ),
        Positioned(
          left: item.id == 'figma-ajmal-ascend' ? 821 * scale : 835 * scale,
          top: (top + 136) * scale,
          width: 84 * scale,
          height: 34 * scale,
          child: Text(
            item.mrp,
            style: TextStyle(
              fontFamily: 'Montserrat',
              fontSize: 26 * scale,
              fontWeight: FontWeight.w400,
              height: 33.28 / 26,
              color: const Color(0xFF737D91),
              decoration: TextDecoration.lineThrough,
            ),
          ),
        ),
        Positioned(
          left: 915 * scale,
          top: (top + 136) * scale,
          width: 80 * scale,
          height: 36 * scale,
          child: Text(
            item.price,
            style: TextStyle(
              fontFamily: 'Montserrat',
              fontSize: 28 * scale,
              fontWeight: FontWeight.w700,
              height: 35.84 / 28,
              color: const Color(0xFF363636),
            ),
          ),
        ),
      ],
    );
  }
}

class _QuantityControl extends StatelessWidget {
  const _QuantityControl({
    required this.scale,
    required this.quantity,
    required this.onMinus,
    required this.onPlus,
    required this.plusEnabled,
  });

  final double scale;
  final int quantity;
  final VoidCallback onMinus;
  final VoidCallback onPlus;
  final bool plusEnabled;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 166 * scale,
      height: 88 * scale,
      decoration: BoxDecoration(
        color: const Color(0xFF328616),
        borderRadius: BorderRadius.circular(20 * scale),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: <Widget>[
          _QuantityAction(label: '−', scale: scale, onTap: onMinus),
          Text(
            '$quantity',
            style: TextStyle(
              fontFamily: 'Montserrat',
              fontSize: 34 * scale,
              fontWeight: FontWeight.w800,
              height: 43.52 / 34,
              color: Colors.white,
            ),
          ),
          _QuantityAction(
            label: '+',
            scale: scale,
            onTap: plusEnabled ? onPlus : null,
            color: plusEnabled ? Colors.white : const Color(0xFFA6CE9A),
          ),
        ],
      ),
    );
  }
}

class _QuantityAction extends StatelessWidget {
  const _QuantityAction({
    required this.label,
    required this.scale,
    required this.onTap,
    this.color = Colors.white,
  });

  final String label;
  final double scale;
  final VoidCallback? onTap;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 44 * scale,
        height: 88 * scale,
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontFamily: 'Montserrat',
              fontSize: 36 * scale,
              fontWeight: FontWeight.w400,
              height: 46.08 / 36,
              color: color,
            ),
          ),
        ),
      ),
    );
  }
}

class _ClockPainter extends CustomPainter {
  const _ClockPainter(this.scale);

  final double scale;

  @override
  void paint(Canvas canvas, Size size) {
    final Paint stroke = Paint()
      ..color = const Color(0xFFA77818)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.6 * scale;
    canvas.drawCircle(Offset(28 * scale, 28 * scale), 23.33 * scale, stroke);
    canvas.drawLine(
      Offset(28 * scale, 5 * scale),
      Offset(28 * scale, 42 * scale),
      stroke,
    );
    final Paint fill = Paint()..color = const Color(0xFFA77818);
    final Path wedge = Path()
      ..moveTo(28 * scale, 5 * scale)
      ..lineTo(28 * scale, 42 * scale)
      ..arcToPoint(
        Offset(28 * scale, 5 * scale),
        radius: Radius.circular(23.33 * scale),
        clockwise: false,
      )
      ..close();
    canvas.drawPath(wedge, fill);
  }

  @override
  bool shouldRepaint(covariant _ClockPainter oldDelegate) =>
      oldDelegate.scale != scale;
}

class _ReferenceCartItem {
  const _ReferenceCartItem({
    required this.id,
    required this.image,
    required this.name,
    required this.unit,
    required this.mrp,
    required this.price,
  });

  final String id;
  final String image;
  final String name;
  final String unit;
  final String mrp;
  final String price;
}
