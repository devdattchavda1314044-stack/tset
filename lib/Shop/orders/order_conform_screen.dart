import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../shared/widgets/skeleton_loading/skeleton_loading.dart';
import '../skeletons/shop_skeletons.dart';
import 'bottom_actions/bottom_actions_section.dart';
import 'order_summary/order_summary_section.dart';
import 'success_celebration/success_celebration_section.dart';
import 'top_bar/top_bar_section.dart';
import 'track_your_order_screen.dart';

class OrderConformScreen extends StatelessWidget {
  const OrderConformScreen({super.key});

  static const Color pageBackground = Color(0xFFFBFCFA);
  static const double referenceWidth = 390.0;

  @override
  Widget build(BuildContext context) {
    final double topPadding = MediaQuery.paddingOf(context).top;
    final double bottomPadding = MediaQuery.paddingOf(context).bottom;
    final double scale = MediaQuery.sizeOf(context).width / referenceWidth;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
      child: ScreenSkeletonGate(
        skeleton: OrderSkeleton(scale: scale),
        child: Scaffold(
        backgroundColor: pageBackground,
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              SizedBox(height: topPadding),
              const TopBarSection(),
              const SuccessCelebrationSection(),
              const OrderSummarySection(),
              BottomActionsSection(
                onTrackOrder: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const TrackYourOrderScreen(),
                    ),
                  );
                },
              ),
              SizedBox(height: bottomPadding + 12.0 * scale),
            ],
          ),
        ),
      ),
      ),
    );
  }
}
