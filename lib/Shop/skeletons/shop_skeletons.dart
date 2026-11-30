import 'package:flutter/material.dart';

import '../../shared/widgets/skeleton_loading/skeleton_loading.dart';
import '../startup/promotional_slider/promotional_slider_section.dart';

abstract final class ShopSkeletons {
  static const double referenceWidth = 1080.0;
  static const double referenceWidth400 = 400.0;
  static const double referenceWidth566 = 566.0;
  static const double referenceWidth390 = 390.0;

  static double scaleOf(BuildContext context, [double ref = referenceWidth]) {
    final double width = MediaQuery.sizeOf(context).width;
    return width > 0 ? width / ref : 1.0;
  }
}

class ShopHeaderSkeleton extends StatelessWidget {
  const ShopHeaderSkeleton({super.key, this.hideCategories = false});

  final bool hideCategories;

  static const double referenceWidth = 400.0;
  static const double referenceHeight = 224.0;
  static const double referenceHeightWithoutCategories = 160.0;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double screenWidth = constraints.maxWidth.isFinite && constraints.maxWidth > 0
            ? constraints.maxWidth
            : (MediaQuery.sizeOf(context).width > 0 ? MediaQuery.sizeOf(context).width : referenceWidth);
        final bool isLandscape = screenWidth > referenceWidth * 1.25;
        final double scale = isLandscape ? screenWidth / referenceWidth : 1.0;
        final double headerHeight =
            (hideCategories ? referenceHeightWithoutCategories : referenceHeight) *
                scale;

