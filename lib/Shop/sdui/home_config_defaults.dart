import 'home_config.dart';
import 'media_ref.dart';
import 'render/section_model.dart';

/// The app's compiled-in defaults — decision H4 of
/// UDUR Backend Docs/11-home-sdui-build.md, reframed in doc 12 §2.
///
/// **The compiled-in defaults are a payload in the same shape the server
/// sends, parsed by the same parser.** Online and offline differ only in where
/// the JSON came from — `GET /api/v1/surfaces/shops.home` or [payload] below —
/// so there is one rendering path and one description of the screen. A typed
/// list of default widget instances kept alongside the parsed path would be a
/// second description that drifts, which is the mistake doc 11 §7.4 made with
/// the preview geometry.
///
/// The body is [payload] (`composed: true`, so the panel owns it); the header
/// is chrome the app places itself, so its content is the typed [header] below
/// — the field-merge fallback, exactly as a server payload's `home_header`
/// section is merged over it online.
///
/// The body sections are generic blocks carrying the same content the bespoke
/// widgets used to draw — image paths are bundled assets, so the offline
/// screen is the same blocks the online screen is, only the JSON's origin
/// differs. **Every section here is a generic block** — the vouchers band was
/// the last holdout and retired into `voucher_row` (§5.9), so there is no
/// longer any part of this screen whose content is compiled in as widget
/// constants rather than described by a payload. The bespoke widgets whose
/// bands retired are kept on disk for their isolated tests; they simply no
/// longer render on this screen.
class HomeConfigDefaults {
  const HomeConfigDefaults._();

  /// The compiled-in default payload — tier 3, in the wire shape.
  ///
  /// Each section is the generic block its bespoke band retired into, with the
  /// band's content transcribed (bundled-asset images). Order is the order the
  /// app has always shipped, so an app with no network and no cache renders the
  /// whole home screen, not just its header.
  static const Map<String, dynamic> payload = <String, dynamic>{
    'key': 'shops.home',
    'version': 0,
    HomeConfig.composedKey: true,
    'sections': <dynamic>[
      _festiveProducts,
      _zomatoVouchers,
      _partyCollections,
      _featuredThisWeek,
      _groceryKitchen,
      _snacksDrinks,
      _beautyPersonalCare,
      _groceryKitchenEncore,
      _snacksDrinksEncore,
      _beautyPersonalCareEncore,
      _iceCreamRecommendationsEncore,
    ],
  };

  // ── feature_grid: the festive products (§5.2) ────────────────────────────
  // The first item is the hero (price pair); the rest are the 2-column
  // remainder (discount badges). One item_schema, decided by position.
  static const Map<String, dynamic> _festiveProducts = <String, dynamic>{
    'uid': 'default_festive_products',
    'type': 'feature_grid',
    'config': <String, dynamic>{},
    'items': <dynamic>[
      <String, dynamic>{
        'image':
            'assets/shop/festive/products/tea_light_candles/product_tea_light_box.png',
        'label': 'Tea Light Candles',
        'price': '₹149',
        'mrp': '₹599',
      },
      <String, dynamic>{
        'image':
            'assets/shop/festive/products/bedsheets_decor_dining/card_background.png',
        'label': 'Bedsheets, Decor & Dining',
        'discount': 'Starting at ₹69',
      },
      <String, dynamic>{
        'image':
            'assets/shop/festive/products/artisanal_gift_boxes/card_background.png',
        'label': 'Artisanal Gift Boxes',
        'discount': 'Up to 70% OFF',
      },
      <String, dynamic>{
        'image':
            'assets/shop/festive/products/appliances_gadgets/card_background.png',
        'label': 'Appliances & Gadgets',
        'discount': 'Up to 80% OFF',
      },
      <String, dynamic>{
        'image':
            'assets/shop/festive/products/halloween_party/card_background.png',
        'label': 'Halloween Party',
        'discount': 'Up to 85% OFF',
      },
    ],
  };

