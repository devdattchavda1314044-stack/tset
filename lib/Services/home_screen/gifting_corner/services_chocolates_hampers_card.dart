import 'dart:async';

import 'package:flutter/material.dart';

/// Gift category card for "Chocolates & Hampers".
///
/// Displays AC & Appliance Repair services with an image slider.
class ServicesChocolatesHampersCard extends StatelessWidget {
  const ServicesChocolatesHampersCard({
    super.key,
    this.scale = 1.0,
    this.offerText = 'Up to 40% OFF',
    this.categoryLabel = 'Chocolates &\nHampers',
  });

  static const double referenceWidth = 138.0;
  static const double referenceHeight = ServicesPromotionalCard.referenceHeight;

  final double scale;
  final String offerText;
  final String categoryLabel;

  @override
  Widget build(BuildContext context) {
    return ServicesPromotionalCard(
      scale: scale,
      imageAssets: const <String>[
        'assets/services/gifting_corner/chocolates_hampers/ac_appliance_repair_service_2x.png',
        'assets/services/gifting_corner/chocolates_hampers/ac_repair_slide_2.png',
        'assets/services/gifting_corner/chocolates_hampers/ac_repair_slide_3.png',
      ],
      imageSemanticLabel: 'AC and appliance repair services',
      offerText: offerText,
      title: categoryLabel,
      tagline: 'AC & appliance care',
    );
  }
}

/// Shared promotional card with image slider for Services Trending Services.
///
/// Redesigned as a compact marketplace card: a large cropped service image, the
/// existing pink offer band, and a white content surface with a subtle blue
/// outline and a very light shadow. Each card displays multiple service images
/// in a PageView with autoplay, manual swiping, and pagination dots.
class ServicesPromotionalCard extends StatefulWidget {
  const ServicesPromotionalCard({
    super.key,
    required this.scale,
    required this.imageAssets,
    required this.imageSemanticLabel,
    required this.offerText,
    required this.title,
    required this.tagline,
  });

  /// Reference card footprint: 138 x 242, preserving the current width while
  /// increasing the card height by about 9% and keeping the same image ratio.
  static const double imageAspectRatio = 122 / 102;
  static const double referenceOfferHeight = 22.5;
  static const double referenceHeight = 242.0;
  static const double cornerRadius = 14.0;

  /// Hairline blue outline that separates the white card from the icy section.
  static const Color borderColor = Color(0xFFC7DFFB);

  static const Duration autoplayDuration = Duration(seconds: 3);

  final double scale;
  final List<String> imageAssets;
  final String imageSemanticLabel;
  final String offerText;
  final String title;
  final String tagline;

  @override
  State<ServicesPromotionalCard> createState() =>
      _ServicesPromotionalCardState();
}