        return Container(
          width: screenWidth,
          height: headerHeight,
          color: const Color(0xFFF7B928),
          child: Stack(
            clipBehavior: Clip.none,
            children: <Widget>[
              Positioned(
                left: 13.0 * scale,
                right: 13.0 * scale,
                top: 26.0 * scale,
                height: 70.0 * scale,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          SkeletonBox(
                            width: 140.0 * scale,
                            height: 18.0 * scale,
                            borderRadius: BorderRadius.circular(4.0 * scale),
                            color: const Color(0xFFE5A817),
                            highlightColor: const Color(0xFFF9C650),
                          ),
                          SizedBox(height: 8.0 * scale),
                          SkeletonBox(
                            width: 220.0 * scale,
                            height: 14.0 * scale,
                            borderRadius: BorderRadius.circular(4.0 * scale),
                            color: const Color(0xFFE5A817),
                            highlightColor: const Color(0xFFF9C650),
                          ),
                        ],
                      ),
                    ),
                    SkeletonCircle(
                      size: 40.0 * scale,
                      color: const Color(0xFFE5A817),
                      highlightColor: const Color(0xFFF9C650),
                    ),
                  ],
                ),
              ),
              Positioned(
                left: 13.0 * scale,
                right: 13.0 * scale,
                top: 103.0 * scale,
                height: 50.0 * scale,
                child: SkeletonBox(
                  width: double.infinity,
                  height: 50.0 * scale,
                  borderRadius: BorderRadius.circular(16.0 * scale),
                  color: Colors.white.withValues(alpha: 0.85),
                  highlightColor: Colors.white,
                ),
              ),
              if (!hideCategories)
                Positioned(
                  left: 5.0 * scale,
                  right: 5.0 * scale,
                  top: 169.0 * scale,
                  height: 48.0 * scale,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: List<Widget>.generate(
                      6,
                      (_) => SkeletonBox(
                        width: 56.0 * scale,
                        height: 36.0 * scale,
                        borderRadius: BorderRadius.circular(18.0 * scale),
                        color: const Color(0xFFE5A817),
                        highlightColor: const Color(0xFFF9C650),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class ShopHomeSkeleton extends StatelessWidget {
  const ShopHomeSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width = constraints.maxWidth;
        final double s400 = width / 400.0;
        final double s1080 = width / 1080.0;

        return ColoredBox(
          color: Colors.white,
          child: SingleChildScrollView(
            primary: false,
            physics: const ClampingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                const ShopHeaderSkeleton(hideCategories: false),
                SkeletonBox(
                  width: width,
                  height: 68.0 * s400,
                  borderRadius: BorderRadius.zero,
                ),
                Container(
                  width: width,
                  height: 282.0 * s400,
                  color: const Color(0xFFFDF3DB),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: <Widget>[
                      Positioned(
                        left: 12.5 * s400,
                        top: 7.0 * s400,
                        child: SkeletonBox(
                          width: 116.8 * s400,
                          height: 263.0 * s400,
                          borderRadius: BorderRadius.circular(12.0 * s400),
                        ),
                      ),
                      Positioned(
                        left: 141.8 * s400,
                        top: 7.0 * s400,
                        child: SkeletonBox(
                          width: 117.0 * s400,
                          height: 125.5 * s400,
                          borderRadius: BorderRadius.circular(12.0 * s400),
                        ),
                      ),
                      Positioned(
                        left: 270.7 * s400,
                        top: 7.0 * s400,
                        child: SkeletonBox(
                          width: 116.8 * s400,
                          height: 125.5 * s400,
                          borderRadius: BorderRadius.circular(12.0 * s400),
                        ),
                      ),
                      Positioned(
                        left: 141.8 * s400,
                        top: 145.0 * s400,
                        child: SkeletonBox(
                          width: 117.0 * s400,
                          height: 125.0 * s400,
                          borderRadius: BorderRadius.circular(12.0 * s400),
                        ),
                      ),
                      Positioned(
                        left: 270.7 * s400,
                        top: 145.0 * s400,
                        child: SkeletonBox(
                          width: 116.8 * s400,
                          height: 125.5 * s400,
                          borderRadius: BorderRadius.circular(12.0 * s400),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: width,
                  height: 192.0 * s400,
                  color: const Color(0xFFFDF3DB),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: <Widget>[
                      Positioned(
                        left: 120.0 * s400,
                        top: 13.0 * s400,
                        child: SkeletonText(
                          width: 160.0 * s400,
                          fontSize: 16.0 * s400,
                        ),
                      ),
                      Positioned(
                        left: 13.0 * s400,
                        top: 47.0 * s400,
                        child: SkeletonBox(
                          width: 116.0 * s400,
                          height: 135.5 * s400,
                          borderRadius: BorderRadius.circular(12.0 * s400),
                        ),
                      ),
                      Positioned(
                        left: 142.0 * s400,
                        top: 47.0 * s400,
                        child: SkeletonBox(
                          width: 116.0 * s400,
                          height: 135.5 * s400,
                          borderRadius: BorderRadius.circular(12.0 * s400),
                        ),
                      ),
                      Positioned(
                        left: 271.0 * s400,
                        top: 47.0 * s400,
                        child: SkeletonBox(
                          width: 116.5 * s400,
                          height: 135.5 * s400,
                          borderRadius: BorderRadius.circular(12.0 * s400),
                        ),
                      ),
                    ],
                  ),
                ),
                SkeletonBox(
                  width: width,
                  height: 98.0 * s400,
                  borderRadius: BorderRadius.zero,
                ),
                SkeletonBox(
                  width: width,
                  height: 82.0 * s400,
                  borderRadius: BorderRadius.zero,
                ),
                SizedBox(
                  height: 355.0 * s400,
                  child: ListView.separated(
                    primary: false,
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(horizontal: 16.0 * s400),
                    itemCount: 3,
                    separatorBuilder: (_, _) => SizedBox(width: 12.0 * s400),
                    itemBuilder: (_, _) => SkeletonBox(
                      width: 164.0 * s400,
                      height: 355.0 * s400,
                      borderRadius: BorderRadius.circular(16.0 * s400),
                    ),
                  ),
                ),
                SkeletonBox(
                  width: width,
                  height: 90.0 * s400,
                  borderRadius: BorderRadius.zero,
                ),
                SizedBox(
                  height: 100.0,
                  child: ListView.separated(
                    primary: false,
                    scrollDirection: Axis.horizontal,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18.0,
                      vertical: 2.0,
                    ),
                    itemCount: 6,
                    separatorBuilder: (_, _) => const SizedBox(width: 12.0),
                    itemBuilder: (_, _) => SizedBox(
                      width: 60.0,
                      height: 86.0,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: const <Widget>[
                          SkeletonCircle(size: 60.0),
                          SizedBox(height: 6.0),
                          SkeletonText(width: 48.0, fontSize: 11.0),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 210.0 * s400,
                  child: Stack(
                    children: <Widget>[
                      Positioned(
                        left: 12.0 * s400,
                        top: 8.0 * s400,
                        child: SkeletonText(
                          width: 160.0 * s400,
                          fontSize: 15.0 * s400,
                        ),
                      ),
                      Positioned(
                        left: 8.0 * s400,
                        top: 36.0 * s400,
                        right: 0,
                        height: 138.0 * s400,
                        child: ListView.separated(
                          primary: false,
                          scrollDirection: Axis.horizontal,
                          itemCount: 4,
                          separatorBuilder: (_, _) =>
                              SizedBox(width: 8.0 * s400),
                          itemBuilder: (_, _) => SkeletonBox(
                            width: 116.0 * s400,
                            height: 138.0 * s400,
                            borderRadius: BorderRadius.circular(13.0 * s400),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 206.0 * s400,
                  child: Stack(
                    children: <Widget>[
                      Positioned(
                        left: 108.0 * s400,
                        top: 20.0 * s400,
                        child: SkeletonText(
                          width: 184.0 * s400,
                          fontSize: 24.0 * s400,
                        ),
                      ),
                      Positioned(
                        left: 12.6 * s400,
                        top: 67.4 * s400,
                        right: 12.6 * s400,
                        height: 123.0 * s400,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: List<Widget>.generate(
                            4,
                            (_) => SkeletonBox(
                              width: 84.4 * s400,
                              height: 123.0 * s400,
                              borderRadius:
                                  BorderRadius.circular(12.6 * s400),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 12.0 * s400),
                const _PromotionalSliderSkeleton(),
                SizedBox(height: 12.0 * s400),
                CategorySectionSkeleton(scale: s1080, rows: 2),
                CategorySectionSkeleton(scale: s1080, rows: 2),
                CategorySectionSkeleton(scale: s1080, rows: 2),
                RecommendationSectionSkeleton(scale: s1080),
                RecommendationSectionSkeleton(scale: s1080),
                CategorySectionSkeleton(scale: s1080, rows: 2),
                CategorySectionSkeleton(scale: s1080, rows: 2),
                CategorySectionSkeleton(scale: s1080, rows: 2),
                RecommendationSectionSkeleton(scale: s1080),
                Builder(
                  builder: (context) {
                    final double bottomInset =
                        MediaQuery.paddingOf(context).bottom;
                    final double navHeight =
                        (168.0 * width / 1080.0) + bottomInset;
                    return SizedBox(height: navHeight + 24.0);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class SubHomeSkeleton extends StatelessWidget {
  const SubHomeSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width = constraints.maxWidth;
        final double s400 = width / 400.0;
        final double s1080 = width / 1080.0;

        return ColoredBox(
          color: Colors.white,
          child: SingleChildScrollView(
            primary: false,
            physics: const ClampingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                const ShopHeaderSkeleton(hideCategories: false),
                // Story circles placeholder
                SizedBox(
                  height: 100.0,
                  child: ListView.separated(
                    primary: false,
                    scrollDirection: Axis.horizontal,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18.0,
                      vertical: 2.0,
                    ),
                    itemCount: 6,
                    separatorBuilder: (_, _) => const SizedBox(width: 12.0),
                    itemBuilder: (_, _) => SizedBox(
                      width: 60.0,
                      height: 86.0,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: const <Widget>[
                          SkeletonCircle(size: 60.0),
                          SizedBox(height: 6.0),
                          SkeletonText(width: 48.0, fontSize: 11.0),
                        ],
                      ),
                    ),
                  ),
                ),
                TopBuysSectionSkeleton(scale: s1080),
                SkeletonBox(
                  width: width,
                  height: 134.0 * s400,
                  borderRadius: BorderRadius.zero,
                ),
                SkeletonBox(
                  width: width,
                  height: 616.0 * s400,
                  borderRadius: BorderRadius.zero,
                ),
                SizedBox(height: 250.0 + MediaQuery.paddingOf(context).bottom),
              ],
            ),
          ),
        );
      },
    );
  }
}

class CategoryScreenSkeleton extends StatelessWidget {
  const CategoryScreenSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final double s1080 = ShopSkeletons.scaleOf(context);

    return ColoredBox(
      color: Colors.white,
      child: SingleChildScrollView(
        primary: false,
        physics: const ClampingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const ShopHeaderSkeleton(hideCategories: true),
            for (int i = 0; i < 6; i++)
              CategorySectionSkeleton(scale: s1080, rows: 2),
            SizedBox(height: 24.0 * s1080),
          ],
        ),
      ),
    );
  }
}

class CategorySectionSkeleton extends StatelessWidget {
  const CategorySectionSkeleton({super.key, this.scale = 1.0, this.rows = 2});

  final double scale;
  final int rows;

  static const List<double> columnX = <double>[32, 292, 551, 810];

  @override
  Widget build(BuildContext context) {
    final double s = scale > 0 ? scale : 1.0;
    return SizedBox(
      height: (14 + 52 + 35 + (rows * 243) + (rows - 1) * 26 + 58) * s,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          Positioned(
            left: 32 * s,
            top: 14 * s,
            child: SkeletonBox(width: 368 * s, height: 52 * s),
          ),
          for (int row = 0; row < rows; row++)
            for (final double x in columnX)
              Positioned(
                left: x * s,
                top: (101 + row * (243 + 26)) * s,
                child: SkeletonBox(
                  width: 238 * s,
                  height: 243 * s,
                  borderRadius: BorderRadius.circular(34 * s),
                ),
              ),
        ],
      ),
    );
  }
}

class StartupScreenSkeleton extends StatelessWidget {
  const StartupScreenSkeleton({super.key, this.isInShell = false});

  /// Mirrors `StartupScreen.isInShell`: the shell renders the bottom bar as a
  /// Stack overlay, so the skeleton reserves the same space at the bottom.
  final bool isInShell;

  /// `ShopBottomNavBar` Figma height (node 2:3).
  static const double bottomNavFigmaHeight = 168.0;

  @override
  Widget build(BuildContext context) {
    final double s = ShopSkeletons.scaleOf(context);
    final double bottomPadding = MediaQuery.paddingOf(context).bottom +
        (isInShell ? bottomNavFigmaHeight * s : 0.0);

    return ColoredBox(
      color: const Color(0xFFFEF5E4),
      child: SingleChildScrollView(
        primary: false,
        physics: const ClampingScrollPhysics(),
        padding: EdgeInsets.only(bottom: bottomPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            SizedBox(
              width: double.infinity,
              height: 1396.0 * s,
              child: Stack(
                clipBehavior: Clip.none,
                children: <Widget>[
                  Positioned(
                    left: 0,
                    right: 0,
                    top: 0,
                    height: 587.0 * s,
                    child: Container(
                      color: const Color(0xFF500021),
                      child: Stack(
                        children: <Widget>[
                          Positioned(
                            left: 34.0 * s,
                            top: 100.0 * s,
                            child: SkeletonCircle(
                              size: 80.0 * s,
                              color: const Color(0xFF6B1A3A),
                              highlightColor: const Color(0xFF852B4D),
                            ),
                          ),
                          Positioned(
                            left: 140.0 * s,
                            top: 100.0 * s,
                            child: SkeletonBox(
                              width: 600.0 * s,
                              height: 80.0 * s,
                              borderRadius: BorderRadius.circular(40.0 * s),
                              color: const Color(0xFF6B1A3A),
                              highlightColor: const Color(0xFF852B4D),
                            ),
                          ),
                          Positioned(
                            right: 34.0 * s,
                            top: 100.0 * s,
                            child: SkeletonCircle(
                              size: 80.0 * s,
                              color: const Color(0xFF6B1A3A),
                              highlightColor: const Color(0xFF852B4D),
                            ),
                          ),
                          Positioned(
                            left: 200.0 * s,
                            right: 200.0 * s,
                            top: 260.0 * s,
                            child: Center(
                              child: SkeletonBox(
                                width: 500.0 * s,
                                height: 50.0 * s,
                                borderRadius: BorderRadius.circular(10.0 * s),
                                color: const Color(0xFF6B1A3A),
                                highlightColor: const Color(0xFF852B4D),
                              ),
                            ),
                          ),
                          Positioned(
                            left: 34.0 * s,
                            right: 34.0 * s,
                            top: 480.0 * s,
                            height: 70.0 * s,
                            child: SkeletonBox(
                              width: double.infinity,
                              height: 70.0 * s,
                              borderRadius: BorderRadius.circular(12.0 * s),
                              color: const Color(0xFF6B1A3A),
                              highlightColor: const Color(0xFF852B4D),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 34.0 * s,
                    top: 642.0 * s,
                    child: SkeletonBox(
                      width: 316.0 * s,
                      height: 320.0 * s,
                      borderRadius: BorderRadius.circular(18.0 * s),
                    ),
                  ),
                  Positioned(
                    left: 384.0 * s,
                    top: 642.0 * s,
                    child: SkeletonBox(
                      width: 316.0 * s,
                      height: 320.0 * s,
                      borderRadius: BorderRadius.circular(18.0 * s),
                    ),
                  ),
                  Positioned(
                    left: 734.0 * s,
                    top: 642.0 * s,
                    child: SkeletonBox(
                      width: 316.0 * s,
                      height: 320.0 * s,
                      borderRadius: BorderRadius.circular(18.0 * s),
                    ),
                  ),
                  Positioned(
                    left: 34.0 * s,
                    top: 996.0 * s,
                    child: SkeletonBox(
                      width: 316.0 * s,
                      height: 320.0 * s,
                      borderRadius: BorderRadius.circular(18.0 * s),
                    ),
                  ),
                  Positioned(
                    left: 384.0 * s,
                    top: 996.0 * s,
                    child: SkeletonBox(
                      width: 316.0 * s,
                      height: 320.0 * s,
                      borderRadius: BorderRadius.circular(18.0 * s),
                    ),
                  ),
                  Positioned(
                    left: 734.0 * s,
                    top: 996.0 * s,
                    child: SkeletonBox(
                      width: 316.0 * s,
                      height: 320.0 * s,
                      borderRadius: BorderRadius.circular(18.0 * s),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: double.infinity,
              height: 1350.0 * s,
              color: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 34.0 * s),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  SizedBox(height: 44.0 * s),
                  SkeletonText(width: 240.0 * s, fontSize: 44.0 * s),
                  SizedBox(height: 32.0 * s),
                  Expanded(
                    child: GridView.builder(
                      primary: false,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: 4,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 24.0 * s,
                        mainAxisSpacing: 24.0 * s,
                        childAspectRatio: 0.64,
                      ),
                      itemBuilder: (BuildContext context, int index) => SkeletonBox(
                        width: double.infinity,
                        height: double.infinity,
                        borderRadius: BorderRadius.circular(20.0 * s),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const _DealOfDaySkeleton(),
            Container(
              width: double.infinity,
              height: 1194.0 * s,
              color: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 34.0 * s),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  SizedBox(height: 38.0 * s),
                  SkeletonText(width: 480.0 * s, fontSize: 44.0 * s),
                  SizedBox(height: 32.0 * s),
                  Expanded(
                    child: GridView.builder(
                      primary: false,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: 4,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 24.0 * s,
                        mainAxisSpacing: 24.0 * s,
                        childAspectRatio: 0.64,
                      ),
                      itemBuilder: (BuildContext context, int index) => SkeletonBox(
                        width: double.infinity,
                        height: double.infinity,
                        borderRadius: BorderRadius.circular(20.0 * s),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const _PromotionalSliderSkeleton(),
            const _CategorySectionSkeleton(twoRows: true),
            const _CategorySectionSkeleton(twoRows: true),
            const _CategorySectionSkeleton(twoRows: false),
          ],
        ),
      ),
    );
  }
}

/// Skeleton for the Startup "Deal of Day" block.
///
/// The live block is built from the Home Screen components, which scale by
/// `width / 400`; the startup skeleton scales by `width / 1080`, so this
/// section uses its own 400px reference scale to keep identical dimensions.
class _DealOfDaySkeleton extends StatelessWidget {
  const _DealOfDaySkeleton();

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    final double scale = width / 400.0;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        // Banner (400 × 98).
        SizedBox(
          height: 98.0 * scale,
          child: Stack(
            clipBehavior: Clip.hardEdge,
            children: <Widget>[
              const Positioned.fill(
                child: ColoredBox(color: Color(0xFFFFEDC2)),
              ),
              Positioned(
                left: 0,
                top: 0,
                right: 0,
                height: 44.0 * scale,
                child: SkeletonBox(
                  width: width,
                  height: 44.0 * scale,
                  borderRadius: BorderRadius.zero,
                ),
              ),
              Positioned(
                left: 78.0 * scale,
                top: 44.0 * scale,
                width: 246.0 * scale,
                height: 38.0 * scale,
                child: SkeletonBox(
                  width: 246.0 * scale,
                  height: 38.0 * scale,
                  borderRadius: BorderRadius.zero,
                ),
              ),
              Positioned(
                left: 78.0 * scale,
                top: 82.0 * scale,
                width: 246.0 * scale,
                height: 16.0 * scale,
                child: SkeletonBox(
                  width: 246.0 * scale,
                  height: 16.0 * scale,
                  borderRadius: BorderRadius.zero,
                ),
              ),
              Positioned(
                left: 0,
                top: 44.0 * scale,
                width: 78.0 * scale,
                height: 54.0 * scale,
                child: SkeletonBox(
                  width: 78.0 * scale,
                  height: 54.0 * scale,
                  borderRadius: BorderRadius.zero,
                ),
              ),
              Positioned(
                left: 324.0 * scale,
                top: 44.0 * scale,
                width: 76.0 * scale,
                height: 54.0 * scale,
                child: SkeletonBox(
                  width: 76.0 * scale,
                  height: 54.0 * scale,
                  borderRadius: BorderRadius.zero,
                ),
              ),
              Positioned(
                left: 94.0 * scale,
                top: 44.0 * scale,
                width: 95.0 * scale,
                height: 36.0 * scale,
                child: SkeletonBox(
                  width: 95.0 * scale,
                  height: 36.0 * scale,
                  borderRadius: BorderRadius.circular(4.0 * scale),
                ),
              ),
              Positioned(
                left: 189.0 * scale,
                top: 44.0 * scale,
                width: 119.0 * scale,
                height: 36.0 * scale,
                child: SkeletonBox(
                  width: 119.0 * scale,
                  height: 36.0 * scale,
                  borderRadius: BorderRadius.circular(4.0 * scale),
                ),
              ),
            ],
          ),
        ),
        // Collection tabs (400 × 82).
        SizedBox(
          height: 82.0 * scale,
          child: Stack(
            clipBehavior: Clip.hardEdge,
            children: <Widget>[
              const Positioned.fill(
                child: ColoredBox(color: Color(0xFFFFF1D0)),
              ),
              Positioned(
                left: 0,
                top: 4.0 * scale,
                width: width * 136.0 / 360.0,
                height: 78.0 * scale,
                child: SkeletonBox(
                  width: width * 136.0 / 360.0,
                  height: 78.0 * scale,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(23.0 * scale),
                    topRight: Radius.circular(23.0 * scale),
                  ),
                ),
              ),
              Positioned(
                left: width * 136.0 / 360.0,
                top: 8.0 * scale,
                width: width * 112.0 / 360.0,
                height: 74.0 * scale,
                child: SkeletonBox(
                  width: width * 112.0 / 360.0,
                  height: 74.0 * scale,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(23.0 * scale),
                    topRight: Radius.circular(23.0 * scale),
                  ),
                ),
              ),
              Positioned(
                left: width * 248.0 / 360.0,
                top: 8.0 * scale,
                width: width * 112.0 / 360.0,
                height: 74.0 * scale,
                child: SkeletonBox(
                  width: width * 112.0 / 360.0,
                  height: 74.0 * scale,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(23.0 * scale),
                    topRight: Radius.circular(23.0 * scale),
                  ),
                ),
              ),
            ],
          ),
        ),
        // Product carousel (400 × 355).
        SizedBox(
          height: 355.0 * scale,
          child: ColoredBox(
            color: Colors.white,
            child: Stack(
              children: <Widget>[
                for (int i = 0; i < 3; i++)
                  Positioned(
                    left: (8.0 + i * 124.0) * scale,
                    top: 13.0 * scale,
                    width: 112.0 * scale,
                    height: 342.0 * scale,
                    child: SkeletonBox(
                      width: 112.0 * scale,
                      height: 342.0 * scale,
                      borderRadius: BorderRadius.circular(8.0 * scale),
                    ),
                  ),
              ],
            ),
          ),
        ),
        // Browse row (400 × 90).
        SizedBox(
          height: 90.0 * scale,
          child: ColoredBox(
            color: Colors.white,
            child: Center(
              child: SkeletonBox(
                width: 376.0 * scale,
                height: 46.0 * scale,
                borderRadius: BorderRadius.circular(8.0 * scale),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Skeleton for the promotional slider.
///
/// Matches the live geometry: a full-height centre card (~67% of the screen),
/// partially visible side cards at [PromotionalSliderSection.sideHeightFactor]
/// height, and the same horizontal gaps. All cards are vertically centred.
class _PromotionalSliderSkeleton extends StatelessWidget {
  const _PromotionalSliderSkeleton();

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    final double scale = width / PromotionalSliderSection.referenceWidth;
    final double height = PromotionalSliderSection.referenceHeight * scale;
    final double gap = PromotionalSliderSection.horizontalGap * scale;

    final double sideWidth =
        (1.0 - PromotionalSliderSection.viewportFraction) / 2.0 * width - gap;
    final double centerWidth =
        PromotionalSliderSection.viewportFraction * width - 2.0 * gap;
    final double centerLeft =
        (1.0 - PromotionalSliderSection.viewportFraction) / 2.0 * width + gap;
    final double rightLeft = centerLeft + centerWidth + 2.0 * gap;
    final double sideHeight =
        height * PromotionalSliderSection.sideHeightFactor;
    final double sideTop = (height - sideHeight) / 2.0;
    final BorderRadius radius = BorderRadius.circular(8.0);

    return ColoredBox(
      color: Colors.white,
      child: SizedBox(
        width: width,
        height: height,
        child: Stack(
          clipBehavior: Clip.hardEdge,
          children: <Widget>[
            Positioned(
              left: 0,
              top: sideTop,
              width: sideWidth,
              height: sideHeight,
              child: SkeletonBox(
                width: sideWidth,
                height: sideHeight,
                borderRadius: radius,
              ),
            ),
            Positioned(
              left: centerLeft,
              top: 0,
              width: centerWidth,
              height: height,
              child: SkeletonBox(
                width: centerWidth,
                height: height,
                borderRadius: radius,
              ),
            ),
            Positioned(
              left: rightLeft,
              top: sideTop,
              width: sideWidth,
              height: sideHeight,
              child: SkeletonBox(
                width: sideWidth,
                height: sideHeight,
                borderRadius: radius,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Skeleton for the reused Home category sections.
///
/// Matches the live 1080px reference geometry: heading at (32, 14), card rows
/// from y = 101 with 26px gaps. Two-row sections are 833px tall, the single
/// row Beauty section is 398px tall.
class _CategorySectionSkeleton extends StatelessWidget {
  const _CategorySectionSkeleton({required this.twoRows});

  final bool twoRows;

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    final double s = width / 1080.0;
    final List<double> columnX = <double>[32.0, 292.0, 551.0, 810.0];

    return SizedBox(
      width: width,
      height: (twoRows ? 833.0 : 398.0) * s,
      child: ColoredBox(
        color: Colors.white,
        child: Stack(
          clipBehavior: Clip.none,
          children: <Widget>[
            Positioned(
              left: 32.0 * s,
              top: 14.0 * s,
              width: 368.0 * s,
              height: 52.0 * s,
              child: SkeletonBox(
                width: 368.0 * s,
                height: 52.0 * s,
                borderRadius: BorderRadius.circular(8.0 * s),
              ),
            ),
            for (final double top in <double>[101.0, if (twoRows) 451.0])
              for (final double left in columnX)
                Positioned(
                  left: left * s,
                  top: top * s,
                  width: 238.0 * s,
                  height: 243.0 * s,
                  child: SkeletonBox(
                    width: 238.0 * s,
                    height: 243.0 * s,
                    borderRadius: BorderRadius.circular(34.0 * s),
                  ),
                ),
          ],
        ),
      ),
    );
  }
}

class ProductListSkeleton extends StatelessWidget {
  const ProductListSkeleton({
    super.key,
    this.scale = 1.0,
    this.cardWidth = 171.0,
    this.items = 6,
    this.showSliderAndBottomGrid = false,
  });

  final double scale;
  final double cardWidth;
  final int items;

  /// When `true`, a promotional slider placeholder and a second 3×2 product
  /// grid placeholder are appended after the initial grid.  Used by
  /// [ProductListScreen]; kept `false` for [WishlistScreen] compatibility.
  final bool showSliderAndBottomGrid;

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.sizeOf(context).width;
    final double s = screenWidth / 566.0;

    return ColoredBox(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SafeArea(
            bottom: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Padding(
                  padding: EdgeInsets.only(
                    left: 18.0 * s,
                    right: (566.0 - 483.0 - 59.0) * s,
                    top: 4.0 * s,
                    bottom: 11.0 * s,
                  ),
                  child: Row(
                    children: <Widget>[
                      SkeletonCircle(size: 59.0 * s),
                      SizedBox(width: 18.0 * s),
                      Expanded(
                        child: SkeletonBox(
                          height: 59.0 * s,
                          borderRadius: BorderRadius.circular(30.0 * s),
                        ),
                      ),
                      SizedBox(width: 12.0 * s),
                      SkeletonCircle(size: 59.0 * s),
                      SizedBox(width: 12.0 * s),
                      SkeletonCircle(size: 59.0 * s),
                    ],
                  ),
                ),
                Container(
                  width: double.infinity,
                  height: 1.0,
                  color: const Color(0xFFECECF0),
                ),
              ],
            ),
          ),
          Container(
            height: 83.0 * s,
            padding: EdgeInsets.only(
              left: 18.0 * s,
              right: 18.0 * s,
              top: 11.0 * s,
              bottom: 23.0 * s,
            ),
            child: ListView.separated(
              primary: false,
              scrollDirection: Axis.horizontal,
              itemCount: 5,
              separatorBuilder: (_, _) => SizedBox(width: 9.0 * s),
              itemBuilder: (_, int i) => SkeletonBox(
                width: (i == 0 ? 120.0 : 88.0) * s,
                height: 49.0 * s,
                borderRadius: BorderRadius.circular(25.0 * s),
              ),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              primary: false,
              child: Padding(
                padding: EdgeInsets.only(
                  left: 18.0 * s,
                  right: 11.0 * s,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    for (int row = 0; row < (items / 3).ceil(); row++) ...<Widget>[
                      if (row > 0) SizedBox(height: 8.0 * s),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          for (int col = 0; col < 3; col++) ...<Widget>[
                            if (col > 0) SizedBox(width: 12.0 * s),
                            SizedBox(
                              width: 171.0 * s,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  SkeletonBox(
                                    width: 164.0 * s,
                                    height: 242.0 * s,
                                    borderRadius:
                                        BorderRadius.circular(12.0 * s),
                                  ),
                                  SizedBox(height: 8.0 * s),
                                  SkeletonText(
                                    width: 90.0 * s,
                                    fontSize: 22.0 * s,
                                  ),
                                  SizedBox(height: 6.0 * s),
                                  SkeletonText(
                                    width: 150.0 * s,
                                    fontSize: 16.0 * s,
                                  ),
                                  SizedBox(height: 4.0 * s),
                                  SkeletonText(
                                    width: 110.0 * s,
                                    fontSize: 14.0 * s,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                    SizedBox(height: 32.0 * s),
                    if (showSliderAndBottomGrid) ...<Widget>[
                      SizedBox(height: 12.0 * s),
                      // Promotional slider skeleton
                      const _PromotionalSliderSkeleton(),
                      SizedBox(height: 12.0 * s),
                      // Second 3×2 product grid skeleton
                      for (int row = 0; row < 2; row++) ...<Widget>[
                        if (row > 0) SizedBox(height: 8.0 * s),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            for (int col = 0; col < 3; col++) ...<Widget>[
                              if (col > 0) SizedBox(width: 12.0 * s),
                              SizedBox(
                                width: 171.0 * s,
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: <Widget>[
                                    SkeletonBox(
                                      width: 164.0 * s,
                                      height: 242.0 * s,
                                      borderRadius:
                                          BorderRadius.circular(12.0 * s),
                                    ),
                                    SizedBox(height: 8.0 * s),
                                    SkeletonText(
                                      width: 90.0 * s,
                                      fontSize: 22.0 * s,
                                    ),
                                    SizedBox(height: 6.0 * s),
                                    SkeletonText(
                                      width: 150.0 * s,
                                      fontSize: 16.0 * s,
                                    ),
                                    SizedBox(height: 4.0 * s),
                                    SkeletonText(
                                      width: 110.0 * s,
                                      fontSize: 14.0 * s,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                      Builder(
                        builder: (context) {
                          final double bottomInset =
                              MediaQuery.paddingOf(context).bottom;
                          final double navHeight =
                              (168.0 * screenWidth / 1080.0) + bottomInset;
                          return SizedBox(height: navHeight + 12.0);
                        },
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ProductDetailSkeleton extends StatelessWidget {
  const ProductDetailSkeleton({super.key, this.scale = 1.0});

  final double scale;

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.sizeOf(context).width;
    final double s = screenWidth / 1080.0;
    final double bottomPadding = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5FA),
      body: Stack(
        children: <Widget>[
          SingleChildScrollView(
            primary: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                SizedBox(
                  width: double.infinity,
                  height: 1007.08 * s,
                  child: Stack(
                    children: <Widget>[
                      SkeletonBox(
                        width: double.infinity,
                        height: 1007.08 * s,
                        borderRadius: BorderRadius.zero,
                      ),
                      Positioned(
                        left: 33.5 * s,
                        top: 108.38 * s,
                        child: SkeletonCircle(size: 112.34 * s),
                      ),
                      Positioned(
                        right: 37.44 * s,
                        top: 108.39 * s,
                        child: SkeletonCircle(size: 112.34 * s),
                      ),
                      Positioned(
                        left: 0,
                        right: 0,
                        top: 951.9 * s,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List<Widget>.generate(
                            4,
                            (_) => Padding(
                              padding: EdgeInsets.symmetric(horizontal: 6.0 * s),
                              child: SkeletonCircle(size: 14.0 * s),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 31.53 * s),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32.0 * s),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      SkeletonText(width: 700.0 * s, fontSize: 40.0 * s),
                      SizedBox(height: 14.0 * s),
                      SkeletonBox(
                        width: 180.0 * s,
                        height: 40.0 * s,
                        borderRadius: BorderRadius.circular(8.0 * s),
                      ),
                      SizedBox(height: 18.0 * s),
                      SkeletonText(width: 260.0 * s, fontSize: 44.0 * s),
                      SizedBox(height: 16.0 * s),
                      SkeletonText(width: 220.0 * s, fontSize: 24.0 * s),
                      SizedBox(height: 24.0 * s),
                      SkeletonBox(
                        width: double.infinity,
                        height: 180.0 * s,
                        borderRadius: BorderRadius.circular(14.0 * s),
                      ),
                      SizedBox(height: 28.0 * s),
                      SkeletonText(width: 320.0 * s, fontSize: 30.0 * s),
                      for (int i = 0; i < 3; i++) ...<Widget>[
                        SizedBox(height: 12.0 * s),
                        SkeletonText(
                          width: (820.0 - i * 90.0) * s,
                          fontSize: 18.0 * s,
                        ),
                      ],
                    ],
                  ),
                ),
                SizedBox(height: 31.53 * s),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32.0 * s),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      SkeletonText(width: 380.0 * s, fontSize: 30.0 * s),
                      SizedBox(height: 16.0 * s),
                      RecommendationSectionSkeleton(scale: s),
                    ],
                  ),
                ),
                SizedBox(height: (187.59 + 40.0) * s + bottomPadding),
              ],
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              height: 187.59 * s + bottomPadding,
              color: Colors.white,
              padding: EdgeInsets.fromLTRB(
                32.0 * s,
                24.0 * s,
                32.0 * s,
                24.0 * s + bottomPadding,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      SkeletonText(width: 180.0 * s, fontSize: 36.0 * s),
                      SizedBox(height: 8.0 * s),
                      SkeletonText(width: 120.0 * s, fontSize: 22.0 * s),
                    ],
                  ),
                  SkeletonBox(
                    width: 320.0 * s,
                    height: 100.0 * s,
                    borderRadius: BorderRadius.circular(24.0 * s),
                    color: const Color(0xFF2D860D).withValues(alpha: 0.3),
                    highlightColor:
                        const Color(0xFF2D860D).withValues(alpha: 0.5),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CartSkeleton extends StatelessWidget {
  const CartSkeleton({super.key, this.scale = 1.0});

  final double scale;

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.sizeOf(context).width;
    final double s = screenWidth / 1080.0;
    final double topPadding = MediaQuery.paddingOf(context).top;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FB),
      body: SingleChildScrollView(
        primary: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            SizedBox(height: topPadding),
            Container(
              height: 136.0 * s,
              width: double.infinity,
              color: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 34.0 * s),
              child: Row(
                children: <Widget>[
                  SkeletonCircle(size: 112.0 * s),
                  SizedBox(width: 34.0 * s),
                  SkeletonText(width: 240.0 * s, fontSize: 38.0 * s),
                ],
              ),
            ),
            SizedBox(height: 32.0 * s),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 32.0 * s),
              child: SkeletonBox(
                width: double.infinity,
                height: 120.0 * s,
                borderRadius: BorderRadius.circular(16.0 * s),
              ),
            ),
            SizedBox(height: 34.0 * s),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 32.0 * s),
              child: SkeletonBox(
                width: double.infinity,
                height: 280.0 * s,
                borderRadius: BorderRadius.circular(16.0 * s),
              ),
            ),
            SizedBox(height: 34.0 * s),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 32.0 * s),
              child: SkeletonBox(
                width: double.infinity,
                height: 260.0 * s,
                borderRadius: BorderRadius.circular(16.0 * s),
              ),
            ),
            SizedBox(height: 34.0 * s),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 32.0 * s),
              child: SkeletonBox(
                width: double.infinity,
                height: 110.0 * s,
                borderRadius: BorderRadius.circular(16.0 * s),
              ),
            ),
            SizedBox(height: 34.0 * s),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 32.0 * s),
              child: SkeletonBox(
                width: double.infinity,
                height: 320.0 * s,
                borderRadius: BorderRadius.circular(16.0 * s),
              ),
            ),
            SizedBox(height: 20.0 * s),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 32.0 * s),
              child: SkeletonBox(
                width: double.infinity,
                height: 140.0 * s,
                borderRadius: BorderRadius.circular(16.0 * s),
              ),
            ),
            SizedBox(height: 40.0 * s),
          ],
        ),
      ),
      bottomNavigationBar: ColoredBox(
        color: Colors.white,
        child: SafeArea(
          top: false,
          child: Padding(
            padding: EdgeInsets.fromLTRB(24.0 * s, 12.0 * s, 24.0 * s, 12.0 * s),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    SkeletonText(width: 320.0 * s, fontSize: 26.0 * s),
                    SkeletonBox(
                      width: 140.0 * s,
                      height: 44.0 * s,
                      borderRadius: BorderRadius.circular(8.0 * s),
                    ),
                  ],
                ),
                SizedBox(height: 16.0 * s),
                SkeletonBox(
                  width: double.infinity,
                  height: 120.0 * s,
                  borderRadius: BorderRadius.circular(16.0 * s),
                  color: const Color(0xFF2874ED).withValues(alpha: 0.3),
                  highlightColor:
                      const Color(0xFF2874ED).withValues(alpha: 0.5),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SearchSkeleton extends StatelessWidget {
  const SearchSkeleton({super.key, this.scale = 1.0});

  final double scale;

  @override
  Widget build(BuildContext context) {
    final double topInset = MediaQuery.paddingOf(context).top;
    final double screenWidth = MediaQuery.sizeOf(context).width;
    final double s1080 = screenWidth / 1080.0;

    return ColoredBox(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Container(
            width: screenWidth,
            height: topInset + 74.0,
            color: const Color(0xFFF7B928),
            child: Stack(
              children: <Widget>[
                Positioned(
                  left: 13.0,
                  right: 13.0,
                  top: topInset + 12.0,
                  height: 50.0,
                  child: SkeletonBox(
                    width: double.infinity,
                    height: 50.0,
                    borderRadius: BorderRadius.circular(16.0),
                    color: Colors.white.withValues(alpha: 0.85),
                    highlightColor: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              primary: false,
              padding: EdgeInsets.symmetric(horizontal: 32.0 * s1080),
              children: <Widget>[
                SizedBox(height: 24.0 * s1080),
                SkeletonText(width: 320.0 * s1080, fontSize: 40.0 * s1080),
                SizedBox(height: 18.0 * s1080),
                SizedBox(
                  height: 72.0 * s1080,
                  child: ListView.separated(
                    primary: false,
                    scrollDirection: Axis.horizontal,
                    itemCount: 4,
                    separatorBuilder: (_, _) =>
                        SizedBox(width: 16.0 * s1080),
                    itemBuilder: (_, _) => SkeletonBox(
                      width: 200.0 * s1080,
                      height: 72.0 * s1080,
                      borderRadius: BorderRadius.circular(36.0 * s1080),
                    ),
                  ),
                ),
                SizedBox(height: 36.0 * s1080),
                SkeletonText(width: 240.0 * s1080, fontSize: 40.0 * s1080),
                SizedBox(height: 20.0 * s1080),
                RecommendationSectionSkeleton(scale: s1080),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SellerProfileSkeleton extends StatelessWidget {
  const SellerProfileSkeleton({super.key, this.scale = 1.0});

  final double scale;

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.sizeOf(context).width;
    final double s1080 = screenWidth / 1080.0;

    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        primary: false,
        slivers: <Widget>[
          const SliverToBoxAdapter(child: SizedBox(height: 46)),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      SkeletonBox(
                        width: 110,
                        height: 24,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      const SizedBox(width: 8),
                      SkeletonBox(
                        width: 90,
                        height: 24,
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: <Widget>[
                      const SkeletonCircle(size: 42),
                      const SizedBox(width: 10),
                      SkeletonText(width: 180, fontSize: 18),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SkeletonText(width: 140, fontSize: 14),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List<Widget>.generate(
                  4,
                  (_) => SkeletonBox(
                    width: 74,
                    height: 60,
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 100,
              child: ListView.separated(
                primary: false,
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: 5,
                separatorBuilder: (_, _) => const SizedBox(width: 16),
                itemBuilder: (_, _) => const SkeletonCircle(size: 60),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
              child: SkeletonText(width: 180, fontSize: 20),
            ),
          ),
          SliverToBoxAdapter(
            child: RecommendationSectionSkeleton(scale: s1080),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 40.0 * s1080)),
        ],
      ),
      bottomNavigationBar: ColoredBox(
        color: Colors.white,
        child: SafeArea(
          top: false,
          child: Container(
            height: 64,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: SkeletonBox(
                    height: 48,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SkeletonBox(
                    height: 48,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ProfileSkeleton extends StatelessWidget {
  const ProfileSkeleton({super.key, this.scale = 1.0});

  final double scale;

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.sizeOf(context).width;
    final double s = screenWidth / 1080.0;
    final double topInset = MediaQuery.paddingOf(context).top;

    return ColoredBox(
      color: const Color(0xFFF7F7FA),
      child: SingleChildScrollView(
        primary: false,
        physics: const ClampingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: <Color>[
                    Color(0xFFF7B928),
                    Color(0xFFFFF7DD),
                  ],
                ),
              ),
              child: Column(
                children: <Widget>[
                  SizedBox(height: topInset + 22.0 * s),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.0 * s),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: SkeletonCircle(size: 44.0 * s),
                    ),
                  ),
                  SizedBox(height: 20.0 * s),
                  SkeletonCircle(size: 94.0 * s),
                  SizedBox(height: 16.0 * s),
                  SkeletonText(width: 220.0 * s, fontSize: 30.0 * s),
                  SizedBox(height: 24.0 * s),
                ],
              ),
            ),
            SizedBox(height: 14.0 * s),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0 * s),
              child: SkeletonBox(
                height: 130.0 * s,
                borderRadius: BorderRadius.circular(16.0 * s),
              ),
            ),
            SizedBox(height: 13.0 * s),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0 * s),
              child: SkeletonBox(
                height: 80.0 * s,
                borderRadius: BorderRadius.circular(14.0 * s),
              ),
            ),
            SizedBox(height: 15.0 * s),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0 * s),
              child: SkeletonBox(
                height: 80.0 * s,
                borderRadius: BorderRadius.circular(14.0 * s),
              ),
            ),
            for (int i = 0; i < 3; i++) ...<Widget>[
              SizedBox(height: 13.0 * s),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.0 * s),
                // The first card is "Your information": it now contains the
                // extra Change Password row.
                child: SkeletonBox(
                  height: (i == 0 ? 280.0 : 160.0) * s,
                  borderRadius: BorderRadius.circular(14.0 * s),
                ),
              ),
            ],
            SizedBox(height: 32.0 * s),
          ],
        ),
      ),
    );
  }
}

class OrderSkeleton extends StatelessWidget {
  const OrderSkeleton({super.key, this.scale = 1.0, this.isTracking = false});

  final double scale;
  final bool isTracking;

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.sizeOf(context).width;
    final double s390 = screenWidth / 390.0;
    final double topPadding = MediaQuery.paddingOf(context).top;

    return Scaffold(
      backgroundColor: const Color(0xFFFBFCFA),
      body: SingleChildScrollView(
        primary: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            SizedBox(height: topPadding),
            if (!isTracking) ...<Widget>[
              Container(
                width: double.infinity,
                height: 44.0 * s390,
                padding: EdgeInsets.symmetric(horizontal: 20.0 * s390),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    SkeletonText(width: 100.0 * s390, fontSize: 22.0 * s390),
                    SkeletonBox(
                      width: 140.0 * s390,
                      height: 20.0 * s390,
                      borderRadius: BorderRadius.circular(6.0 * s390),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: double.infinity,
                height: 224.0 * s390,
                child: Column(
                  children: <Widget>[
                    SkeletonBox(
                      width: 350.0 * s390,
                      height: 106.0 * s390,
                      borderRadius: BorderRadius.circular(12.0 * s390),
                    ),
                    SizedBox(height: 16.0 * s390),
                    SkeletonText(width: 220.0 * s390, fontSize: 28.0 * s390),
                    SizedBox(height: 8.0 * s390),
                    SkeletonText(width: 260.0 * s390, fontSize: 12.0 * s390),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.0 * s390),
                child: SkeletonBox(
                  width: double.infinity,
                  height: 394.0 * s390,
                  borderRadius: BorderRadius.circular(16.0 * s390),
                ),
              ),
              SizedBox(height: 20.0 * s390),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.0 * s390),
                child: Column(
                  children: <Widget>[
                    SkeletonBox(
                      width: double.infinity,
                      height: 48.0 * s390,
                      borderRadius: BorderRadius.circular(12.0 * s390),
                    ),
                    SizedBox(height: 12.0 * s390),
                    SkeletonBox(
                      width: double.infinity,
                      height: 44.0 * s390,
                      borderRadius: BorderRadius.circular(12.0 * s390),
                    ),
                  ],
                ),
              ),
            ] else ...<Widget>[
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.0 * s390),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    SkeletonCircle(size: 44.0 * s390),
                    SizedBox(height: 16.0 * s390),
                    SkeletonBox(
                      width: double.infinity,
                      height: 380.0 * s390,
                      borderRadius: BorderRadius.circular(16.0 * s390),
                    ),
                    SizedBox(height: 20.0 * s390),
                    SkeletonBox(
                      width: double.infinity,
                      height: 220.0 * s390,
                      borderRadius: BorderRadius.circular(16.0 * s390),
                    ),
                    SizedBox(height: 20.0 * s390),
                    SkeletonBox(
                      width: double.infinity,
                      height: 44.0 * s390,
                      borderRadius: BorderRadius.circular(12.0 * s390),
                    ),
                  ],
                ),
              ),
            ],
            SizedBox(height: 32.0 * s390),
          ],
        ),
      ),
    );
  }
}

class ShotsSkeleton extends StatelessWidget {
  const ShotsSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final double w = MediaQuery.sizeOf(context).width;

    return ColoredBox(
      color: Colors.black,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.only(
                left: 20.0,
                right: 16.0,
                top: 8.0,
                bottom: 12.0,
              ),
              child: SizedBox(
                height: 40.0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    SkeletonText(
                      width: 120.0,
                      fontSize: 24.0,
                      color: const Color(0xFF242424),
                      highlightColor: const Color(0xFF333333),
                    ),
                    Row(
                      children: <Widget>[
                        SkeletonCircle(
                          size: 32.0,
                          color: const Color(0xFF242424),
                          highlightColor: const Color(0xFF333333),
                        ),
                        const SizedBox(width: 14.0),
                        SkeletonCircle(
                          size: 32.0,
                          color: const Color(0xFF242424),
                          highlightColor: const Color(0xFF333333),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 84.0,
              child: ListView.separated(
                primary: false,
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                itemCount: 5,
                separatorBuilder: (_, _) => const SizedBox(width: 14.0),
                itemBuilder: (_, _) => SkeletonCircle(
                  size: 68.0,
                  color: const Color(0xFF202020),
                  highlightColor: const Color(0xFF303030),
                ),
              ),
            ),
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: <Widget>[
                  SkeletonBox(
                    width: double.infinity,
                    height: double.infinity,
                    borderRadius: BorderRadius.circular(16.0),
                    color: const Color(0xFF141414),
                    highlightColor: const Color(0xFF222222),
                  ),
                  Positioned(
                    left: 20.0,
                    right: 80.0,
                    bottom: 28.0,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            SkeletonCircle(
                              size: 42.0,
                              color: const Color(0xFF242424),
                              highlightColor: const Color(0xFF333333),
                            ),
                            const SizedBox(width: 10.0),
                            SkeletonText(
                              width: 140.0,
                              fontSize: 16.0,
                              color: const Color(0xFF242424),
                              highlightColor: const Color(0xFF333333),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12.0),
                        SkeletonText(
                          width: w * 0.55,
                          fontSize: 14.0,
                          color: const Color(0xFF242424),
                          highlightColor: const Color(0xFF333333),
                        ),
                      ],
                    ),
                  ),
                  const Positioned(
                    right: 18.0,
                    bottom: 28.0,
                    child: Column(
                      children: <Widget>[
                        SkeletonCircle(
                          size: 48.0,
                          color: Color(0xFF242424),
                          highlightColor: Color(0xFF333333),
                        ),
                        SizedBox(height: 18.0),
                        SkeletonCircle(
                          size: 48.0,
                          color: Color(0xFF242424),
                          highlightColor: Color(0xFF333333),
                        ),
                        SizedBox(height: 18.0),
                        SkeletonCircle(
                          size: 48.0,
                          color: Color(0xFF242424),
                          highlightColor: Color(0xFF333333),
                        ),
                      ],
                    ),
                  ),
                  const Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: SizedBox(
                      height: 3.0,
                      child: ColoredBox(color: Color(0x4DFFFFFF)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TopBuysSectionSkeleton extends StatelessWidget {
  const TopBuysSectionSkeleton({super.key, this.scale = 1.0});

  final double scale;

  static const List<double> columnX = <double>[33, 377, 721];

  @override
  Widget build(BuildContext context) {
    final double s = scale > 0 ? scale : 1.0;
    return SizedBox(
      height: 1910.0 * s,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          Positioned(
            left: 32.0 * s,
            top: 19.0 * s,
            child: SkeletonBox(
              width: 420.0 * s,
              height: 52.0 * s,
              borderRadius: BorderRadius.circular(8.0 * s),
            ),
          ),
          Positioned(
            left: 32.0 * s,
            top: 79.0 * s,
            child: SkeletonBox(
              width: 340.0 * s,
              height: 42.0 * s,
              borderRadius: BorderRadius.circular(8.0 * s),
            ),
          ),
          for (final double top in <double>[150, 959])
            for (final double left in columnX)
              Positioned(
                left: left * s,
                top: top * s,
                child: SkeletonBox(
                  width: 326.0 * s,
                  height: (top == 150 ? 780.0 : 775.0) * s,
                  borderRadius: BorderRadius.circular(29.0 * s),
                ),
              ),
          Positioned(
            left: 33.0 * s,
            top: 1773.0 * s,
            child: SkeletonBox(
              width: 1014.0 * s,
              height: 117.0 * s,
              borderRadius: BorderRadius.circular(22.0 * s),
            ),
          ),
        ],
      ),
    );
  }
}

class RecommendationSectionSkeleton extends StatelessWidget {
  const RecommendationSectionSkeleton({super.key, this.scale = 1.0});

  final double scale;

  static const List<double> columnX = <double>[33, 382, 731];

  @override
  Widget build(BuildContext context) {
    final double s = scale > 0 ? scale : 1.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        for (int row = 0; row < 2; row++) ...<Widget>[
          if (row > 0) SizedBox(height: 29.0 * s),
          SizedBox(
            height: 780.0 * s,
            child: Stack(
              clipBehavior: Clip.none,
              children: <Widget>[
                for (int col = 0; col < 3; col++)
                  Positioned(
                    left: columnX[col] * s,
                    top: 0,
                    child: SkeletonBox(
                      width: 326.0 * s,
                      height: 780.0 * s,
                      borderRadius: BorderRadius.circular(29.0 * s),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class ServicesSkeleton extends StatelessWidget {
  const ServicesSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final double top = MediaQuery.paddingOf(context).top;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          SizedBox(height: top),
          Container(
            height: kToolbarHeight,
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            alignment: Alignment.centerLeft,
            child: SkeletonText(width: 140.0, fontSize: 20.0),
          ),
          const Expanded(
            child: Center(
              child: SkeletonText(width: 220.0, fontSize: 16.0),
            ),
          ),
        ],
      ),
    );
  }
}

class CouponScreenSkeleton extends StatelessWidget {
  const CouponScreenSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.sizeOf(context).width;
    final double s = screenWidth / 1080.0;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FB),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            SizedBox(
              height: 136.0 * s,
              width: double.infinity,
              child: ColoredBox(
                color: Colors.white,
                child: Stack(
                  children: <Widget>[
                    Positioned(
                      left: 34.0 * s,
                      top: 12.0 * s,
                      child: SkeletonCircle(size: 112.0 * s),
                    ),
                    Positioned(
                      left: 180.0 * s,
                      top: 44.0 * s,
                      child: SkeletonText(width: 200.0 * s, fontSize: 34.0 * s),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(33.0 * s, 32.0 * s, 33.0 * s, 0),
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: SkeletonBox(
                      height: 96.0 * s,
                      borderRadius: BorderRadius.circular(28.0 * s),
                    ),
                  ),
                  SizedBox(width: 16.0 * s),
                  SkeletonBox(
                    width: 140.0 * s,
                    height: 96.0 * s,
                    borderRadius: BorderRadius.circular(28.0 * s),
                  ),
                ],
              ),
            ),
            SizedBox(height: 32.0 * s),
            Expanded(
              child: ListView.separated(
                primary: false,
                padding: EdgeInsets.symmetric(horizontal: 33.0 * s),
                itemCount: 4,
                separatorBuilder: (_, _) => SizedBox(height: 20.0 * s),
                itemBuilder: (_, _) => SkeletonBox(
                  width: double.infinity,
                  height: 180.0 * s,
                  borderRadius: BorderRadius.circular(20.0 * s),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class StoryViewerSkeleton extends StatelessWidget {
  const StoryViewerSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          const SkeletonBox(
            width: double.infinity,
            height: double.infinity,
            borderRadius: BorderRadius.zero,
            color: Color(0xFF141414),
            highlightColor: Color(0xFF222222),
          ),
          Positioned(
            top: 49.0,
            left: 18.0,
            right: 18.0,
            child: SkeletonBox(
              width: double.infinity,
              height: 3.0,
              borderRadius: BorderRadius.circular(1.5),
              color: const Color(0xFF333333),
              highlightColor: const Color(0xFF444444),
            ),
          ),
          Positioned(
            top: 66.0,
            left: 18.0,
            right: 18.0,
            child: Row(
              children: <Widget>[
                const SkeletonCircle(
                  size: 34.0,
                  color: Color(0xFF2A2A2A),
                  highlightColor: Color(0xFF3A3A3A),
                ),
                const SizedBox(width: 9.0),
                SkeletonText(
                  width: 120.0,
                  fontSize: 14.0,
                  color: const Color(0xFF2A2A2A),
                  highlightColor: const Color(0xFF3A3A3A),
                ),
                const Spacer(),
                const SkeletonCircle(
                  size: 34.0,
                  color: Color(0xFF2A2A2A),
                  highlightColor: Color(0xFF3A3A3A),
                ),
              ],
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              height: 334.0,
              padding: const EdgeInsets.fromLTRB(29.0, 0, 29.0, 44.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  SkeletonText(
                    width: 140.0,
                    fontSize: 11.0,
                    color: const Color(0xFF2A2A2A),
                    highlightColor: const Color(0xFF3A3A3A),
                  ),
                  const SizedBox(height: 12.0),
                  Row(
                    children: <Widget>[
                      const SkeletonCircle(
                        size: 34.0,
                        color: Color(0xFF2A2A2A),
                        highlightColor: Color(0xFF3A3A3A),
                      ),
                      const SizedBox(width: 9.0),
                      SkeletonText(
                        width: 100.0,
                        fontSize: 14.0,
                        color: const Color(0xFF2A2A2A),
                        highlightColor: const Color(0xFF3A3A3A),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12.0),
                  SkeletonText(
                    width: 260.0,
                    fontSize: 13.0,
                    color: const Color(0xFF2A2A2A),
                    highlightColor: const Color(0xFF3A3A3A),
                  ),
                  const SizedBox(height: 14.0),
                  SkeletonBox(
                    width: 130.0,
                    height: 36.0,
                    borderRadius: BorderRadius.circular(18.0),
                    color: const Color(0xFF2A2A2A),
                    highlightColor: const Color(0xFF3A3A3A),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