  // ── voucher_row: the vouchers band (§5.9) ────────────────────────────────
  // The last band to retire, and the last entry here to stop being a bare
  // `{uid, type}` placement stub: its content is now in the payload like every
  // other block's, so an editor can change the amounts and the conditions
  // without an app release.
  //
  // No `logo`. The band this replaces draws no artwork — its mark is a
  // coloured square with a wordmark over it — so the default carries `brand`
  // and lets `VoucherRowBlock` draw that square. It keeps a third-party logo
  // out of `pubspec.yaml` while leaving an editor free to upload one.
  static const Map<String, dynamic> _zomatoVouchers = <String, dynamic>{
    'uid': 'default_zomato_vouchers',
    'type': 'voucher_row',
    'config': <String, dynamic>{},
    // `accent_soft` is the nearest ground in the §4.2 vocabulary to the band's
    // own cream (#FDF3DB), and `columns: 2` is what it has always shown. This
    // is the first default section to carry a `style`, which is the point: the
    // band's appearance was Dart constants and is now tokens.
    'style': <String, dynamic>{
      'background': 'accent_soft',
      'columns': 2,
      'item_gap': 'sm',
      'show_heading': false,
    },
    'items': <dynamic>[
      <String, dynamic>{
        'brand': 'zomato',
        'label': '₹200 Zomato Voucher',
        'condition': 'On order above ₹999',
      },
      <String, dynamic>{
        'brand': 'zomato',
        'label': '₹500 Zomato Voucher',
        'condition': 'On order above ₹1,999',
      },
    ],
  };

  // ── tab_strip: the party collections + carousel (§5.6) ──────────────────
  // The composite owns the tabs and the rail; each tab carries its own products
  // — the first nested-content block.
  static const Map<String, dynamic> _partyCollections = <String, dynamic>{
    'uid': 'default_party',
    'type': 'tab_strip',
    'config': <String, dynamic>{},
    'items': <dynamic>[
      <String, dynamic>{
        'label': 'Halloween Specials',
        'thumbnail':
            'assets/shop/weekend_party_deals/collection_halloween.png',
        'starting_price': 'Starting at ₹39',
        'products': <dynamic>[
          <String, dynamic>{
            'image':
                'assets/shop/weekend_party_deals/product_fake_blood.png',
            'label': 'Fake Blood (Red) - Toyshine',
            'unit': '50 ml',
            'price': '₹49',
            'mrp': '₹299',
            'discount': '₹250 OFF',
          },
          <String, dynamic>{
            'image':
                'assets/shop/weekend_party_deals/product_fake_currency.png',
            'label': 'Picfest Fake Currency For Game Set',
            'unit': '1 pack',
            'price': '₹99',
            'mrp': '₹450',
          },
          <String, dynamic>{
            'image':
                'assets/shop/weekend_party_deals/product_skeleton_costume.png',
            'label': 'Parax Halloween Skeleton Costume (Large)',
            'unit': '1 pc',
            'price': '₹229',
            'mrp': '₹749',
            'discount': '₹520 OFF',
          },
        ],
      },
      <String, dynamic>{
        'label': 'Candy Corner',
        'thumbnail':
            'assets/shop/weekend_party_deals/collection_candy_corner.png',
        'starting_price': 'Starting at ₹19',
        'products': <dynamic>[
          <String, dynamic>{
            'image':
                'assets/shop/festive/products/halloween_party/product_halloween_candy_pumpkin_2x.png',
            'label': 'Halloween Candy Pumpkin Mix',
            'unit': '200 g',
            'price': '₹19',
            'mrp': '₹49',
            'discount': '₹30 OFF',
          },
          <String, dynamic>{
            'image':
                'assets/shop/festive/products/tea_light_candles/product_tea_light_box.png',
            'label': 'Tea Light Candles Box',
            'unit': '10 pcs',
            'price': '₹29',
            'mrp': '₹79',
          },
          <String, dynamic>{
            'image':
                'assets/shop/festive/products/bedsheets_decor_dining/product_gold_votive_candle_2x.png',
            'label': 'Gold Votive Candle',
            'unit': '1 pc',
            'price': '₹39',
            'mrp': '₹99',
            'discount': '₹60 OFF',
          },
        ],
      },
      <String, dynamic>{
        'label': 'Card Party & Poker Sets',
        'thumbnail':
            'assets/shop/weekend_party_deals/collection_card_party.png',
        'starting_price': 'Starting at ₹49',
        'products': <dynamic>[
          <String, dynamic>{
            'image':
                'assets/shop/weekend_party_deals/product_fake_currency.png',
            'label': 'Picfest Fake Currency For Game Set',
            'unit': '1 pack',
            'price': '₹49',
            'mrp': '₹199',
            'discount': '₹150 OFF',
          },
          <String, dynamic>{
            'image':
                'assets/shop/weekend_party_deals/product_skeleton_costume.png',
            'label': 'Parax Halloween Skeleton Costume (Large)',
            'unit': '1 pc',
            'price': '₹149',
            'mrp': '₹499',
          },
          <String, dynamic>{
            'image':
                'assets/shop/weekend_party_deals/product_fake_blood.png',
            'label': 'Fake Blood (Red) - Toyshine',
            'unit': '100 ml',
            'price': '₹79',
            'mrp': '₹299',
            'discount': '₹220 OFF',
          },
        ],
      },
    ],
  };

