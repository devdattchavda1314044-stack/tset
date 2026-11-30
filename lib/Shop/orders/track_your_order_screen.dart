import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../shared/widgets/skeleton_loading/skeleton_loading.dart';
import '../skeletons/shop_skeletons.dart';
import 'track_your_order/track_your_order_content.dart';

class TrackYourOrderScreen extends StatelessWidget {
  const TrackYourOrderScreen({super.key});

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
        skeleton: OrderSkeleton(scale: scale, isTracking: true),
        child: Scaffold(
        backgroundColor: pageBackground,
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              SizedBox(height: topPadding),
              const TrackYourOrderContent(),
              SizedBox(height: bottomPadding + 12.0 * scale),
            ],
          ),
        ),
      ),
      ),
    );
  }
}
