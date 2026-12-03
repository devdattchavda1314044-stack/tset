import 'package:flutter/material.dart';

import 'christmas_category_tab.dart';
import 'christmas_category_tab_painter.dart';
import 'christmas_service_category.dart';
import 'christmas_services_style.dart';

/// Horizontally scrollable Christmas category menu.
///
/// All tabs are painted by a single [ChristmasCategoryStripPainter] on one
/// shared baseline. Neighbouring tabs touch at their flared feet, so the gold
/// outline and the unselected underline stay continuous. The selected tab is
/// filled with the content green and has no bottom border, making it merge with
/// the provider content below.
class ChristmasCategoryMenu extends StatefulWidget {
  const ChristmasCategoryMenu({
    super.key,
    required this.categories,
    required this.selectedIndex,
    required this.onCategorySelected,
    required this.scale,
  });

  final List<ChristmasServiceCategory> categories;
  final int selectedIndex;
  final ValueChanged<int> onCategorySelected;
  final double scale;

  @override
  State<ChristmasCategoryMenu> createState() => _ChristmasCategoryMenuState();
}

class _ChristmasCategoryMenuState extends State<ChristmasCategoryMenu> {
  final ScrollController _scrollController = ScrollController();
  double _viewportWidth = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _bringSelectedIntoView(animate: false);
    });
  }

  @override
  void didUpdateWidget(covariant ChristmasCategoryMenu oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedIndex != widget.selectedIndex ||
        oldWidget.scale != widget.scale) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _bringSelectedIntoView(animate: true);
      });
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _bringSelectedIntoView({required bool animate}) {
    if (!_scrollController.hasClients || _viewportWidth <= 0) {
      return;
    }

    final ScrollPosition position = _scrollController.position;
    final double tabWidth = ChristmasServicesStyle.tabWidth * widget.scale;
    final double itemCenter = (widget.selectedIndex + 0.5) * tabWidth;
    final double target = (itemCenter - _viewportWidth / 2).clamp(
      0.0,
      position.maxScrollExtent,
    );

    if ((target - position.pixels).abs() < 1) {
      return;
    }

    if (animate) {
      position.animateTo(
        target,
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOutCubic,
      );
    } else {
      position.jumpTo(target);
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        if (_viewportWidth != constraints.maxWidth) {
          _viewportWidth = constraints.maxWidth;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            _bringSelectedIntoView(animate: false);
          });
        }

        final double scale = widget.scale;
        final double tabWidth = ChristmasServicesStyle.tabWidth * scale;
        final double menuHeight = ChristmasServicesStyle.menuHeight * scale;
        final double totalWidth = tabWidth * widget.categories.length;

        return SizedBox(
          width: constraints.maxWidth,
          height: menuHeight,
          child: Stack(
            children: <Widget>[
              const Positioned.fill(
                child: ColoredBox(color: ChristmasServicesStyle.tabBackdrop),
              ),
              Positioned.fill(
                child: SingleChildScrollView(
                  controller: _scrollController,
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  child: SizedBox(
                    width: totalWidth,
                    height: menuHeight,
                    child: Stack(
                      children: <Widget>[
                        Positioned.fill(
                          child: CustomPaint(
                            painter: ChristmasCategoryStripPainter(
                              tabCount: widget.categories.length,
                              selectedIndex: widget.selectedIndex,
                              tabWidth: tabWidth,
                              menuHeight: menuHeight,
                              scale: scale,
                              borderWidth:
                                  ChristmasServicesStyle.tabBorderWidth * scale,
                            ),
                          ),
                        ),
                        Row(
                          children: <Widget>[
                            for (
                              int index = 0;
                              index < widget.categories.length;
                              index++
                            )
                              SizedBox(
                                width: tabWidth,
                                height: menuHeight,
                                child: GestureDetector(
                                  onTap: () => widget.onCategorySelected(index),
                                  behavior: HitTestBehavior.opaque,
                                  child: Align(
                                    alignment: Alignment.bottomCenter,
                                    child: ChristmasCategoryTab(
                                      category: widget.categories[index],
                                      selected: index == widget.selectedIndex,
                                      scale: scale,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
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
