import 'package:flutter/material.dart';

import '../models/order_model.dart';
import 'order_action_section.dart';
import 'order_product_section.dart';
import 'order_status_section.dart';

/// Reusable card component for an individual order in the Order History list.
///
/// Contains three modular sections:
/// 1. [OrderStatusSection] (delivery status, checkmark, amount/date/time, 3-dots)
/// 2. [OrderProductSection] (horizontal dividers, product thumbnails)
/// 3. [OrderActionSection] (Reorder and Rate order buttons)
class OrderHistoryCard extends StatelessWidget {
  const OrderHistoryCard({
    super.key,
    required this.order,
    this.onReorder,
    this.onRateOrder,
    this.onMenuTap,
  });

  final OrderModel order;
  final VoidCallback? onReorder;
  final VoidCallback? onRateOrder;
  final VoidCallback? onMenuTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 14.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(
          color: const Color(0xFFE5E7EB),
          width: 0.8,
        ),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: Color(0x04000000),
            offset: Offset(0, 1),
            blurRadius: 3,
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          OrderStatusSection(
            order: order,
            onMenuTap: onMenuTap,
          ),
          OrderProductSection(
            products: order.products,
          ),
          OrderActionSection(
            onReorder: onReorder,
            onRateOrder: onRateOrder,
          ),
        ],
      ),
    );
  }
}
