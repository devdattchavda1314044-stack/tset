import 'package:flutter/material.dart';

import 'promotional_slide.dart';
import 'promotional_slide_data.dart';

/// Infinite Startup promotional slider.
///
/// At rest the centre card occupies ~67% of the screen width, with the
/// previous and next cards peeking in from both edges. The PageView slot is
/// [viewportFraction] wide and each card keeps [horizontalGap] on both sides,
/// so the visible centre card is exactly `0.69 - 2 * 0.01 = 0.67` of the
/// viewport on the 400px reference width.
///
/// The page index is unbounded and mapped to the three slides with modulo, so
/// swiping wraps in both directions without jumps, blank space or timers.
/// [sideHeightFactor] keeps the adjacent cards slightly shorter; the factor is
/// interpolated from the live page offset so the incoming card grows and the
/// outgoing card shrinks smoothly while swiping.
class PromotionalSliderSection extends StatefulWidget {
  const PromotionalSliderSection({super.key});

  static const double referenceWidth = 400.0;
  static const double referenceHeight = 200.0;

  /// PageView slot width as a fraction of the viewport.
  static const double viewportFraction = 0.69;

  /// Height of a fully off-centre card relative to the active card.
  static const double sideHeightFactor = 0.88;

  /// Horizontal gap between cards, in 400px reference units.
  static const double horizontalGap = 4.0;

  /// Far enough from the start that backward swiping never hits page 0, and a
  /// multiple of the slide count so the first visible slide is slide 1.
  static const int initialPage = 3000;

  @override
  State<PromotionalSliderSection> createState() =>
      _PromotionalSliderSectionState();
}

class _PromotionalSliderSectionState extends State<PromotionalSliderSection> {
  late final PageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = PageController(
      viewportFraction: PromotionalSliderSection.viewportFraction,
      initialPage: PromotionalSliderSection.initialPage,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  double get _page {
    if (!_controller.hasClients) {
      return PromotionalSliderSection.initialPage.toDouble();
    }
    return _controller.page ?? PromotionalSliderSection.initialPage.toDouble();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : PromotionalSliderSection.referenceWidth;
        final double scale =
            width / PromotionalSliderSection.referenceWidth;
        final int slideCount = PromotionalSlides.items.length;
        final double gap = PromotionalSliderSection.horizontalGap * scale;

        return ColoredBox(
          color: Colors.white,
          child: SizedBox(
            width: width,
            height: PromotionalSliderSection.referenceHeight * scale,
            child: PageView.builder(
              controller: _controller,
              itemBuilder: (BuildContext context, int index) {
                final Widget slide = Padding(
                  padding: EdgeInsets.symmetric(horizontal: gap),
                  child: PromotionalSlide(
                    data: PromotionalSlides.items[index % slideCount],
                    scale: scale,
                  ),
                );

                // Only the sizing wrapper rebuilds while scrolling; the slide
                // content (including its image) is built once per page.
                return AnimatedBuilder(
                  animation: _controller,
                  child: slide,
                  builder: (BuildContext context, Widget? child) {
                    final double distance =
                        (index - _page).abs().clamp(0.0, 1.0).toDouble();
                    final double heightFactor = 1.0 -
                        (1.0 - PromotionalSliderSection.sideHeightFactor) *
                            distance;

                    return Center(
                      child: FractionallySizedBox(
                        widthFactor: 1.0,
                        heightFactor: heightFactor,
                        child: child,
                      ),
                    );
                  },
                );
              },
            ),
          ),
        );
      },
    );
  }
}
