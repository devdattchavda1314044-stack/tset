import 'package:flutter/material.dart';

import 'blocks/banner_block.dart';
import 'blocks/banner_carousel_block.dart';
import 'blocks/cta_strip_block.dart';
import 'blocks/feature_grid_block.dart';
import 'blocks/product_feed_block.dart';
import 'blocks/product_list_block.dart';
import 'blocks/product_rail_block.dart';
import 'blocks/tab_strip_block.dart';
import 'blocks/tile_grid_block.dart';
import 'blocks/voucher_row_block.dart';
import '../home_config_defaults.dart';
import 'section_model.dart';
import 'section_renderer.dart';

/// The Shop home screen's body, as a catalogue
/// (12-sdui-generic-catalogue.md G4/§5).
///
/// Every band that used to be a hardcoded line in `screen.dart`'s `Column` is
/// registered here under a stable type key, and the body the app ships with is
/// a payload of generic blocks (see `HomeConfigDefaults`). The keys are the
/// contract with the panel — written out, never derived from class names.
///
/// **Every bespoke band is now retired.** All nineteen are tombstones and the
/// renderer below is the generic catalogue and nothing else, which is the
/// finished state of doc 12 step G for this screen: there is no longer any
/// part of the home body whose content lives in Dart rather than in a payload.
///
/// A retired key stays here only as a **tombstone**: it is not in [defaults],
/// has no builder, and is named in [retired]. So a payload that still names it
/// — every version published before the swap, including whatever sits in a
/// phone's disk cache — hits fail-soft rule 1 and is skipped while the rest of
/// the screen renders. `test/sdui_retired_type_test.dart` pins that.
///
/// The last to go was `home_zomato_vouchers`, into `voucher_row` (§5.9); see
/// [retiredZomatoVouchers] for why it took a block of its own.
///
/// **The header is not here.** `home_header` renders above this list and
/// outside it, permanently: `screen.dart` derives both sticky-scroll
/// thresholds from `HeaderSection.referenceHeight`, so a payload that hid or
/// moved the header would leave the pinned bar measuring against a header
/// that is not on screen. Its *content* is server-driven; its *placement* is
/// not negotiable.
class ShopHomeSections {
  const ShopHomeSections._();

  // ── Retired: replaced by a generic block. The key is kept only as a
  //    tombstone — see the class doc and [retired].

  /// Retired → `banner` (doc 12 G4, §8 step G). One bundled image, no layout.
  static const String retiredAdvertisement = 'home_advertisement';

  /// Retired → `tile_grid` (G4). Three uniform tiles.
  static const String retiredGiftingCorner = 'home_gifting_corner';

  /// Retired → `banner` (G4). A short artwork band.
  static const String retiredWeekendPartyBanner = 'home_weekend_party_banner';

  /// Retired → `cta_strip` (G4, §5.4). One outlined bar, no cards.
  static const String retiredBrowsePartyProducts = 'home_browse_party_products';

  /// Retired → `cta_strip` (G4, §5.4). The same bar pattern.
  static const String retiredBrowseFrequentPurchases =
      'home_browse_frequent_purchases';

  /// Retired → `tile_grid` (G4). Four uniform tiles.
  static const String retiredFestiveSeasonEssentials =
      'home_festive_season_essentials';

  /// Retired → `product_rail` (G4). A horizontal run of product cards.
  static const String retiredIceCreamRecommendations =
      'home_ice_cream_recommendations';

  /// Retired → `feature_grid` (§5.2). One hero tile plus a uniform remainder —
  /// the fixed composition a `tile_grid` cannot express without a per-item
  /// span.
  static const String retiredFestiveProducts = 'home_festive_products';

  /// Retired → `tab_strip` (§5.6). The composite owns the tabs and the rail
  /// together.
  static const String retiredPartyCollections = 'home_party_collections';

  /// Retired → `tab_strip` (§5.6). The carousel beneath the tabs; the
  /// composite owns both.
  static const String retiredPartyCarousel = 'home_party_carousel';

  /// Retired → `product_rail` (§5.7). Four image cards — a rail with the price
  /// fields blank, the `icon_row` precedent.
  static const String retiredFeaturedThisWeek = 'home_featured_this_week';

  /// Retired → `tile_grid`. A 4-column grid of image+label tiles (one block
  /// placed six times across the three categories and their encores).
  static const String retiredGroceryKitchen = 'home_grocery_kitchen';
  static const String retiredSnacksDrinks = 'home_snacks_drinks';
  static const String retiredBeautyPersonalCare = 'home_beauty_personal_care';
  static const String retiredGroceryKitchenEncore =
      'home_grocery_kitchen_encore';
  static const String retiredSnacksDrinksEncore = 'home_snacks_drinks_encore';
  static const String retiredBeautyPersonalCareEncore =
      'home_beauty_personal_care_encore';

  /// Retired → `product_rail` (§5.5). The cheapest retirement: the same block
  /// the original ice-cream band retired into, different config.
  static const String retiredIceCreamRecommendationsEncore =
      'home_ice_cream_recommendations_encore';

