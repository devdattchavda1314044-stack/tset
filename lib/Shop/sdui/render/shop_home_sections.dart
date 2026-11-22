import 'package:flutter/material.dart';

import '../../category_section_duplicates/duplicate_beauty_personal_care_section.dart';
import '../../category_section_duplicates/duplicate_grocery_kitchen_section.dart';
import '../../category_section_duplicates/duplicate_snacks_drinks_section.dart';
import '../../category_sections/beauty_personal_care_section.dart';
import '../../category_sections/grocery_kitchen_section.dart';
import '../../category_sections/snacks_drinks_section.dart';
import '../../featured_this_week/featured_this_week_section.dart';
import '../../festive/products/festive_products_section.dart';
import '../../recommendation_duplicates/duplicate_ice_cream_recommendation_section.dart';
import '../../vouchers/zomato_vouchers_section.dart';
import '../../weekend_party_deals/party_collections_section.dart';
import '../../weekend_party_deals/party_product_carousel.dart';
import '../../weekend_party_deals/party_product_groups.dart';
import 'blocks/banner_block.dart';
import 'blocks/cta_strip_block.dart';
import 'blocks/product_rail_block.dart';
import 'blocks/tile_grid_block.dart';
import 'section_model.dart';
import 'section_renderer.dart';

/// The Shop home screen's body, as a catalogue.
///
/// Every band that used to be a hardcoded line in `screen.dart`'s `Column` is
/// registered here under a stable type key. Two things come out of that:
///
/// * [defaults] is the compiled-in fallback — the same bands, in the same
///   order, for when there is no payload at all (tier 3 of
///   `HomeConfigRepository`). It is pure data and declares no styling.
/// * [renderer] is the type -> widget map. A payload naming these keys in a
///   different order renders in that order; a payload omitting one hides it.
///
/// These are the bespoke types of 12-sdui-generic-catalogue.md G4, kept
/// working through the transition and retired block by block as the generic
/// catalogue (§5) replaces them. The keys are the contract with the panel, so
/// they are written out rather than derived from class names — renaming a
/// Dart class must not silently repoint a published payload.
///
/// **The header is not here.** `home_header` renders above this list and
/// outside it, permanently: `screen.dart` derives both sticky-scroll
/// thresholds from `HeaderSection.referenceHeight`, so a payload that hid or
/// moved the header would leave the pinned bar measuring against a header
/// that is not on screen. Its *content* is server-driven as before; its
/// *placement* is not negotiable.
class ShopHomeSections {
  const ShopHomeSections._();