class _ServicesPromotionalCardState extends State<ServicesPromotionalCard>
    with WidgetsBindingObserver {
  late PageController _pageController;
  Timer? _autoplayTimer;
  int _currentPage = 0;
  bool _isAppActive = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _pageController = PageController();
    _startAutoplay();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _stopAutoplay();
    _pageController.dispose();
    super.dispose();
  }

  void _startAutoplay() {
    _stopAutoplay();
    if (widget.imageAssets.length > 1 && _isAppActive) {
      _autoplayTimer = Timer.periodic(
        ServicesPromotionalCard.autoplayDuration,
        (_) {
          if (!mounted || !_isAppActive || !_isVisibleOnScreen()) return;
          if (_pageController.hasClients) {
            final int nextPage = (_currentPage + 1) % widget.imageAssets.length;
            _pageController.animateToPage(
              nextPage,
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeInOut,
            );
          }
        },
      );
    }
  }

  bool _isVisibleOnScreen() {
    final RenderObject? renderObject = context.findRenderObject();
    if (renderObject is! RenderBox || !renderObject.hasSize) return false;
    final Offset topLeft = renderObject.localToGlobal(Offset.zero);
    final Offset bottomRight = renderObject.localToGlobal(
      renderObject.size.bottomRight(Offset.zero),
    );
    final double screenHeight = MediaQuery.sizeOf(context).height;
    return bottomRight.dy > 0 && topLeft.dy < screenHeight;
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final bool isActive =
        state == AppLifecycleState.resumed ||
        state == AppLifecycleState.inactive;
    if (_isAppActive == isActive) return;
    _isAppActive = isActive;
    if (_isAppActive) {
      _startAutoplay();
    } else {
      _stopAutoplay();
    }
  }

  void _stopAutoplay() {
    _autoplayTimer?.cancel();
    _autoplayTimer = null;
  }

  @override
  Widget build(BuildContext context) {
    final double radius = ServicesPromotionalCard.cornerRadius * widget.scale;

    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.0,
      child: SizedBox(
        height: ServicesPromotionalCard.referenceHeight * widget.scale,
        child: DecoratedBox(
          // Shadow lives on an unclipped layer so the rounded clip below
          // cannot cut it off.
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius),
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: const Color(0x1400439C),
                blurRadius: 8 * widget.scale,
                offset: Offset(0, 2 * widget.scale),
              ),
            ],
          ),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(radius),
              border: Border.all(
                color: ServicesPromotionalCard.borderColor,
                width: 1,
              ),
            ),
            clipBehavior: Clip.antiAlias,
            child: LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                final double imageHeight =
                    constraints.maxWidth /
                    ServicesPromotionalCard.imageAspectRatio;
                final double offerHeight =
                    ServicesPromotionalCard.referenceOfferHeight * widget.scale;

                return Stack(
                  children: <Widget>[
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        // Large service image with PageView slider.
                        SizedBox(
                          height: imageHeight,
                          child: Stack(
                            children: <Widget>[
                              PageView.builder(
                                controller: _pageController,
                                onPageChanged: (int index) {
                                  if (mounted) {
                                    setState(() => _currentPage = index);
                                  }
                                },
                                itemCount: widget.imageAssets.length,
                                itemBuilder: (context, index) {
                                  return Image.asset(
                                    widget.imageAssets[index],
                                    fit: BoxFit.cover,
                                    alignment: Alignment.center,
                                    filterQuality: FilterQuality.high,
                                    semanticLabel: widget.imageSemanticLabel,
                                  );
                                },
                              ),
                              // Pagination dots.
                              if (widget.imageAssets.length > 1)
                                Positioned(
                                  bottom: 7 * widget.scale,
                                  left: 0,
                                  right: 0,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: List.generate(
                                      widget.imageAssets.length,
                                      (index) => Container(
                                        width: 6 * widget.scale,
                                        height: 6 * widget.scale,
                                        margin: EdgeInsets.symmetric(
                                          horizontal: 3 * widget.scale,
                                        ),
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: _currentPage == index
                                              ? Colors.white
                                              : Colors.white.withValues(
                                                  alpha: 0.55,
                                                ),
                                          boxShadow: const <BoxShadow>[
                                            BoxShadow(
                                              color: Color(0x33000000),
                                              blurRadius: 2,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        SizedBox(height: offerHeight),
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.fromLTRB(
                              10 * widget.scale,
                              9 * widget.scale,
                              10 * widget.scale,
                              9 * widget.scale,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                SizedBox(
                                  height: 26.5 * widget.scale,
                                  child: Align(
                                    alignment: Alignment.topLeft,
                                    child: Text(
                                      widget.title,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontFamily: 'Inter',
                                        fontSize: 14.5 * widget.scale,
                                        fontWeight: FontWeight.w600,
                                        height: 1.16,
                                        letterSpacing: -0.1 * widget.scale,
                                        color: const Color(0xFF1F211F),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 4 * widget.scale),
                                Text(
                                  widget.tagline,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 12.5 * widget.scale,
                                    fontWeight: FontWeight.w400,
                                    height: 1.2,
                                    color: const Color(0xFF6B7280),
                                  ),
                                ),
                                const Spacer(),
                                Row(
                                  children: <Widget>[
                                    Text(
                                      'Explore',
                                      style: TextStyle(
                                        fontFamily: 'Inter',
                                        fontSize: 13.5 * widget.scale,
                                        fontWeight: FontWeight.w600,
                                        height: 1.0,
                                        color: const Color(0xFFB4073D),
                                      ),
                                    ),
                                    SizedBox(width: 2.4 * widget.scale),
                                    Icon(
                                      Icons.arrow_forward_rounded,
                                      size: 14.5 * widget.scale,
                                      color: const Color(0xFFB4073D),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    // Existing pink offer band, unchanged.
                    Positioned(
                      top: imageHeight,
                      left: 0,
                      right: 0,
                      height: offerHeight,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: const Color(0xFFDD3D74),
                          borderRadius: BorderRadius.vertical(
                            bottom: Radius.circular(4 * widget.scale),
                          ),
                        ),
                        child: Center(
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 2 * widget.scale,
                            ),
                            child: Text(
                              widget.offerText,
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 10.6 * widget.scale,
                                height: 12.72 / 10.6,
                                color: const Color(0xFFFFFFFF),
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