  /// Retired → `voucher_row` (§5.9). **The last bespoke band on this screen.**
  ///
  /// It was carried as live for three rounds, and the reason is recorded in
  /// §5.9: a voucher is a horizontal row with a chevron, and `tile_grid` is
  /// image-above-label while `cta_strip` is a single bar with no items. Both
  /// observations were right; the conclusion — leave it bespoke — is what
  /// changed. The answer was a block of its own, not a flag on an existing
  /// one, which is §9's test applied rather than worked around.
  static const String retiredZomatoVouchers = 'home_zomato_vouchers';

  // ── The generic catalogue. --------------------------------------------

  static const String banner = 'banner';
  static const String tileGrid = 'tile_grid';
  static const String productRail = 'product_rail';
  static const String ctaStrip = 'cta_strip';
  static const String featureGrid = 'feature_grid';
  static const String tabStrip = 'tab_strip';
  static const String voucherRow = 'voucher_row';
  static const String productFeed = 'product_feed';
  static const String productList = 'product_list';
  static const String bannerCarousel = 'banner_carousel';

  /// Every band that was real and is not any more, and what replaced it.
  ///
  /// The mirror of `SectionTypeRegistry::RETIRED` on the server. Two rules
  /// follow: a retired key must never be **reused** (an immutable published
  /// version still names it), and a retired key must stay **absent from the
  /// renderer** — which is what makes fail-soft rule 1 skip it.
  /// `test/sdui_retired_type_test.dart` pins both.
  static const Map<String, String> retired = <String, String>{
    retiredGiftingCorner: tileGrid,
    retiredAdvertisement: banner,
    retiredWeekendPartyBanner: banner,
    retiredFestiveSeasonEssentials: tileGrid,
    retiredIceCreamRecommendations: productRail,
    retiredBrowsePartyProducts: ctaStrip,
    retiredBrowseFrequentPurchases: ctaStrip,
    retiredFestiveProducts: featureGrid,
    retiredPartyCollections: tabStrip,
    retiredPartyCarousel: tabStrip,
    retiredFeaturedThisWeek: productRail,
    retiredGroceryKitchen: tileGrid,
    retiredSnacksDrinks: tileGrid,
    retiredBeautyPersonalCare: tileGrid,
    retiredGroceryKitchenEncore: tileGrid,
    retiredSnacksDrinksEncore: tileGrid,
    retiredBeautyPersonalCareEncore: tileGrid,
    retiredIceCreamRecommendationsEncore: productRail,
    retiredZomatoVouchers: voucherRow,
  };

  /// Every generic block this build can draw. A generic block's compiled-in
  /// instance is its entry in `HomeConfigDefaults.payload`, not a constant
  /// here — listed so a test can assert the catalogue and the renderer agree.
  static const List<String> genericBlocks = <String>[
    banner,
    tileGrid,
    productRail,
    ctaStrip,
    featureGrid,
    tabStrip,
    voucherRow,
    productFeed,
    productList,
    bannerCarousel,
  ];

  /// The compiled-in body, parsed from the bundled default payload
  /// (`HomeConfigDefaults.payload`) by the same parser a server response goes
  /// through — one rendering path, one description of the screen
  /// (12-sdui-generic-catalogue.md §2, H4 reframed). Derived rather than
  /// hand-maintained, so it cannot drift from the payload.
  static List<SectionModel> get defaults => HomeConfigDefaults.config.sections;

  /// Type -> widget for the Shop home body.
  ///
  /// **The generic catalogue, and nothing else.** Every entry is a block from
  /// `blocks/`, reusable across surfaces and configured entirely by the
  /// payload; no builder here reaches for a bespoke widget or a compiled-in
  /// constant.
  ///
  /// The `partyTabIndex` / `onPartyTabSelected` / `partyCarouselController`
  /// parameters are vestigial: the party pair retired into `tab_strip`, which
  /// owns its own selection, so nothing here reads them. They stay on the
  /// signature only so existing callers need not change; a later pass can drop
  /// them with the screen's party state.
  static SectionRenderer renderer({
    required int partyTabIndex,
    required ValueChanged<int> onPartyTabSelected,
    required ScrollController partyCarouselController,
    void Function(Map<String, Object?> action)? onBlockAction,
  }) {
    return SectionRenderer(<String, SectionWidgetBuilder>{
      banner: (_, SectionModel section) =>
          BannerBlock(section: section, onAction: onBlockAction),
      tileGrid: (_, SectionModel section) =>
          TileGridBlock(section: section, onAction: onBlockAction),
      productRail: (_, SectionModel section) =>
          ProductRailBlock(section: section, onAction: onBlockAction),
      ctaStrip: (_, SectionModel section) =>
          CtaStripBlock(section: section, onAction: onBlockAction),
      featureGrid: (_, SectionModel section) =>
          FeatureGridBlock(section: section, onAction: onBlockAction),
      tabStrip: (_, SectionModel section) =>
          TabStripBlock(section: section, onAction: onBlockAction),
      voucherRow: (_, SectionModel section) =>
          VoucherRowBlock(section: section, onAction: onBlockAction),
      productFeed: (_, SectionModel section) =>
          ProductFeedBlock(section: section, onAction: onBlockAction),
      productList: (_, SectionModel section) =>
          ProductListBlock(section: section, onAction: onBlockAction),
      bannerCarousel: (_, SectionModel section) =>
          BannerCarouselBlock(section: section, onAction: onBlockAction),
    });
  }
}
