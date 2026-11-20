import '../models/cart_line_item.dart';

double? parseRupeeAmount(String? raw) {
  if (raw == null) {
    return null;
  }
  final String cleaned =
      raw.replaceAll(RegExp(r'[^\d.]'), '').replaceAll(',', '');
  if (cleaned.isEmpty) {
    return null;
  }
  return double.tryParse(cleaned);
}

String formatRupee(num value) {
  final bool whole = value == value.roundToDouble();
  final String body = whole
      ? value.round().toString()
      : value.toStringAsFixed(2).replaceFirst(RegExp(r'\.?0+$'), '');
  final String withCommas = body.replaceAllMapped(
    RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
    (Match m) => '${m[1]},',
  );
  return '₹$withCommas';
}

class CartBillSummary {
  const CartBillSummary({
    required this.itemsTotal,
    required this.itemsMrp,
    required this.itemSavings,
  });

  final double itemsTotal;
  final double itemsMrp;
  final double itemSavings;
}

CartBillSummary summarizeCart(List<CartLineItem> items) {
  double total = 0;
  double mrpTotal = 0;
  for (final CartLineItem line in items) {
    final double? price = parseRupeeAmount(line.price);
    if (price != null) {
      total += price * line.quantity;
    }
    final double? mrp = parseRupeeAmount(line.mrp);
    if (mrp != null) {
      mrpTotal += mrp * line.quantity;
    } else if (price != null) {
      mrpTotal += price * line.quantity;
    }
  }
  final double savings = (mrpTotal - total).clamp(0, double.infinity);
  return CartBillSummary(
    itemsTotal: total,
    itemsMrp: mrpTotal,
    itemSavings: savings,
  );
}
