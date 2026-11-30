import 'package:flutter/material.dart';

import '../../../shared/widgets/skeleton_loading/skeleton_box.dart';
import '../../../shared/widgets/skeleton_loading/skeleton_circle.dart';

/// Screen-specific skeleton placeholder matching the exact Order History layout.
///
/// Eliminates layout shifts when replaced with real content after the 800ms
/// initial loading gate.
class YourOrderSkeleton extends StatelessWidget {
  const YourOrderSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final double statusBarHeight = MediaQuery.paddingOf(context).top;

    return ColoredBox(
      color: const Color(0xFFF4F5F8),
      child: Column(
        children: <Widget>[
          // Pinned header skeleton
          Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(
                bottom: BorderSide(
                  color: Color(0xFFE5E7EB),
                  width: 0.8,
                ),
              ),
            ),
            padding: EdgeInsets.only(top: statusBarHeight),
            child: const SizedBox(
              height: 56.0,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    SkeletonCircle(size: 40.0),
                    SizedBox(width: 16.0),
                    SkeletonBox(
                      width: 130.0,
                      height: 20.0,
                      borderRadius: BorderRadius.all(Radius.circular(4.0)),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // Scrollable body skeleton
          Expanded(
            child: ListView(
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              children: <Widget>[
                // Search bar skeleton
                Padding(
                  padding: const EdgeInsets.fromLTRB(16.0, 14.0, 16.0, 14.0),
                  child: Container(
                    height: 48.0,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12.0),
                      border: Border.all(
                        color: const Color(0xFFE5E7EB),
                        width: 1.0,
                      ),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 14.0),
                    child: const Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: <Widget>[
                        SkeletonCircle(size: 20.0),
                        SizedBox(width: 10.0),
                        SkeletonBox(
                          width: 170.0,
                          height: 14.0,
                          borderRadius: BorderRadius.all(Radius.circular(4.0)),
                        ),
                      ],
                    ),
                  ),
                ),
                // 3 Order card skeletons
                for (int i = 0; i < 3; i++) const _OrderCardSkeleton(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderCardSkeleton extends StatelessWidget {
  const _OrderCardSkeleton();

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
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          // Status section skeleton
          const Padding(
            padding: EdgeInsets.fromLTRB(16.0, 16.0, 14.0, 16.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                SkeletonBox(
                  width: 46.0,
                  height: 46.0,
                  borderRadius: BorderRadius.all(Radius.circular(12.0)),
                ),
                SizedBox(width: 14.0),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      SkeletonBox(
                        width: 160.0,
                        height: 16.0,
                        borderRadius: BorderRadius.all(Radius.circular(4.0)),
                      ),
                      SizedBox(height: 6.0),
                      SkeletonBox(
                        width: 120.0,
                        height: 13.0,
                        borderRadius: BorderRadius.all(Radius.circular(4.0)),
                      ),
                    ],
                  ),
                ),
                SkeletonBox(
                  width: 4.0,
                  height: 18.0,
                  borderRadius: BorderRadius.all(Radius.circular(2.0)),
                ),
              ],
            ),
          ),
          // Product section skeleton
          const Divider(
            height: 1.0,
            thickness: 1.0,
            color: Color(0xFFF3F4F6),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(16.0, 14.0, 16.0, 14.0),
            child: Row(
              children: <Widget>[
                SkeletonBox(
                  width: 64.0,
                  height: 64.0,
                  borderRadius: BorderRadius.all(Radius.circular(12.0)),
                ),
              ],
            ),
          ),
          const Divider(
            height: 1.0,
            thickness: 1.0,
            color: Color(0xFFF3F4F6),
          ),
          // Action section skeleton
          SizedBox(
            height: 48.0,
            child: Row(
              children: <Widget>[
                const Expanded(
                  child: Center(
                    child: SkeletonBox(
                      width: 65.0,
                      height: 14.0,
                      borderRadius: BorderRadius.all(Radius.circular(4.0)),
                    ),
                  ),
                ),
                Container(
                  width: 1.0,
                  height: 48.0,
                  color: const Color(0xFFF3F4F6),
                ),
                const Expanded(
                  child: Center(
                    child: SkeletonBox(
                      width: 75.0,
                      height: 14.0,
                      borderRadius: BorderRadius.all(Radius.circular(4.0)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
