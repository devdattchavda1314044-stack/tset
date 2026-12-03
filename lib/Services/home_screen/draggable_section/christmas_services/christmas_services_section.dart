import 'package:flutter/material.dart';

import 'christmas_banner.dart';
import 'christmas_category_menu.dart';
import 'christmas_see_all_button.dart';
import 'christmas_service_category.dart';
import 'christmas_services_carousel.dart';
import 'christmas_services_data.dart';
import 'christmas_services_style.dart';

/// Dynamic Christmas Services section inside the Services draggable sheet.
///
/// The section is intentionally self-contained: the banner, curved category
/// menu, animated category content, provider carousel and see-all row all live
/// here. Category and provider records stay in [ChristmasServicesData] so the
/// UI can later be fed by an API or database without a rewrite.
class ChristmasServicesSection extends StatefulWidget {
  const ChristmasServicesSection({super.key});

  @override
  State<ChristmasServicesSection> createState() =>
      _ChristmasServicesSectionState();
}

class _ChristmasServicesSectionState extends State<ChristmasServicesSection> {
  int _selectedIndex = 0;

  void _onCategorySelected(int index) {
    if (index == _selectedIndex) {
      return;
    }
    setState(() => _selectedIndex = index);
  }

  void _showSampleMessage(String message) {
    final ScaffoldMessengerState? messenger = ScaffoldMessenger.maybeOf(
      context,
    );
    if (messenger == null) {
      return;
    }
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(milliseconds: 1800),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width =
            constraints.maxWidth.isFinite && constraints.maxWidth > 0
            ? constraints.maxWidth
            : ChristmasServicesStyle.referenceWidth;
        final double scale = width / ChristmasServicesStyle.referenceWidth;
        final double cardScale = ChristmasServicesStyle.cardScaleFor(
          width,
          scale,
        );
        final ChristmasServiceCategory category =
            ChristmasServicesData.categories[_selectedIndex];

        return MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.noScaling),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              SizedBox(height: ChristmasServicesStyle.sectionTopGap * scale),
              const ChristmasBanner(),
              ChristmasCategoryMenu(
                categories: ChristmasServicesData.categories,
                selectedIndex: _selectedIndex,
                onCategorySelected: _onCategorySelected,
                scale: scale,
              ),
              ColoredBox(
                color: ChristmasServicesStyle.contentBackground,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    SizedBox(
                      height: ChristmasServicesStyle.contentTopGap * scale,
                    ),
                    SizedBox(
                      height: ChristmasServicesStyle.carouselHeightFor(
                        cardScale,
                        scale,
                      ),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 240),
                        switchInCurve: Curves.easeOutCubic,
                        switchOutCurve: Curves.easeInCubic,
                        layoutBuilder:
                            (
                              Widget? currentChild,
                              List<Widget> previousChildren,
                            ) {
                              return Stack(
                                fit: StackFit.expand,
                                children: <Widget>[
                                  for (final Widget child in previousChildren)
                                    IgnorePointer(child: child),
                                  ?currentChild,
                                ],
                              );
                            },
                        transitionBuilder:
                            (Widget child, Animation<double> animation) {
                              return FadeTransition(
                                opacity: animation,
                                child: SlideTransition(
                                  position:
                                      Tween<Offset>(
                                        begin: const Offset(0, 0.015),
                                        end: Offset.zero,
                                      ).animate(
                                        CurvedAnimation(
                                          parent: animation,
                                          curve: Curves.easeOutCubic,
                                        ),
                                      ),
                                  child: child,
                                ),
                              );
                            },
                        child: ChristmasServicesCarousel(
                          key: ValueKey<String>(category.id),
                          providers: ChristmasServicesData.providersFor(
                            category.id,
                          ),
                          scale: scale,
                        ),
                      ),
                    ),
                    ChristmasSeeAllButton(
                      scale: scale,
                      previewAssets: ChristmasServicesData.seeAllPreviewAssets,
                      onTap: () => _showSampleMessage(
                        'Sample data. A full services list can be connected later.',
                      ),
                    ),
                    SizedBox(
                      height: ChristmasServicesStyle.seeAllBottomGap * scale,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12 * scale),
                      child: Text(
                        'Sample providers, prices, ratings and availability are for preview only.',
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 7.1 * scale,
                          height: 1.3,
                          fontWeight: FontWeight.w400,
                          color: ChristmasServicesStyle.sampleNote,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: ChristmasServicesStyle.contentBottomGap * scale,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
