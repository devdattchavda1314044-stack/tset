import 'package:flutter/material.dart';

/// Bottom action section of the Order History card.
///
/// Features two equal-width action buttons ("Reorder" and "Rate order")
/// separated by a thin vertical divider, with bold green text.
class OrderActionSection extends StatelessWidget {
  const OrderActionSection({
    super.key,
    this.onReorder,
    this.onRateOrder,
  });

  final VoidCallback? onReorder;
  final VoidCallback? onRateOrder;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(
        bottom: Radius.circular(16.0),
      ),
      child: Container(
        color: Colors.white,
        height: 48.0,
        child: Row(
          children: <Widget>[
            // Reorder button
            Expanded(
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: onReorder,
                  child: const Center(
                    child: Text(
                      'Reorder',
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF16A34A),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            // Thin vertical divider
            Container(
              width: 1.0,
              height: 48.0,
              color: const Color(0xFFF3F4F6),
            ),
            // Rate order button
            Expanded(
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: onRateOrder,
                  child: const Center(
                    child: Text(
                      'Rate order',
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF16A34A),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