  // ── product_rail: featured this week ────────────────────────────────────
  // Four brand cards — a rail of image cards, the §5.7 icon_row precedent.
  static const Map<String, dynamic> _featuredThisWeek = <String, dynamic>{
    'uid': 'default_featured_this_week',
    'type': 'product_rail',
    'config': <String, dynamic>{'heading': 'Featured this week'},
    'items': <dynamic>[
      <String, dynamic>{
        'image': 'assets/shop/featured_this_week/lifelong_brand_in_focus.png',
        'label': 'Lifelong brand in focus',
      },
      <String, dynamic>{
        'image': 'assets/shop/featured_this_week/google_play_ecard.png',
        'label': 'Google Play E-Card',
      },
      <String, dynamic>{
        'image': 'assets/shop/featured_this_week/portronics_brand_in_focus.png',
        'label': 'Portronics brand in focus',
      },
      <String, dynamic>{
        'image': 'assets/shop/featured_this_week/featured_promotion.png',
        'label': 'Featured promotion',
      },
    ],
  };

  // ── tile_grid: the category bands (one block placed six times) ──────────
  // Display-only tiles (image + label, no price/action) — the body category
  // bands never navigated; retirement preserves behaviour, it does not add it.
  static const Map<String, dynamic> _groceryKitchen = <String, dynamic>{
    'uid': 'default_grocery_kitchen',
    'type': 'tile_grid',
    'config': <String, dynamic>{'heading': 'Grocery & Kitchen'},
    'style': <String, dynamic>{'columns': 4},
    'items': <dynamic>[
      <String, dynamic>{'image': 'assets/shop/category_sections/category_vegetables_fruits.png', 'label': 'Vegetables & Fruits'},
      <String, dynamic>{'image': 'assets/shop/category_sections/category_atta_rice_dal.png', 'label': 'Atta, Rice & Dal'},
      <String, dynamic>{'image': 'assets/shop/category_sections/category_oil_ghee_masala.png', 'label': 'Oil, Ghee & Masala'},
      <String, dynamic>{'image': 'assets/shop/category_sections/category_dairy_bread_eggs.png', 'label': 'Dairy, Bread & Eggs'},
      <String, dynamic>{'image': 'assets/shop/category_sections/category_bakery_biscuits.png', 'label': 'Bakery & Biscuits'},
      <String, dynamic>{'image': 'assets/shop/category_sections/category_dry_fruits_cereals.png', 'label': 'Dry Fruits & Cereals'},
      <String, dynamic>{'image': 'assets/shop/category_sections/category_chicken_meat_fish.png', 'label': 'Chicken, Meat & Fish'},
      <String, dynamic>{'image': 'assets/shop/category_sections/category_kitchenware_appliances.png', 'label': 'Kitchenware & Appliances'},
    ],
  };

  static const Map<String, dynamic> _snacksDrinks = <String, dynamic>{
    'uid': 'default_snacks_drinks',
    'type': 'tile_grid',
    'config': <String, dynamic>{'heading': 'Snacks & Drinks'},
    'style': <String, dynamic>{'columns': 4},
    'items': <dynamic>[
      <String, dynamic>{'image': 'assets/shop/category_sections/category_chips_namkeen.png', 'label': 'Chips & Namkeen'},
      <String, dynamic>{'image': 'assets/shop/category_sections/category_sweets_chocolates.png', 'label': 'Sweets & Chocolates'},
      <String, dynamic>{'image': 'assets/shop/category_sections/category_drinks_juices.png', 'label': 'Drinks & Juices'},
      <String, dynamic>{'image': 'assets/shop/category_sections/category_tea_coffee_milk_drinks.png', 'label': 'Tea, Coffee & Milk Drinks'},
      <String, dynamic>{'image': 'assets/shop/category_sections/category_instant_food.png', 'label': 'Instant Food'},
      <String, dynamic>{'image': 'assets/shop/category_sections/category_sauces_spreads.png', 'label': 'Sauces & Spreads'},
      <String, dynamic>{'image': 'assets/shop/category_sections/category_paan_corner.png', 'label': 'Paan Corner'},
      <String, dynamic>{'image': 'assets/shop/category_sections/category_ice_creams_more.png', 'label': 'Ice Creams & More'},
    ],
  };

