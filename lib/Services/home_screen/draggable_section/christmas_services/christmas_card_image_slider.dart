import 'package:flutter/material.dart';

import 'christmas_services_style.dart';

/// Independent, swipeable image carousel used by one service provider card.
///
/// Every card owns its own [PageController] and current index, so swiping one
/// card never moves another card's gallery.
class ChristmasCardImageSlider extends StatefulWidget {
  const ChristmasCardImageSlider({
    super.key,
    required this.images,
    required this.width,
    required this.height,
    required this.scale,
    this.showOverlayDots = true,
    this.onPageChanged,
  });

  final List<String> images;
  final double width;
  final double height;
  final double scale;

  /// Keeps the classic in-image dots available, while cards that place the
  /// pagination row below the image can turn them off.
  final bool showOverlayDots;
  final ValueChanged<int>? onPageChanged;

  @override
  State<ChristmasCardImageSlider> createState() =>
      _ChristmasCardImageSliderState();
}

class _ChristmasCardImageSliderState extends State<ChristmasCardImageSlider> {
  late final PageController _pageController;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void didUpdateWidget(covariant ChristmasCardImageSlider oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_sameImages(oldWidget.images, widget.images)) {
      _currentIndex = 0;
      if (_pageController.hasClients) {
        _pageController.jumpToPage(0);
      }
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  bool _sameImages(List<String> previous, List<String> current) {
    if (previous.length != current.length) {
      return false;
    }
    for (int index = 0; index < previous.length; index++) {
      if (previous[index] != current[index]) {
        return false;
      }
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    if (widget.images.isEmpty) {
      return _ImagePlaceholder(
        width: widget.width,
        height: widget.height,
        scale: widget.scale,
      );
    }

    final double devicePixelRatio = MediaQuery.devicePixelRatioOf(context);
    final int decodeWidth = (widget.width * devicePixelRatio)
        .round()
        .clamp(1, 2048)
        .toInt();
    final int decodeHeight = (widget.height * devicePixelRatio)
        .round()
        .clamp(1, 2048)
        .toInt();

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          PageView.builder(
            controller: _pageController,
            itemCount: widget.images.length,
            onPageChanged: (int index) {
              if (index != _currentIndex) {
                setState(() => _currentIndex = index);
              }
              widget.onPageChanged?.call(index);
            },
            itemBuilder: (BuildContext context, int index) {
              return RepaintBoundary(
                child: Image.asset(
                  widget.images[index],
                  width: widget.width,
                  height: widget.height,
                  fit: BoxFit.cover,
                  cacheWidth: decodeWidth,
                  cacheHeight: decodeHeight,
                  gaplessPlayback: true,
                  filterQuality: FilterQuality.medium,
                  errorBuilder:
                      (
                        BuildContext context,
                        Object error,
                        StackTrace? stackTrace,
                      ) {
                        return _ImagePlaceholder(
                          width: widget.width,
                          height: widget.height,
                          scale: widget.scale,
                        );
                      },
                ),
              );
            },
          ),
          if (widget.showOverlayDots && widget.images.length > 1)
            Positioned(
              left: 0,
              right: 0,
              bottom: 6 * widget.scale,
              child: Center(
                child: _Dots(
                  count: widget.images.length,
                  currentIndex: _currentIndex,
                  scale: widget.scale,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _Dots extends StatelessWidget {
  const _Dots({
    required this.count,
    required this.currentIndex,
    required this.scale,
  });

  final int count;
  final int currentIndex;
  final double scale;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        for (int index = 0; index < count; index++)
          Padding(
            padding: EdgeInsets.only(
              right: index == count - 1 ? 0 : 2.2 * scale,
            ),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              curve: Curves.easeOutCubic,
              width: (index == currentIndex ? 4.4 : 3.4) * scale,
              height: (index == currentIndex ? 4.4 : 3.4) * scale,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: index == currentIndex
                    ? Colors.white
                    : Colors.white.withValues(alpha: 0.55),
                border: Border.all(
                  color: Colors.black.withValues(alpha: 0.18),
                  width: 0.4 * scale,
                ),
                boxShadow: <BoxShadow>[
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.22),
                    blurRadius: 2 * scale,
                    offset: Offset(0, 0.5 * scale),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _ImagePlaceholder extends StatelessWidget {
  const _ImagePlaceholder({
    required this.width,
    required this.height,
    required this.scale,
  });

  final double width;
  final double height;
  final double scale;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      color: const Color(0xFFF1F3F2),
      alignment: Alignment.center,
      child: Icon(
        Icons.image_not_supported_outlined,
        size: 22 * scale,
        color: ChristmasServicesStyle.cardMuted.withValues(alpha: 0.7),
      ),
    );
  }
}
