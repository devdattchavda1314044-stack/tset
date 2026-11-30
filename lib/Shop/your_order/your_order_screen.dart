import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../shared/widgets/skeleton_loading/screen_skeleton_gate.dart';
import '../cart_state/cart_controller.dart';
import '../cart_state/cart_scope.dart';
import 'data/order_data.dart';
import 'models/order_model.dart';
import 'skeleton/your_order_skeleton.dart';
import 'widgets/order_header.dart';
import 'widgets/order_history_card.dart';
import 'widgets/order_search_bar.dart';

/// Your Orders / Order History screen matching the attached reference design.
///
/// Features a fixed header with circular back button, search bar that filters
/// order items locally, modular order cards, and centralized skeleton loading.
class YourOrderScreen extends StatefulWidget {
  const YourOrderScreen({super.key});

  @override
  State<YourOrderScreen> createState() => _YourOrderScreenState();
}

class _YourOrderScreenState extends State<YourOrderScreen> {
  final TextEditingController _searchController = TextEditingController();
  late List<OrderModel> _filteredOrders;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _filteredOrders = List<OrderModel>.from(initialOrders);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    final String clean = query.trim().toLowerCase();
    setState(() {
      _searchQuery = clean;
      if (clean.isEmpty) {
        _filteredOrders = List<OrderModel>.from(initialOrders);
      } else {
        _filteredOrders = initialOrders.where((OrderModel order) {
          final bool statusMatch =
              order.deliveryStatus.toLowerCase().contains(clean);
          final bool amountMatch = order.amount.toLowerCase().contains(clean);
          final bool dateMatch = order.date.toLowerCase().contains(clean);
          final bool timeMatch = order.time.toLowerCase().contains(clean);
          final bool productMatch = order.products.any((OrderProductItem p) =>
              p.name.toLowerCase().contains(clean));

          return statusMatch ||
              amountMatch ||
              dateMatch ||
              timeMatch ||
              productMatch;
        }).toList();
      }
    });
  }

  void _handleReorder(OrderModel order) {
    final CartController? cart = CartScope.read(context);
    for (final OrderProductItem item in order.products) {
      cart?.addProduct(
        item.id,
        name: item.name,
        price: item.price ?? order.amount,
        thumbnailAsset: item.thumbnailAsset,
      );
    }

    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Added ${order.products.length} item${order.products.length > 1 ? 's' : ''} to cart',
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFF1F2937),
        duration: const Duration(seconds: 2),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
      ),
    );
  }

  void _handleRateOrder(OrderModel order) {
    int selectedRating = 5;

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.0)),
      ),
      builder: (BuildContext sheetContext) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setModalState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                20.0,
                20.0,
                20.0,
                MediaQuery.paddingOf(context).bottom + 20.0,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Container(
                    width: 40.0,
                    height: 4.0,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE5E7EB),
                      borderRadius: BorderRadius.circular(2.0),
                    ),
                  ),
                  const SizedBox(height: 16.0),
                  const Text(
                    'Rate Your Order',
                    style: TextStyle(
                      fontSize: 18.0,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1F2937),
                    ),
                  ),
                  const SizedBox(height: 6.0),
                  Text(
                    '${order.deliveryStatus} • ${order.amount}',
                    style: const TextStyle(
                      fontSize: 13.5,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                  const SizedBox(height: 18.0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List<Widget>.generate(5, (int index) {
                      final bool isSelected = index < selectedRating;
                      return IconButton(
                        iconSize: 36.0,
                        onPressed: () {
                          setModalState(() {
                            selectedRating = index + 1;
                          });
                        },
                        icon: Icon(
                          isSelected ? Icons.star_rounded : Icons.star_border_rounded,
                          color: isSelected
                              ? const Color(0xFFF59E0B)
                              : const Color(0xFFD1D5DB),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 20.0),
                  SizedBox(
                    width: double.infinity,
                    height: 48.0,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.of(sheetContext).pop();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Thank you for your rating!',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            behavior: SnackBarBehavior.floating,
                            backgroundColor: Color(0xFF16A34A),
                            duration: Duration(seconds: 2),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF16A34A),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                      ),
                      child: const Text(
                        'Submit Rating',
                        style: TextStyle(
                          fontSize: 15.0,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _handleOrderMenu(OrderModel order) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.0)),
      ),
      builder: (BuildContext sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Container(
                  width: 40.0,
                  height: 4.0,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE5E7EB),
                    borderRadius: BorderRadius.circular(2.0),
                  ),
                ),
                const SizedBox(height: 12.0),
                ListTile(
                  leading: const Icon(Icons.receipt_long_outlined,
                      color: Color(0xFF1F2937)),
                  title: const Text('Download Invoice'),
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Downloading invoice...'),
                        duration: Duration(seconds: 1),
                      ),
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.help_outline_rounded,
                      color: Color(0xFF1F2937)),
                  title: const Text('Need help with this order?'),
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Connecting to help center...'),
                        duration: Duration(seconds: 1),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final double bottomInset = MediaQuery.paddingOf(context).bottom;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: ScreenSkeletonGate(
        skeleton: const YourOrderSkeleton(),
        child: Scaffold(
          backgroundColor: const Color(0xFFF4F5F8),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // Fixed Header
              OrderHeader(
                onBack: () => Navigator.of(context).maybePop(),
              ),
              // Search & Lazy List of Orders
              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.only(bottom: 24.0 + bottomInset),
                  physics: const ClampingScrollPhysics(),
                  itemCount: _filteredOrders.isEmpty
                      ? 2
                      : _filteredOrders.length + 1,
                  itemBuilder: (BuildContext context, int index) {
                    if (index == 0) {
                      return OrderSearchBar(
                        controller: _searchController,
                        onChanged: _onSearchChanged,
                      );
                    }

                    if (_filteredOrders.isEmpty) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24.0,
                          vertical: 60.0,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            const Icon(
                              Icons.search_off_rounded,
                              size: 48.0,
                              color: Color(0xFF9CA3AF),
                            ),
                            const SizedBox(height: 12.0),
                            const Text(
                              'No orders match your search',
                              style: TextStyle(
                                fontSize: 16.0,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF1F2937),
                              ),
                            ),
                            const SizedBox(height: 6.0),
                            Text(
                              'Try searching for "$_searchQuery" with different keywords',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 13.5,
                                color: Color(0xFF6B7280),
                              ),
                            ),
                          ],
                        ),
                      );
                    }

                    final OrderModel order = _filteredOrders[index - 1];
                    return OrderHistoryCard(
                      order: order,
                      onReorder: () => _handleReorder(order),
                      onRateOrder: () => _handleRateOrder(order),
                      onMenuTap: () => _handleOrderMenu(order),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