  static const Map<String, dynamic> _beautyPersonalCare = <String, dynamic>{
    'uid': 'default_beauty_personal_care',
    'type': 'tile_grid',
    'config': <String, dynamic>{'heading': 'Beauty & Personal Care'},
    'style': <String, dynamic>{'columns': 4},
    'items': <dynamic>[
      <String, dynamic>{'image': 'assets/shop/category_sections/category_bath_body.png', 'label': 'Bath & Body'},
      <String, dynamic>{'image': 'assets/shop/category_sections/category_hair.png', 'label': 'Hair'},
      <String, dynamic>{'image': 'assets/shop/category_sections/category_skin_face.png', 'label': 'Skin & Face'},
      <String, dynamic>{'image': 'assets/shop/category_sections/category_beauty.png', 'label': 'Beauty &'},
    ],
  };

  static const Map<String, dynamic> _groceryKitchenEncore = <String, dynamic>{
    'uid': 'default_grocery_kitchen_encore',
    'type': 'tile_grid',
    'config': <String, dynamic>{'heading': 'Grocery & Kitchen'},
    'style': <String, dynamic>{'columns': 4},
    'items': <dynamic>[
      <String, dynamic>{'image': 'assets/shop/category_sections/category_vegetables_fruits.png', 'label': 'Vegetables & Fruits'},
      <String, dynamic>{'image': 'assets/shop/category_sections/category_atta_rice_dal.png', 'label': 'Atta, Rice & Dal'},
      <String, dynamic>{'image': 'assets/shop/category_sections/category_oil_ghee_masala.png', 'label': 'Oil, Ghee & Masala'},
      <String, dynamic>{'image': 'assets/shop/category_sections/category_dairy_bread_eggs.png', 'label': 'Dairy, Bread & Eggs'},
      <String, dynamic>{'image': 'assets/shop/category_sections/category_bakery_biscuits.png', 'label': 'Bakery & Biscuits'},
      <String, dynamic>{'image': 'assets/shop/category_sections/category_dry_fruits_cereals.png', 'label': 'Dry Fruits & Cereals'},
      <String, dynamic>{'image': 'assets/shop/category_sections/category_chicken_meat_fish.png', 'label': 'Chicken, Meat & Fish'},
      <String, dynamic>{'image': 'assets/shop/category_sections/category_kitchenware_appliances.png', 'label': 'Kitchenware & Appliances'},
    ],
  };

  static const Map<String, dynamic> _snacksDrinksEncore = <String, dynamic>{
    'uid': 'default_snacks_drinks_encore',
    'type': 'tile_grid',
    'config': <String, dynamic>{'heading': 'Snacks & Drinks'},
    'style': <String, dynamic>{'columns': 4},
    'items': <dynamic>[
      <String, dynamic>{'image': 'assets/shop/category_sections/category_chips_namkeen.png', 'label': 'Chips & Namkeen'},
      <String, dynamic>{'image': 'assets/shop/category_sections/category_sweets_chocolates.png', 'label': 'Sweets & Chocolates'},
      <String, dynamic>{'image': 'assets/shop/category_sections/category_drinks_juices.png', 'label': 'Drinks & Juices'},
      <String, dynamic>{'image': 'assets/shop/category_sections/category_tea_coffee_milk_drinks.png', 'label': 'Tea, Coffee & Milk Drinks'},
      <String, dynamic>{'image': 'assets/shop/category_sections/category_instant_food.png', 'label': 'Instant Food'},
      <String, dynamic>{'image': 'assets/shop/category_sections/category_sauces_spreads.png', 'label': 'Sauces & Spreads'},
      <String, dynamic>{'image': 'assets/shop/category_sections/category_paan_corner.png', 'label': 'Paan Corner'},
      <String, dynamic>{'image': 'assets/shop/category_sections/category_ice_creams_more.png', 'label': 'Ice Creams & More'},
    ],
  };

  static const Map<String, dynamic> _beautyPersonalCareEncore = <String, dynamic>{
    'uid': 'default_beauty_personal_care_encore',
    'type': 'tile_grid',
    'config': <String, dynamic>{'heading': 'Beauty & Personal Care'},
    'style': <String, dynamic>{'columns': 4},
    'items': <dynamic>[
      <String, dynamic>{'image': 'assets/shop/category_sections/category_bath_body.png', 'label': 'Bath & Body'},
      <String, dynamic>{'image': 'assets/shop/category_sections/category_hair.png', 'label': 'Hair'},
      <String, dynamic>{'image': 'assets/shop/category_sections/category_skin_face.png', 'label': 'Skin & Face'},
      <String, dynamic>{'image': 'assets/shop/category_sections/category_beauty.png', 'label': 'Beauty &'},
    ],
  };

