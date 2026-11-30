import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../shared/widgets/skeleton_loading/skeleton_loading.dart';
import '../category_sections/beauty_personal_care_section.dart';
import '../category_sections/data/shop_category.dart';
import '../category_sections/grocery_kitchen_section.dart';
import '../category_sections/snacks_drinks_section.dart';
import '../product_list/navigation_helper.dart';
import '../skeletons/shop_skeletons.dart';
import 'deal_of_day/deal_of_day_section.dart';
import 'promotional_slider/promotional_slider_section.dart';
import 'sections/deck_up_your_home_section.dart';
import 'sections/furnishing_dining_section.dart';
import 'sections/top_buys_section.dart';

/// Startup Screen entry point.
///
/// Figma root frame `3:13139` is 1080×3940.
/// Phase 1: `3:13140` — Furnishing and dining campaign (1080×1396).
/// Phase 2: `3:13408` — Top buys (1080×1350).
/// Phase 3: `3:13689` — Deck up your home for Diwali (1080×1194).
///
/// The Startup-only Deal of Day block, promotional slider and Home category
/// sections follow in that order.
class StartupScreen extends StatelessWidget {
  const StartupScreen({
    super.key,
    this.isInShell = false,
    this.isActive = true,
    this.onBack,
    this.activationToken = 0,
  });

  /// When true, AppShell owns the bottom navigation bar.
  final bool isInShell;

  /// IndexedStack visibility. Reactivation re-arms the skeleton gate only
  /// when [activationToken] also changed (explicit tab selection).
  final bool isActive;

  /// Incremented by AppShell on explicit bottom-tab selection so the gate
  /// can tell a tab tap from Back navigation.
  final int activationToken;

  /// Optional back callback, used when embedded in a shell to return home.
  final VoidCallback? onBack;

  static const double figmaWidth = 1080.0;

  /// `ShopBottomNavBar` Figma height (node 2:3) used by the shell overlay.
  static const double bottomNavFigmaHeight = 168.0;

  void _openCategory(BuildContext context, ShopCategory category) {
    openProductListScreen(
      context,
      categoryId: category.id,
      categoryName: category.name.replaceAll('\n', ' '),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: ScreenSkeletonGate(
        skeleton: StartupScreenSkeleton(isInShell: isInShell),
        isActive: isActive,
        activationToken: activationToken,
        child: Scaffold(
          // The shell bottom bar is a Stack overlay, not a Scaffold slot.
          // A transparent Scaffold lets the shell's white surface show
          // behind the Deal of Day "See all products" row instead of the
          // old cream fill; every other section paints its own background.
          backgroundColor: Colors.transparent,
          body: LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              final double scale = constraints.maxWidth / figmaWidth;
              // Reserve exactly the area covered by the shell bottom bar:
              // its 168px Figma row plus the Android bottom safe-area inset.
              final double bottomPadding =
                  MediaQuery.paddingOf(context).bottom +
                  (isInShell ? bottomNavFigmaHeight * scale : 0.0);
              return MediaQuery(
                data: MediaQuery.of(context).copyWith(
                  textScaler: TextScaler.noScaling,
                ),
                child: SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  padding: EdgeInsets.only(bottom: bottomPadding),
                  child: Column(
                    children: <Widget>[
                      RepaintBoundary(
                        child: FurnishingDiningSection(
                          scale: scale,
                          onBack: onBack,
                        ),
                      ),
                      RepaintBoundary(
                        child: TopBuysSection(
                          scale: scale,
                        ),
                      ),
                      const RepaintBoundary(
                        child: DealOfDaySection(),
                      ),
                      RepaintBoundary(
                        child: DeckUpYourHomeSection(
                          scale: scale,
                        ),
                      ),
                      const RepaintBoundary(
                        child: PromotionalSliderSection(),
                      ),
                      RepaintBoundary(
                        child: ColoredBox(
                          color: Colors.white,
                          child: GroceryKitchenSection(
                            onCategoryTap: (ShopCategory category) =>
                                _openCategory(context, category),
                          ),
                        ),
                      ),
                      RepaintBoundary(
                        child: ColoredBox(
                          color: Colors.white,
                          child: SnacksDrinksSection(
                            onCategoryTap: (ShopCategory category) =>
                                _openCategory(context, category),
                          ),
                        ),
                      ),
                      RepaintBoundary(
                        child: ColoredBox(
                          color: Colors.white,
                          child: BeautyPersonalCareSection(
                            onCategoryTap: (ShopCategory category) =>
                                _openCategory(context, category),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
