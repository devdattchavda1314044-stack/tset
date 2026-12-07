import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../Shop/profile/profile_screen.dart';
import '../../Shop/search/search_modal_screen.dart';
import '../bottom_nav_bar/services_bottom_nav_bar.dart';
import 'draggable_section/cover_banner/services_winter_sale_banner.dart';
import 'draggable_section/services_draggable_controller.dart';
import 'draggable_section/services_draggable_section.dart';
import 'header/services_header_section.dart';
import 'gifting_corner/services_gifting_corner_section.dart';

/// Root screen for the Services module.
///
/// The screen is intentionally thin: every section lives in its own file
/// under `home_screen/` and is composed here. New sections can be added to
/// the column without changing the navigation shell or the bottom bar.
class ServicesHomeScreen extends StatefulWidget {
  const ServicesHomeScreen({super.key});

  @override
  State<ServicesHomeScreen> createState() => _ServicesHomeScreenState();
}

class _ServicesHomeScreenState extends State<ServicesHomeScreen> {
  /// Matches the deep-blue Services header: the transparent status bar sits
  /// over `#00439C`, so light glyphs keep the system icons legible.
  static const SystemUiOverlayStyle _servicesOverlayStyle =
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      );

  /// Gap between the bottom of the Gifting Corner section and the sheet top.
  static const double _sheetGap = 5;

  /// The Services bar keeps the same tab list as the Shop bar. Destinations
  /// for the first five tabs will be wired as the Services module grows, so
  /// for now selection is visual-only and mirrors the Shop implementation.
  int _selectedTabIndex = 0;

  late final ServicesDraggableController _sheetController =
      ServicesDraggableController();
  final ScrollController _pageScrollController = ScrollController();

  /// Host for the video banner, category grid and sheet. The header is kept
  /// outside this host so it stays fixed and the sheet can never cover it.
  final GlobalKey _sheetHostKey = GlobalKey();

  /// Measured Gifting Corner section used to derive the sheet's resting
  /// position. The sheet rests just below this section's bottom edge.
  final GlobalKey _giftingKey = GlobalKey();
  final ValueNotifier<double?> _giftingBottom = ValueNotifier<double?>(null);

  bool _measureScheduled = false;
  double? _lastPagePixels;

  @override
  void initState() {
    super.initState();
    _scheduleMeasure();
  }

  @override
  void dispose() {
    _sheetController.dispose();
    _pageScrollController.dispose();
    _giftingBottom.dispose();
    super.dispose();
  }

  /// Measures the Gifting Corner section after layout and publishes its bottom
  /// edge in the sheet host's coordinate space. The sheet rebuilds by itself
  /// when this value changes, so the header and page are not rebuilt during
  /// any layout animation.
  void _scheduleMeasure() {
    if (_measureScheduled || !mounted) return;
    _measureScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _measureScheduled = false;
      _measureGiftingBottom();
    });
  }

  void _measureGiftingBottom() {
    if (!mounted) return;

    final RenderBox? host =
        _sheetHostKey.currentContext?.findRenderObject() as RenderBox?;
    final RenderBox? gifting =
        _giftingKey.currentContext?.findRenderObject() as RenderBox?;

    if (host == null || gifting == null || !host.hasSize || !gifting.hasSize) {
      _scheduleMeasure();
      return;
    }

    final double bottom = gifting
        .localToGlobal(Offset(0, gifting.size.height), ancestor: host)
        .dy;
    final double clamped = bottom.clamp(0.0, host.size.height);

    if (_giftingBottom.value == null ||
        (_giftingBottom.value! - clamped).abs() > 0.5) {
      _giftingBottom.value = clamped;
    }
  }

  /// Maps upward scrolling of the page behind the sheet into sheet expansion.
  /// The sheet itself is a sibling in the Stack, so its own notifications do
  /// not reach this listener.
  bool _onPageScroll(ScrollNotification notification) {
    if (notification.depth != 0) return false;

    // With the category grid on screen the page is usually shorter than the
    // viewport, so upward drags arrive as overscroll. Mapping those 1:1 keeps
    // the "scroll up to expand" gesture intact.
    if (notification is OverscrollNotification) {
      final double overscroll = notification.overscroll;
      if (overscroll != 0) {
        _sheetController.nudgeByPixels(overscroll);
      }
      return false;
    }

    if (notification is ScrollUpdateNotification) {
      // The header is fixed, but the Gifting Corner section can move inside
      // the page viewport when a short window allows the page to scroll.
      _scheduleMeasure();

      final double pixels = notification.metrics.pixels;
      if (_lastPagePixels != null) {
        final double extent = notification.metrics.maxScrollExtent;
        if (extent > 0) {
          _sheetController.nudgeByFraction(
            (pixels - _lastPagePixels!) / extent,
          );
        }
      }
      _lastPagePixels = pixels;
    }
    return false;
  }

  void _onTabChanged(int index) {
    if (_selectedTabIndex == index) return;
    setState(() {
      _selectedTabIndex = index;
    });
  }

  void _openProfile(BuildContext context) {
    Navigator.of(context, rootNavigator: true).push<void>(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => const ProfileScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: _servicesOverlayStyle,
      child: Scaffold(
        backgroundColor: const Color(0xFFFFFFFF),
        extendBody: true,
        body: ColoredBox(
          color: const Color(0xFFFFFFFF),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              ServicesHeaderSection(
                hideCategoryNavigation: true,
                onSearchTap: () => SearchModalScreen.open(context),
                onProfileTap: () => _openProfile(context),
              ),
              Expanded(
                child: LayoutBuilder(
                  builder: (BuildContext context, BoxConstraints constraints) {
                    final double viewportHeight = constraints.maxHeight;

                    return Stack(
                      key: _sheetHostKey,
                      children: <Widget>[
                        // Pure-white page surface behind the video, category grid,
                        // slider, and sheet. The floating bar stays transparent
                        // in its own widget.
                        const Positioned.fill(
                          child: ColoredBox(color: Color(0xFFFFFFFF)),
                        ),
                        Positioned.fill(
                          child:
                              NotificationListener<
                                SizeChangedLayoutNotification
                              >(
                                onNotification:
                                    (
                                      SizeChangedLayoutNotification
                                      notification,
                                    ) {
                                      // Fires while the Gifting Corner section
                                      // resizes, keeping the resting sheet aligned.
                                      _scheduleMeasure();
                                      return false;
                                    },
                                child: NotificationListener<ScrollNotification>(
                                  onNotification: _onPageScroll,
                                  child: ColoredBox(
                                    color: const Color(0xFFFFFFFF),
                                    child: SingleChildScrollView(
                                      controller: _pageScrollController,
                                      physics:
                                          const AlwaysScrollableScrollPhysics(
                                            parent: ClampingScrollPhysics(),
                                          ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.stretch,
                                        children: <Widget>[
                                          const ServicesWinterSaleBanner(),
                                          SizeChangedLayoutNotifier(
                                            child: RepaintBoundary(
                                              child:
                                                  ServicesGiftingCornerSection(
                                                    key: _giftingKey,
                                                  ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                        ),
                        Positioned.fill(
                          child: ValueListenableBuilder<double?>(
                            valueListenable: _giftingBottom,
                            builder:
                                (
                                  BuildContext context,
                                  double? giftingBottom,
                                  Widget? child,
                                ) {
                                  if (giftingBottom == null ||
                                      viewportHeight <= 0) {
                                    // The sheet is created only after its measured
                                    // resting position is known, so it never starts
                                    // at a hardcoded fraction and then jumps.
                                    return const IgnorePointer(
                                      child: SizedBox.expand(),
                                    );
                                  }

                                  final double sheetTop =
                                      (giftingBottom + _sheetGap).clamp(
                                        0.0,
                                        viewportHeight,
                                      );
                                  final double restingFraction =
                                      ((viewportHeight - sheetTop) /
                                              viewportHeight)
                                          .clamp(0.05, 1.0);

                                  _sheetController.updateBounds(
                                    minSize: restingFraction,
                                    initialSize: restingFraction,
                                    maxSize: 1.0,
                                    viewportHeight: viewportHeight,
                                  );

                                  return ServicesDraggableSection(
                                    controller: _sheetController,
                                  );
                                },
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: ServicesBottomNavBar(
          currentIndex: _selectedTabIndex,
          onTabChanged: _onTabChanged,
        ),
      ),
    );
  }
}
