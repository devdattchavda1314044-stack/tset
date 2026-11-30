class ProductImageGallery {
  static const List<String> allProductImages = <String>[
    'assets/shop/weekend_party_deals/product_fake_blood.png',
    'assets/shop/weekend_party_deals/product_fake_currency.png',
    'assets/shop/weekend_party_deals/product_skeleton_costume.png',
    'assets/shop/festive/products/tea_light_candles/product_tea_light_box.png',
    'assets/shop/festive/products/halloween_party/product_halloween_candy_pumpkin_2x.png',
    'assets/shop/festive/products/halloween_party/product_skeleton_costume_2x.png',
    'assets/shop/festive/products/bedsheets_decor_dining/product_gold_votive_candle_2x.png',
    'assets/shop/festive/products/bedsheets_decor_dining/product_folded_green_bedding_2x.png',
    'assets/shop/festive/products/bedsheets_decor_dining/product_dinner_plates_2x.png',
    'assets/shop/festive/products/artisanal_gift_boxes/product_perfume_candle_gifts_2x.png',
    'assets/shop/festive/products/artisanal_gift_boxes/product_incense_festive_sweets_2x.png',
    'assets/shop/festive/products/artisanal_gift_boxes/product_happy_diwali_gift_box_2x.png',
    'assets/shop/festive/products/appliances_gadgets/product_blue_jbl_speaker_2x.png',
    'assets/shop/festive/products/appliances_gadgets/product_black_air_fryer_2x.png',
    'assets/shop/festive_season_essentials/product_house_party_2x.png',
    'assets/shop/festive_season_essentials/product_home_cleaning_2x.png',
    'assets/shop/festive_season_essentials/product_get_ready_2x.png',
    'assets/shop/festive_season_essentials/product_cooking_essentials_2x.png',
    'assets/shop/recommendations/rec_black_forest_cake_slice.png',
    'assets/shop/recommendations/rec_death_by_chocolate_cake_jar.png',
    'assets/shop/recommendations/rec_lotte_popsicle.png',
    'assets/shop/recommendations/rec_tiramisu_jar.png',
    'assets/shop/recommendations/rec_blueberry_cheesecake_jar.png',
    'assets/shop/recommendations/rec_dark_truffle_stick.png',
    'assets/shop/curated_gift_boxes/product_kitkat_gift_pack.png',
    'assets/shop/curated_gift_boxes/product_farmley_date_bites.png',
    'assets/shop/curated_gift_boxes/product_beyond_snack_banana_chips.png',
    'assets/shop/curated_gift_boxes/product_4700bc_nutty.png',
    'assets/shop/curated_gift_boxes/product_open_secret.png',
    'assets/shop/curated_gift_boxes/product_bakers_dozen_dark_chocolate.png',
    'assets/shop/product_list/products/product_1.png',
    'assets/shop/product_list/products/product_2.png',
    'assets/shop/product_list/products/product_3.png',
    'assets/shop/product_list/products/product_4.png',
    'assets/shop/product_list/products/product_5.png',
    'assets/shop/product_list/products/product_6.png',
    'assets/shop/product_list/date_bites/product_7.png',
    'assets/shop/product_list/date_bites/product_8.png',
    'assets/shop/product_list/date_bites/product_9.png',
    'assets/shop/product_list/date_bites/preview_1.png',
    'assets/shop/product_list/date_bites/preview_2.png',
    'assets/shop/product_list/date_bites/preview_3.png',
    'assets/shop/product_screen/product_main_photo.png',
    'assets/shop/product_screen/similar_product_1.png',
    'assets/shop/product_screen/similar_product_2.png',
    'assets/shop/product_screen/similar_product_3.png',
    'assets/shop/product_screen/similar_product_4.png',
    'assets/shop/product_screen/similar_product_5.png',
    'assets/shop/product_screen/similar_product_6.png',
    'assets/shop/cart/product_recommendations/amul_chocominis.png',
    'assets/shop/cart/product_recommendations/birthday_card.png',
    'assets/shop/cart/product_recommendations/denver_hamilton.png',
    'assets/shop/cart/product_recommendations/galaxy_lamp.png',
    'assets/shop/cart/product_recommendations/paperpep_bag.png',
    'assets/shop/cart/product_recommendations/rose_petals.png',
    'assets/shop/cart/your_wishlist/biotique_apricot.png',
    'assets/shop/cart/your_wishlist/biotique_almond.png',
    'assets/shop/cart/ajmal_ascend_perfume.png',
    'assets/shop/cart/bla_bli_blu_gift_set.png',
    'assets/shop/cart/origami_tissue_box.png',
  ];

  static List<String> forProduct({
    required String primary,
    List<String> existing = const <String>[],
  }) {
    final List<String> gallery = <String>[];

    void add(String path) {
      if (path.isNotEmpty && !gallery.contains(path)) {
        gallery.add(path);
      }
    }

    add(primary);
    for (final String path in existing) {
      add(path);
    }
    for (final String path in allProductImages) {
      add(path);
    }

    return gallery.take(4).toList(growable: false);
  }
}
