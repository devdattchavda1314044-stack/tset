import 'package:flutter/material.dart';

import '../../../shared/widgets/skeleton_loading/skeleton_loading.dart';

class OfferScreenSkeleton extends StatelessWidget {
  const OfferScreenSkeleton({super.key, this.scale = 1.0});

  final double scale;

  static const double referenceWidth = 1080.0;
  static const double headerHeight = 245.98;
  static const double categoriesWidth = 236.37;
  static const double filterBarHeight = 126.83;
  static const double heroHeight = 422.78;

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.sizeOf(context).width;
    final double s = screenWidth > 0 ? screenWidth / referenceWidth : 1.0;
    final double topInset = MediaQuery.paddingOf(context).top;
    final double defaultStatusH = 111.46 * s;
    final double statusBarH =
        topInset > defaultStatusH ? topInset : defaultStatusH;
    final double totalHeaderH = statusBarH + (111.46 + 21.14 + 1.92) * s;

    return ColoredBox(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          SizedBox(
            height: totalHeaderH,
            child: Stack(
              clipBehavior: Clip.none,
              children: <Widget>[
                Positioned(
                  left: 34.59 * s,
                  top: statusBarH,
                  width: 113.38 * s,
                  height: 111.46 * s,
                  child: SkeletonBox(
                    width: 113.38 * s,
                    height: 111.46 * s,
                    borderRadius: BorderRadius.circular(57.65 * s),
                  ),
                ),
                Positioned(
                  left: 180.64 * s,
                  top: statusBarH,
                  width: 582.28 * s,
                  height: 111.46 * s,
                  child: SkeletonBox(
                    width: 582.28 * s,
                    height: 111.46 * s,
                    borderRadius: BorderRadius.circular(57.65 * s),
                  ),
                ),
                Positioned(
                  left: 936.98 * s,
                  top: statusBarH,
                  width: 113.38 * s,
                  height: 111.46 * s,
                  child: SkeletonBox(
                    width: 113.38 * s,
                    height: 111.46 * s,
                    borderRadius: BorderRadius.circular(57.65 * s),
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  height: 1.92 * s,
                  child: const ColoredBox(color: Color(0xFFEDEDF1)),
                ),
              ],
            ),
          ),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                SizedBox(
                  width: categoriesWidth * s,
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border(
                        right: BorderSide(
                          color: const Color(0xFFEFF0F5),
                          width: 1.92 * s,
                        ),
                      ),
                    ),
                    child: Column(
                      children: List<Widget>.generate(
                        5,
                        (_) => SizedBox(
                          height: 282.49 * s,
                          child: Stack(
                            children: <Widget>[
                              Positioned(
                                left: 34.59 * s,
                                top: 36.51 * s,
                                child: SkeletonCircle(size: 157.58 * s),
                              ),
                              Positioned(
                                left: 15.0 * s,
                                top: 205.62 * s,
                                child: SkeletonText(
                                  width: 205.62 * s,
                                  fontSize: 26.0 * s,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Container(
                        height: filterBarHeight * s,
                        padding: EdgeInsets.symmetric(horizontal: 24.0 * s),
                        child: Row(
                          children: List<Widget>.generate(
                            3,
                            (_) => Padding(
                              padding: EdgeInsets.only(right: 16.0 * s),
                              child: SkeletonBox(
                                width: 180.0 * s,
                                height: 68.0 * s,
                                borderRadius: BorderRadius.circular(34.0 * s),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: SingleChildScrollView(
                          primary: false,
                          child: Column(
                            children: <Widget>[
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 20.0 * s),
                                child: SkeletonBox(
                                  width: double.infinity,
                                  height: heroHeight * s,
                                  borderRadius: BorderRadius.circular(20.0 * s),
                                ),
                              ),
                              SizedBox(height: 24.0 * s),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 20.0 * s),
                                child: GridView.builder(
                                  primary: false,
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: 4,
                                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    crossAxisSpacing: 20.0 * s,
                                    mainAxisSpacing: 20.0 * s,
                                    childAspectRatio: 0.62,
                                  ),
                                  itemBuilder: (BuildContext context, int index) => Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: <Widget>[
                                      SkeletonBox(
                                        width: double.infinity,
                                        height: 340.0 * s,
                                        borderRadius: BorderRadius.circular(16.0 * s),
                                      ),
                                      SizedBox(height: 10.0 * s),
                                      SkeletonText(width: 180.0 * s, fontSize: 22.0 * s),
                                      SizedBox(height: 8.0 * s),
                                      SkeletonText(width: 140.0 * s, fontSize: 18.0 * s),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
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

class BottomSheetListSkeleton extends StatelessWidget {
  const BottomSheetListSkeleton({super.key, this.scale = 1.0});

  final double scale;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(24 * scale),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Center(
            child: SkeletonBox(
              width: 200 * scale,
              height: 30 * scale,
              borderRadius: BorderRadius.circular(8 * scale),
            ),
          ),
          SizedBox(height: 24 * scale),
          for (int i = 0; i < 3; i++) ...<Widget>[
            Row(
              children: <Widget>[
                SkeletonBox(
                  width: 160 * scale,
                  height: 160 * scale,
                  borderRadius: BorderRadius.circular(12 * scale),
                ),
                SizedBox(width: 16 * scale),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      SkeletonText(width: 280 * scale, fontSize: 18 * scale),
                      SizedBox(height: 10 * scale),
                      SkeletonText(width: 200 * scale, fontSize: 14 * scale),
                      SizedBox(height: 10 * scale),
                      SkeletonBox(
                        width: 120 * scale,
                        height: 34 * scale,
                        borderRadius: BorderRadius.circular(8 * scale),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 18 * scale),
          ],
        ],
      ),
    );
  }
}
