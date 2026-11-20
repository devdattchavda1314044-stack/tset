import 'package:flutter/material.dart';

import 'cart_controller.dart';
import 'cart_scope.dart';
import 'data/cart_price_math.dart';
import 'data/cart_tokens.dart';
import 'sections/cart_bill_section.dart';
import 'sections/cart_cancellation_section.dart';
import 'sections/cart_coupons_section.dart';
import 'sections/cart_delivery_address_bar.dart';
import 'sections/cart_delivery_instructions_section.dart';
import 'sections/cart_donation_section.dart';
import 'sections/cart_gift_section.dart';
import 'sections/cart_gst_section.dart';
import 'sections/cart_header_section.dart';
import 'sections/cart_items_section.dart';
import 'sections/cart_partner_tip_section.dart';
import 'sections/cart_payment_footer.dart';
import 'sections/cart_recipient_section.dart';
import 'sections/cart_recommendations_section.dart';
import 'sections/cart_special_deal_section.dart';
import 'sections/cart_wishlist_section.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key, this.controller});

  final CartController? controller;

  void _handleBack(BuildContext context) {
    Navigator.of(context).maybePop();
  }

  @override
  Widget build(BuildContext context) {
    final CartController? cart = controller ?? CartScope.maybeOf(context);
    final double scale = CartTokens.scaleOf(context);
    final double topInset = MediaQuery.paddingOf(context).top;
    final double bottomInset = MediaQuery.paddingOf(context).bottom;

    return PopScope(
      canPop: true,
      child: Scaffold(
        backgroundColor: CartTokens.pageBg,
        body: cart == null
            ? const SizedBox.shrink()
            : ListenableBuilder(
                listenable: cart,
                builder: (BuildContext context, Widget? child) {
                  final CartBillSummary summary = summarizeCart(cart.items);
                  final double footerTotalHeight =
                      (120 + 169) * scale + bottomInset;

                  return Stack(
                    children: <Widget>[
                      Positioned.fill(
                        child: SingleChildScrollView(
                          padding: EdgeInsets.only(
                            top: topInset + 246 * scale,
                            bottom: footerTotalHeight + 32 * scale,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              SizedBox(height: 32 * scale),
                              CartRecipientSection(scale: scale),
                              SizedBox(height: 34 * scale),
                              CartSpecialDealSection(scale: scale),
                              SizedBox(height: 34 * scale),
                              CartItemsSection(scale: scale, cart: cart),
                              SizedBox(height: 30 * scale),
                              CartGiftSection(scale: scale),
                              SizedBox(height: 34 * scale),
                              CartRecommendationsSection(scale: scale),
                              SizedBox(height: 32 * scale),
                              CartWishlistSection(scale: scale),
                              SizedBox(height: 32 * scale),
                              CartCouponsSection(scale: scale),
                              SizedBox(height: 34 * scale),
                              CartBillSection(scale: scale, summary: summary),
                              SizedBox(height: 32 * scale),
                              CartGstSection(scale: scale),
                              SizedBox(height: 32 * scale),
                              CartDeliveryInstructionsSection(scale: scale),
                              SizedBox(height: 34 * scale),
                              CartDonationSection(scale: scale),
                              SizedBox(height: 34 * scale),
                              CartPartnerTipSection(scale: scale),
                              SizedBox(height: 32 * scale),
                              CartCancellationSection(scale: scale),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 0,
                        right: 0,
                        top: 0,
                        child: CartHeaderSection(
                          scale: scale,
                          topInset: topInset,
                          onBack: () => _handleBack(context),
                        ),
                      ),
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            CartDeliveryAddressBar(scale: scale),
                            CartPaymentFooter(
                              scale: scale,
                              bottomInset: bottomInset,
                              summary: summary,
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
      ),
    );
  }
}
