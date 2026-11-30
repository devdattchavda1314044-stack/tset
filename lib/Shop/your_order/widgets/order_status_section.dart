import 'package:flutter/material.dart';

import '../models/order_model.dart';

/// Top section of the Order History card.
///
/// Displays the delivery status checkmark, status title, order metadata
/// (amount, date, time), and a three-dot action menu.
class OrderStatusSection extends StatelessWidget {
  const OrderStatusSection({
    super.key,
    required this.order,
    this.onMenuTap,
  });

  final OrderModel order;
  final VoidCallback? onMenuTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16.0, 16.0, 14.0, 16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          // Light green rounded square with green checkmark
          Container(
            width: 46.0,
            height: 46.0,
            decoration: BoxDecoration(
              color: const Color(0xFFE8F5E9),
              borderRadius: BorderRadius.circular(12.0),
            ),
            child: const Center(
              child: Icon(
                Icons.check_rounded,
                size: 24.0,
                color: Color(0xFF16A34A),
              ),
            ),
          ),
          const SizedBox(width: 14.0),
          // Delivery status & metadata
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  order.deliveryStatus,
                  style: const TextStyle(
                    fontSize: 16.0,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1F2937),
                    letterSpacing: -0.2,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4.0),
                Text(
                  order.formattedSubtitle,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF6B7280),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          // Vertical three-dot menu
          GestureDetector(
            onTap: onMenuTap,
            behavior: HitTestBehavior.opaque,
            child: const Padding(
              padding: EdgeInsets.all(4.0),
              child: Icon(
                Icons.more_vert,
                size: 20.0,
                color: Color(0xFF9CA3AF),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
