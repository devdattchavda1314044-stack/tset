import 'package:flutter/material.dart';

import '../app_shell.dart';
import '../shared/widgets/skeleton_loading/skeleton_loading.dart';
import 'skeletons/shop_skeletons.dart';
import 'header/header_section.dart';
import 'shots/models/story_model.dart';
import 'shots/stories/stories_section.dart';
import 'shots/story_viewer/story_viewer_screen.dart';
import 'top_buys/top_buys.dart';
import 'upcoming_events/upcoming_events_section.dart';
import 'widgets/bottom_navigation_bar/bottom_navigation_bar.dart';
import 'widgets/sticky_search_bar/sticky_search_category_bar.dart';
import 'curated_gift_boxes/curated_gift_boxes_section.dart';

/// Sub Home Screen for category-specific views (Party, Electronics, Beauty, Gifting, Decor).
///
/// Displays the existing HeaderSection with category navigation and the Top buys section.
/// Maintains the same sticky search + category behavior as the main Shop screen.
class SubHomeScreen extends StatefulWidget {
  const SubHomeScreen({
    super.key,
    required this.category,
  });

  final String category;

  @override
  State<SubHomeScreen> createState() => _SubHomeScreenState();
}

class _SubHomeScreenState extends State<SubHomeScreen> {
  final ValueNotifier<bool> _stickyActive = ValueNotifier<bool>(false);
  double _stickyThreshold = HeaderSection.searchFieldTop;

  bool _handleScrollNotification(ScrollNotification notification) {
    if (notification.depth != 0) {
      return false;
    }
    final bool active = notification.metrics.pixels >= _stickyThreshold;
    if (active != _stickyActive.value) {
      _stickyActive.value = active;
    }
    return false;
  }

  void _openStoryViewer(StoryModel story) {
    final BottomNavVisibility? nav = BottomNavVisibility.maybeOf(context);
    nav?.hide();
    Navigator.of(context, rootNavigator: true)
        .push<void>(
          MaterialPageRoute<void>(
            builder: (BuildContext context) => StoryViewerScreen(
              initialStoryUsername: story.username,
              initialSlideIndex: 0,
            ),
          ),
        )
        .whenComplete(() {
      nav?.show();
    });
  }

  void _onCategoryTap(String categoryLabel) {
    if (categoryLabel == 'All') {
      Navigator.of(context).pop();
    } else if (categoryLabel != widget.category) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => SubHomeScreen(category: categoryLabel),
        ),
      );
    }
  }

  @override
  void dispose() {
    _stickyActive.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScreenSkeletonGate(
      skeleton: const SubHomeSkeleton(),
      child: Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: const ShopBottomNavBar(),
      body: NotificationListener<ScrollNotification>(
        onNotification: _handleScrollNotification,
        child: LayoutBuilder(
          builder: (context, constraints) {
            if (!constraints.maxWidth.isFinite || constraints.maxWidth <= 0) {
              return const SizedBox.shrink();
            }
            final double scale =
                HeaderSection.scaleForWidth(constraints.maxWidth);
            _stickyThreshold = HeaderSection.searchFieldTop * scale -
                (MediaQuery.paddingOf(context).top +
                    StickySearchCategoryBar.statusBarGap);
            return Stack(
              children: [
                Positioned.fill(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        RepaintBoundary(
                          child: ValueListenableBuilder<bool>(
                            valueListenable: _stickyActive,
                            builder: (
                              BuildContext context,
                              bool stickyActive,
                              Widget? child,
                            ) {
                              return HeaderSection(
                                hideSearchAndCategories: stickyActive,
                                selectedCategory: widget.category,
                                onCategoryTap: _onCategoryTap,
                              );
                            },
                          ),
                        ),
                        RepaintBoundary(
                          child: StoriesSection(
                            showFilter: false,
                            textColor: const Color(0xFF333333),
                            onStoryTap: _openStoryViewer,
                          ),
                        ),
                        const RepaintBoundary(
                          child: TopBuysSection(),
                        ),
                        const RepaintBoundary(
                          child: UpcomingEventsSection(),
                        ),
                        const RepaintBoundary(
                          child: CuratedGiftBoxesSection(),
                        ),
                        // ── Bottom clearance ────────────────────────
                        // 250 logical px of actual scrollable empty space
                        // immediately after the final "Gift them a curated
                        // box of indulgence" section (whose last product
                        // card is the ₹119 Baker's Dozen card).
                        SizedBox(
                          height: 250.0 +
                              MediaQuery.paddingOf(context).bottom,
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: ValueListenableBuilder<bool>(
                    valueListenable: _stickyActive,
                    builder: (
                      BuildContext context,
                      bool stickyActive,
                      Widget? child,
                    ) {
                      return Offstage(
                        offstage: !stickyActive,
                        child: StickySearchCategoryBar(
                          selectedCategory: widget.category,
                          onCategoryTap: _onCategoryTap,
                          animatePlaceholder: stickyActive,
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
      ),
    );
  }
}