  // ── product_rail: ice-cream recommendations encore (§5.5) ────────────────
  // The same block as the original ice-cream band retired into, different config
  // — the cheapest retirement. The grid becomes a rail (the rebuild's reflow).
  static const Map<String, dynamic> _iceCreamRecommendationsEncore =
      <String, dynamic>{
    'uid': 'default_ice_cream_recommendations_encore',
    'type': 'product_rail',
    'config': <String, dynamic>{
      'heading': 'Indulgent ice-cream you must try',
      'tagline': 'Because you bought ice cream tub',
    },
    'items': <dynamic>[
      <String, dynamic>{'image': 'assets/shop/recommendations/rec_black_forest_cake_slice.png', 'label': 'Get-A-Way Black Forest Ice Cream Cake Slice', 'unit': '150 ml', 'price': '₹120', 'mrp': '₹155', 'discount': '22% OFF on MRP'},
      <String, dynamic>{'image': 'assets/shop/recommendations/rec_death_by_chocolate_cake_jar.png', 'label': 'Get-A-Way Death By Chocolate Cake Jar', 'unit': '80 g', 'price': '₹173', 'mrp': '₹230', 'discount': '24% OFF on MRP'},
      <String, dynamic>{'image': 'assets/shop/recommendations/rec_lotte_popsicle.png', 'label': 'Lotte Orange & Strawberry Ice Cream Popsicle', 'unit': '75 ml Pack of 4', 'price': '₹80'},
      <String, dynamic>{'image': 'assets/shop/recommendations/rec_tiramisu_jar.png', 'label': 'Get-A-Way Tiramisu Jar', 'unit': '80 g', 'price': '₹150', 'mrp': '₹200', 'discount': 'Price Drop'},
      <String, dynamic>{'image': 'assets/shop/recommendations/rec_blueberry_cheesecake_jar.png', 'label': 'Get-A-Way Blueberry Cheesecake Jar', 'unit': '80 g', 'price': '₹188', 'mrp': '₹250', 'discount': '24% OFF on MRP'},
      <String, dynamic>{'image': 'assets/shop/recommendations/rec_dark_truffle_stick.png', 'label': 'Get-A-Way Dark Truffle Ice Cream Stick', 'unit': '70 ml', 'price': '₹89', 'mrp': '₹120', 'discount': '25% OFF on MRP'},
    ],
  };

  /// The merge fallback: the typed header (chrome content) and no body. The
  /// payload is composed, so its sections are taken wholesale and this is only
  /// the header's field-by-field net.
  static const HomeConfig _fallback = HomeConfig(
    header: header,
    sections: <SectionModel>[],
  );

  /// The parsed compiled-in config — tier 3. Derived from [payload] by the
  /// same [HomeConfig.fromPayload] that parses a server response, so the two
  /// paths cannot diverge.
  static final HomeConfig config =
      HomeConfig.fromPayload(payload, fallback: _fallback);

  static const HeaderConfig header = HeaderConfig(
    background: BackgroundSpec(
      media: MediaRef.bundled('assets/header/header_bg.png'),
    ),
    brand: 'Blinkit in',
    deliveryTime: '8 minutes',
    address: 'HOME - B/h nature park, 130 manas ⌄',
    profileIcon: MediaRef.bundled('assets/header/profile_icon.png'),
    searchPlaceholder: 'Search "healthy snacks"',
    categories: <HeaderCategory>[
      HeaderCategory(
        key: 'all',
        label: 'All',
        icon: MediaRef.bundled('assets/header/category_all.png'),
      ),
      HeaderCategory(
        key: 'party',
        label: 'Party',
        icon: MediaRef.bundled('assets/header/category_party.png'),
      ),
      HeaderCategory(
        key: 'electronics',
        label: 'Electronics',
        icon: MediaRef.bundled('assets/header/category_electronics.png'),
      ),
      HeaderCategory(
        key: 'beauty',
        label: 'Beauty',
        icon: MediaRef.bundled('assets/header/category_beauty.png'),
      ),
      HeaderCategory(
        key: 'gifting',
        label: 'Gifting',
        icon: MediaRef.bundled('assets/header/category_gifting.png'),
      ),
      HeaderCategory(
        key: 'decor',
        label: 'Decor',
        icon: MediaRef.bundled('assets/header/category_decor.png'),
      ),
    ],
  );
}
