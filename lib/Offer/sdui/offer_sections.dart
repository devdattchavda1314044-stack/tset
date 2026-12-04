import '../../Shop/sdui/render/blocks/banner_block.dart';
import '../../Shop/sdui/render/blocks/banner_carousel_block.dart';
import '../../Shop/sdui/render/blocks/cta_strip_block.dart';
import '../../Shop/sdui/render/blocks/product_feed_block.dart';
import '../../Shop/sdui/render/blocks/product_list_block.dart';
import '../../Shop/sdui/render/blocks/product_rail_block.dart';
import '../../Shop/sdui/render/blocks/tile_grid_block.dart';
import '../../Shop/sdui/render/section_model.dart';
import '../../Shop/sdui/render/section_renderer.dart';
import '../models/offer_product.dart';
import '../widgets/festive_hero_section.dart';
import '../widgets/product_grid_section.dart';

/// The Shop offers screen's body, as a catalogue
/// (12-sdui-generic-catalogue.md §8 step F — surfaces beyond the home screen,
/// one at a time, **reusing blocks**).
///
/// The mirror of `ShopHomeSections`, and deliberately a far shorter file,
/// which is the finding this round was for: the home screen needed nineteen
/// bespoke types registered to become orderable, and this surface needs
/// **two**. Everything else it can draw comes from the generic catalogue it
/// shares with the home screen — same four blocks, same renderer, same style
/// tokens, no new type and no new flag.
///
/// ## What the two bespoke types are, and why they stay
///
/// [festiveHero] and [productGrid] are the screen's existing compiled-in
/// content, registered under stable keys so they can be ordered and hidden
/// from the panel exactly as the home screen's bands can (doc 12 G4). They are
/// also [defaults] — the third tier, so the offers screen renders completely
/// with no network and no cache, which is what the home screen has always done
/// and what H4 requires.
///
/// They are **not** retired into generic blocks this round, and the reason is
/// worth recording rather than leaving to be inferred: both scale every
/// constant by `width / 1080`, which is the `_DesignScale` trap doc 12 §10.3
/// names. A `tile_grid` reflows and a `banner` takes a token aspect, so
/// replacing them is a visible change to a screen nobody has redesigned yet —
/// G2's argument, and the same reason the home screen's category bands are
/// still bespoke.
class OfferSections {
  const OfferSections._();

  /// The festive hero banner at the top of the offers body.
  ///
  /// Shaped like a `banner` — one piece of artwork across the width with copy
  /// over it — which makes it the obvious first retirement when this screen is
  /// redesigned. Not now: see the class note on `/1080`.
  static const String festiveHero = 'offers_festive_hero';

  /// The 2×2 product grid below it.
  static const String productGrid = 'offers_product_grid';

  /// Every generic block this surface can draw.
  ///
  /// Shared with the home screen, from the same files. Listed so a test
  /// can assert the catalogue is genuinely *shared* rather than re-registered:
  /// if this surface needed its own copy of a block, the catalogue would not
  /// be a catalogue.
  static const List<String> genericBlocks = <String>[
    'banner',
    'tile_grid',
    'product_rail',
    'cta_strip',
    'product_feed',
    'product_list',
    'banner_carousel',
  ];

  /// The body the app ships with, in the order it has always rendered.
  ///
  /// Tier 3: with no network and no cache, these are the blocks that paint.
  /// The hero then the grid, which is what `offer_screen.dart`'s inner
  /// `Column` held literally before this round.
  static const List<SectionModel> defaults = <SectionModel>[
    SectionModel(uid: 'default_offers_festive_hero', type: festiveHero),
    SectionModel(uid: 'default_offers_product_grid', type: productGrid),
  ];

  /// Type -> widget for the offers body.
  ///
  /// The two bespoke bands need the screen's own callbacks — a product tap
  /// opens a product — so they are passed in rather than reached for, exactly
  /// as the home screen's stateful bands are. The renderer stays a pure map.
  static SectionRenderer renderer({
    void Function(OfferProduct product)? onProductTap,
    void Function(Map<String, Object?> action)? onBlockAction,
  }) {
    return SectionRenderer(<String, SectionWidgetBuilder>{
      // The shared catalogue. Note what is *not* here: no offers-specific
      // builder, no wrapper, no variant. The same `BannerBlock` the home
      // screen renders, reading the same payload shape.
      'banner': (_, SectionModel section) => BannerBlock(
            section: section,
            onAction: onBlockAction,
          ),
      'tile_grid': (_, SectionModel section) => TileGridBlock(
            section: section,
            onAction: onBlockAction,
          ),
      'product_rail': (_, SectionModel section) => ProductRailBlock(
            section: section,
            onAction: onBlockAction,
          ),
      'cta_strip': (_, SectionModel section) => CtaStripBlock(
            section: section,
            onAction: onBlockAction,
          ),

      'product_feed': (_, SectionModel section) => ProductFeedBlock(
            section: section,
            onAction: onBlockAction,
          ),
      'product_list': (_, SectionModel section) => ProductListBlock(
            section: section,
            onAction: onBlockAction,
          ),

      'banner_carousel': (_, SectionModel section) => BannerCarouselBlock(
            section: section,
            onAction: onBlockAction,
          ),

      // The screen's own two, kept working through the transition (G4).
      festiveHero: (_, _) => const FestiveHeroSection(),
      productGrid: (_, _) => ProductGridSection(onProductTap: onProductTap),
    });
  }
}