  /// **Retired.** Replaced by `banner` (doc 12 G4, §8 step G).
  ///
  /// The cleanest fit in the catalogue: the band was a single bundled image
  /// with no layout of its own, which is exactly what a banner is.
  static const String retiredAdvertisement = 'home_advertisement';
  static const String festiveProducts = 'home_festive_products';
  /// **Retired.** `home_gifting_corner` was the first bespoke band replaced by
  /// a generic block (doc 12 G4, step G): a `tile_grid` of three tiles now
  /// does its job, configured from the panel.
  ///
  /// The key is kept, and only the key. It is not in [defaults] and has no
  /// builder, so a payload that still names it — every version published
  /// before the swap, including whatever sits in a phone's disk cache — hits
  /// fail-soft rule 1 and is skipped with one log line while the rest of the
  /// screen renders. That is the whole safety argument for retiring anything,
  /// and `test/sdui_retired_type_test.dart` pins it.
  ///
  /// It stays listed so the next person to read this file learns the key is
  /// taken and why, rather than reintroducing it.
  static const String retiredGiftingCorner = 'home_gifting_corner';
  static const String zomatoVouchers = 'home_zomato_vouchers';
  /// **Retired.** Replaced by `banner` (doc 12 G4, §8 step G).
  ///
  /// A short artwork band. The original composited four PNGs — two ornamental
  /// borders and two illustrations — at `scale = width / 400`; the replacement
  /// takes one piece of artwork, so the panel needs a flattened asset to match
  /// it exactly. Structurally it was always one band of art across the width.
  static const String retiredWeekendPartyBanner = 'home_weekend_party_banner';
  static const String partyCollections = 'home_party_collections';
  static const String partyCarousel = 'home_party_carousel';
  /// **Retired.** Replaced by `cta_strip` (doc 12 G4, §8 step G, §5.4).
  ///
  /// One outlined bar: assortment image, "See all products", chevron. The §5
  /// table filed it under `product_rail`; §5.4 corrected that — it has no
  /// cards and nothing to scroll.
  static const String retiredBrowsePartyProducts = 'home_browse_party_products';
  /// **Retired.** Replaced by `cta_strip` (doc 12 G4, §8 step G, §5.4).
  ///
  /// The same widget pattern as the party-products bar, and the band whose
  /// mis-classification in the §5 table is what surfaced `cta_strip` as the
  /// cheapest remaining block.
  static const String retiredBrowseFrequentPurchases = 'home_browse_frequent_purchases';
  static const String featuredThisWeek = 'home_featured_this_week';
  /// **Retired.** Replaced by `tile_grid` (doc 12 G4, §8 step G).
  ///
  /// Four uniform tiles across — a `tile_grid` with `columns: 4` and nothing
  /// else to say about it.
  static const String retiredFestiveSeasonEssentials = 'home_festive_season_essentials';
  static const String groceryKitchen = 'home_grocery_kitchen';
  static const String snacksDrinks = 'home_snacks_drinks';
  static const String beautyPersonalCare = 'home_beauty_personal_care';
  /// **Retired.** Replaced by `product_rail` (doc 12 G4, §8 step G).
  ///
  /// A horizontal run of product cards with unit and price — a `product_rail`
  /// exactly. Note `home_ice_cream_recommendations_encore` is a *different*
  /// widget (`DuplicateIceCreamRecommendationSection`) and is still live; it is
  /// the obvious next retirement and needs no new block.
  static const String retiredIceCreamRecommendations = 'home_ice_cream_recommendations';
  static const String groceryKitchenEncore = 'home_grocery_kitchen_encore';
  static const String snacksDrinksEncore = 'home_snacks_drinks_encore';
  static const String beautyPersonalCareEncore =
      'home_beauty_personal_care_encore';
  static const String iceCreamRecommendationsEncore =
      'home_ice_cream_recommendations_encore';

  /// The first generic catalogue block (doc 12 step E).
  ///
  /// Not in [defaults]: a generic block has no compiled-in instance, because
  /// its content comes from the panel. It appears on screen when an editor
  /// places one and publishes, and it may appear many times.
  static const String banner = 'banner';

  /// A grid of tiles. Replaces festive products, the gifting corner and
  /// festive season essentials — three bands that differ only in how many
  /// tiles sit across.
  static const String tileGrid = 'tile_grid';

  /// A horizontal run of product cards. Replaces the party carousel, the
  /// ice-cream recommendations and the frequently-bought band.
  static const String productRail = 'product_rail';

  /// One tappable bar: artwork, a label, somewhere to go. Replaces the two
  /// "See all products" bands, which the §5 table had mis-filed as rails.
  static const String ctaStrip = 'cta_strip';

  /// Every band that was real and is not any more, and what replaced it.
  ///
  /// The mirror of `SectionTypeRegistry::RETIRED` on the server, and the
  /// reason the tombstone constants above are kept rather than deleted.
  ///
  /// Two rules follow from it. A retired key must never be **reused** for
  /// something else: `surface_versions` rows are immutable and a phone's disk
  /// cache can replay one months later, so repointing a key would make an old
  /// payload render the wrong block — worse than rendering nothing. And a
  /// retired key must stay **absent from the renderer**, which is what makes
  /// fail-soft rule 1 skip it. `test/sdui_retired_type_test.dart` pins both.
  static const Map<String, String> retired = <String, String>{
    retiredGiftingCorner: tileGrid,
    retiredAdvertisement: banner,
    retiredWeekendPartyBanner: banner,
    retiredFestiveSeasonEssentials: tileGrid,
    retiredIceCreamRecommendations: productRail,
    retiredBrowsePartyProducts: ctaStrip,
    retiredBrowseFrequentPurchases: ctaStrip,
  };

  /// Every generic block this build can draw.
  ///
  /// Not in [defaults] — a generic block has no compiled-in instance, because
  /// its content comes from the panel. Listed so a test can assert that the
  /// catalogue and the renderer agree without restating the set.
  static const List<String> genericBlocks = <String>[
    banner,
    tileGrid,
    productRail,
    ctaStrip,
  ];

