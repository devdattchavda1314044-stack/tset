import 'package:flutter/material.dart';

import '../../shared/widgets/skeleton_loading/skeleton_loading.dart';
import '../skeletons/shop_skeletons.dart';
import '../cart_state/cart_controller.dart';
import '../cart_state/cart_scope.dart';
import 'bill_details/bill_details_section.dart';
import 'cancellation_policy/cancellation_policy_section.dart';
import 'coupons/coupon_full_screen.dart';
import 'coupons/coupons_section.dart';
import 'delivery_address/delivery_address_section.dart';
import 'delivery_and_cart_items/delivery_and_cart_items_section.dart';
import 'header/cart_header.dart';
import 'order_recipient/order_recipient_section.dart';
import 'payment_footer/payment_footer_section.dart';
import 'product_recommendations/product_recommendations_section.dart';
import 'your_wishlist/your_wishlist_section.dart';
import '../orders/order_conform_screen.dart';

Future<T?> openCartScreen<T extends Object?>(BuildContext context) {
  final CartController cartController = CartScope.of(context);

  return Navigator.of(context, rootNavigator: true).push<T>(
    MaterialPageRoute<T>(
      builder: (BuildContext _) =>
          CartScope(controller: cartController, child: const CartScreen()),
    ),
  );
}

class CartScreen extends StatelessWidget {
  const CartScreen({super.key, this.controller});

  final CartController? controller;

  static const double referenceWidth = 1080;
  static const Color pageBackground = Color(0xFFF5F6FB);

  void _handleBack(BuildContext context) {
    Navigator.of(context).maybePop();
  }

  @override
  Widget build(BuildContext context) {
    final CartController? scoped = CartScope.maybeOf(context);
    final CartController effective = controller ?? scoped ?? CartController();

    final Widget scaffold = Scaffold(
      backgroundColor: pageBackground,
      body: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final double scale = constraints.maxWidth / referenceWidth;
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                SizedBox(height: MediaQuery.paddingOf(context).top),
                RepaintBoundary(
                  child: CartHeader(onBack: () => _handleBack(context)),
                ),
                SizedBox(height: 32 * scale),
                const RepaintBoundary(child: OrderRecipientSection()),
                SizedBox(height: 34 * scale),
                const RepaintBoundary(
                  child: DeliveryAndCartItemsSection(),
                ),
                SizedBox(height: 34 * scale),
                const RepaintBoundary(
                  child: ProductRecommendationsSection(),
                ),
                SizedBox(height: 34 * scale),
                const RepaintBoundary(child: YourWishlistSection()),
                SizedBox(height: 34 * scale),
                RepaintBoundary(
                  child: CouponsSection(
                    onTap: () => CouponFullScreen.show(context),
                  ),
                ),
                SizedBox(height: 34 * scale),
                const RepaintBoundary(child: BillDetailsSection()),
                SizedBox(height: 20 * scale),
                const RepaintBoundary(child: CancellationPolicySection()),
                SizedBox(height: 40 * scale),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: ColoredBox(
        color: Colors.white,
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              const DeliveryAddressSection(),
              PaymentFooterSection(
                onPlaceOrder: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const OrderConformScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );

    final Widget gated = ScreenSkeletonGate(
      skeleton: CartSkeleton(
        scale: MediaQuery.sizeOf(context).width / CartScreen.referenceWidth,
      ),
      child: scaffold,
    );

    if (scoped == null) {
      return CartScope(controller: effective, child: gated);
    }
    return gated;
  }
}
