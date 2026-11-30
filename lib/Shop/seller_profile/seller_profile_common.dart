import 'package:flutter/material.dart';

const Color sellerInk = Color(0xFF20252B);
const Color sellerMuted = Color(0xFF70747B);
const Color sellerRed = Color(0xFFDF393D);
const Color sellerGreen = Color(0xFF22805B);
const Color sellerSurface = Color(0xFFF8F9FA);
const Color sellerLine = Color(0xFFECEDEF);

Text sellerText(
  String text,
  double size, {
  FontWeight weight = FontWeight.w400,
  Color color = sellerInk,
  double height = 1.45,
  TextAlign? align,
  int? maxLines,
}) => Text(
  text,
  textAlign: align,
  maxLines: maxLines,
  overflow: maxLines == null ? null : TextOverflow.ellipsis,
  style: TextStyle(
    fontFamily: 'Inter',
    fontSize: size,
    fontWeight: weight,
    color: color,
    height: height,
  ),
);

class SellerSection extends StatelessWidget {
  const SellerSection({
    super.key,
    required this.title,
    required this.child,
    this.background = Colors.white,
    this.height,
  });
  final String title;
  final Widget child;
  final Color background;
  final double? height;
  @override
  Widget build(BuildContext context) => Container(
    color: background,
    width: double.infinity,
    constraints: height == null ? null : BoxConstraints(minHeight: height!),
    padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        sellerText(title, 20, weight: FontWeight.w600, height: 1.5),
        const SizedBox(height: 16),
        child,
      ],
    ),
  );
}

class SellerCard extends StatelessWidget {
  const SellerCard({
    super.key,
    required this.child,
    this.width,
    this.color = Colors.white,
    this.radius = 12,
    this.padding = const EdgeInsets.all(14),
    this.border = true,
  });
  final Widget child;
  final double? width;
  final Color color;
  final double radius;
  final EdgeInsets padding;
  final bool border;
  @override
  Widget build(BuildContext context) => Container(
    width: width ?? double.infinity,
    padding: padding,
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(radius),
      border: border ? Border.all(color: sellerLine) : null,
    ),
    child: child,
  );
}

class SellerIconButton extends StatelessWidget {
  const SellerIconButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.color = sellerInk,
  });
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color color;
  @override
  Widget build(BuildContext context) => Expanded(
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 22, color: color),
          const SizedBox(height: 6),
          sellerText(
            label,
            10,
            weight: FontWeight.w600,
            align: TextAlign.center,
          ),
        ],
      ),
    ),
  );
}

Widget sellerPill(
  String text, {
  Color bg = const Color(0xFFFFF5DF),
  Color fg = sellerInk,
}) => Container(
  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
  decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(6)),
  child: sellerText(text, 10, weight: FontWeight.w600, color: fg),
);

Widget sellerDivider() =>
    const Divider(height: 1, thickness: 1, color: sellerLine);