  /// The body the app ships with, in the order it has always rendered.
  ///
  /// This is the third tier: with no network and no cache, these are the
  /// blocks that paint. The second occurrence of the category bands is
  /// deliberate — the screen really does repeat them, and the `_encore` keys
  /// keep the two occurrences separately addressable so the panel can move or
  /// hide one without touching the other.
  static const List<SectionModel> defaults = <SectionModel>[
    SectionModel(uid: 'default_festive_products', type: festiveProducts),
    SectionModel(uid: 'default_zomato_vouchers', type: zomatoVouchers),
    SectionModel(uid: 'default_party_collections', type: partyCollections),
    SectionModel(uid: 'default_party_carousel', type: partyCarousel),
    SectionModel(uid: 'default_featured_this_week', type: featuredThisWeek),
    SectionModel(uid: 'default_grocery_kitchen', type: groceryKitchen),
    SectionModel(uid: 'default_snacks_drinks', type: snacksDrinks),
    SectionModel(
      uid: 'default_beauty_personal_care',
      type: beautyPersonalCare,
    ),
    SectionModel(
      uid: 'default_grocery_kitchen_encore',
      type: groceryKitchenEncore,
    ),
    SectionModel(
      uid: 'default_snacks_drinks_encore',
      type: snacksDrinksEncore,
    ),
    SectionModel(
      uid: 'default_beauty_personal_care_encore',
      type: beautyPersonalCareEncore,
    ),
    SectionModel(
      uid: 'default_ice_cream_recommendations_encore',
      type: iceCreamRecommendationsEncore,
    ),
  ];

  /// Type -> widget for the Shop home body.
  ///
  /// The four stateful bands need the screen's own state, so they are passed
  /// in rather than reached for: the renderer stays a pure map and the screen
  /// keeps owning its scroll controllers and selected tab.
  ///
  /// Every builder returns the same `const` instance the hardcoded `Column`
  /// used to hold, so an unstyled default render is identical to what shipped
  /// — same widgets, same identity, same geometry.
  static SectionRenderer renderer({
    required int partyTabIndex,
    required ValueChanged<int> onPartyTabSelected,
    required ScrollController partyCarouselController,
    void Function(Map<String, Object?> action)? onBlockAction,
  }) {
    return SectionRenderer(<String, SectionWidgetBuilder>{
      // The generic catalogue. Unlike the bands below, these read their
      // content from the payload, so the model is passed through rather than
      // ignored — and each can appear more than once with a different style
      // and different items every time.
      banner: (_, SectionModel section) => BannerBlock(
            section: section,
            onAction: onBlockAction,
          ),
      tileGrid: (_, SectionModel section) => TileGridBlock(
            section: section,
            onAction: onBlockAction,
          ),
      productRail: (_, SectionModel section) => ProductRailBlock(
            section: section,
            onAction: onBlockAction,
          ),
      ctaStrip: (_, SectionModel section) => CtaStripBlock(
            section: section,
            onAction: onBlockAction,
          ),
      festiveProducts: (_, _) => const FestiveProductsSection(),
      zomatoVouchers: (_, _) => const ZomatoVouchersSection(),
      partyCollections: (_, _) => PartyCollectionsSection(
            initialIndex: partyTabIndex,
            onTabSelected: onPartyTabSelected,
          ),
      partyCarousel: (_, _) => PartyProductCarousel(
            products: PartyProductGroups.forIndex(partyTabIndex),
            scrollController: partyCarouselController,
          ),
      featuredThisWeek: (_, _) => const FeaturedThisWeekSection(),
      groceryKitchen: (_, _) => const GroceryKitchenSection(),
      snacksDrinks: (_, _) => const SnacksDrinksSection(),
      beautyPersonalCare: (_, _) => const BeautyPersonalCareSection(),
      groceryKitchenEncore: (_, _) => const DuplicateGroceryKitchenSection(),
      snacksDrinksEncore: (_, _) => const DuplicateSnacksDrinksSection(),
      beautyPersonalCareEncore: (_, _) =>
          const DuplicateBeautyPersonalCareSection(),
      iceCreamRecommendationsEncore: (_, _) =>
          const DuplicateIceCreamRecommendationSection(),
    });
  }
}
