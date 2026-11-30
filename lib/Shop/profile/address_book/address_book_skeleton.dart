import 'package:flutter/material.dart';

import '../../../shared/widgets/skeleton_loading/skeleton_loading.dart';

/// Screen-specific skeleton for the Address Book.
///
/// Uses the same centralized skeleton primitives as the Wishlist skeleton
/// ([ProductListSkeleton]) but mirrors the Address Book card geometry so the
/// 800 ms gate does not shift the layout when real cards appear.
class AddressBookSkeleton extends StatelessWidget {
  const AddressBookSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final double statusBarHeight = MediaQuery.paddingOf(context).top;

    return ColoredBox(
      color: const Color(0xFFF4F5F8),
      child: Column(
        children: <Widget>[
          Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(
                bottom: BorderSide(color: Color(0xFFE5E7EB), width: 0.8),
              ),
            ),
            padding: EdgeInsets.only(top: statusBarHeight),
            child: const SizedBox(
              height: 56.0,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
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
          Expanded(
            child: ListView(
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.fromLTRB(16.0, 14.0, 16.0, 14.0),
                  child: Container(
                    height: 48.0,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12.0),
                      border: Border.all(color: const Color(0xFFE5E7EB)),
                    ),
                    alignment: Alignment.center,
                    child: const SkeletonBox(
                      width: 140.0,
                      height: 16.0,
                      borderRadius: BorderRadius.all(Radius.circular(4.0)),
                    ),
                  ),
                ),
                for (int i = 0; i < 3; i++) const _AddressCardSkeleton(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AddressCardSkeleton extends StatelessWidget {
  const _AddressCardSkeleton();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 14.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(color: const Color(0xFFE5E7EB), width: 0.8),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: const <Widget>[
          Padding(
            padding: EdgeInsets.fromLTRB(16.0, 16.0, 14.0, 16.0),
            child: Row(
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
                        width: 90.0,
                        height: 16.0,
                        borderRadius: BorderRadius.all(Radius.circular(4.0)),
                      ),
                      SizedBox(height: 6.0),
                      SkeletonBox(
                        width: 140.0,
                        height: 13.0,
                        borderRadius: BorderRadius.all(Radius.circular(4.0)),
                      ),
                    ],
                  ),
                ),
                SkeletonCircle(size: 22.0),
              ],
            ),
          ),
          Divider(height: 1.0, thickness: 1.0, color: Color(0xFFF3F4F6)),
          Padding(
            padding: EdgeInsets.fromLTRB(16.0, 14.0, 16.0, 14.0),
            child: SkeletonBox(
              width: double.infinity,
              height: 32.0,
              borderRadius: BorderRadius.all(Radius.circular(4.0)),
            ),
          ),
          Divider(height: 1.0, thickness: 1.0, color: Color(0xFFF3F4F6)),
          SizedBox(
            height: 48.0,
            child: Row(
              children: <Widget>[
                Expanded(
                  child: Center(
                    child: SkeletonBox(
                      width: 50.0,
                      height: 14.0,
                      borderRadius: BorderRadius.all(Radius.circular(4.0)),
                    ),
                  ),
                ),
                SizedBox(width: 1.0, height: 48.0, child: ColoredBox(color: Color(0xFFF3F4F6))),
                Expanded(
                  child: Center(
                    child: SkeletonBox(
                      width: 56.0,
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
