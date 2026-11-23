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
/// The header constants are mirrored from `lib/Shop/header/…`; if one of those
/// changes, change it here too — they are a pair.
class HomeConfigDefaults {
  const HomeConfigDefaults._();

  /// The compiled-in default payload — tier 3, in the wire shape.
  ///
  /// `composed: true` so the body is taken wholesale. The sections are the
  /// twelve bespoke bands the app still ships, content-less: their widgets own
  /// their content, as a placement-only band's does. As each band is retired
  /// into a generic block, its entry here is replaced with that block's
  /// content (heading, items, a bundled-asset image), so the offline screen
  /// becomes the same blocks the online screen is.
  static const Map<String, dynamic> payload = <String, dynamic>{
    'key': 'shops.home',
    'version': 0,
    HomeConfig.composedKey: true,
    'sections': <dynamic>[
      <String, dynamic>{
        'uid': 'default_festive_products',
        'type': 'home_festive_products',
      },
      <String, dynamic>{
        'uid': 'default_zomato_vouchers',
        'type': 'home_zomato_vouchers',
      },
      <String, dynamic>{
        'uid': 'default_party_collections',
        'type': 'home_party_collections',
      },
      <String, dynamic>{
        'uid': 'default_party_carousel',
        'type': 'home_party_carousel',
      },
      <String, dynamic>{
        'uid': 'default_featured_this_week',
        'type': 'home_featured_this_week',
      },
      <String, dynamic>{
        'uid': 'default_grocery_kitchen',
        'type': 'home_grocery_kitchen',
      },
      <String, dynamic>{
        'uid': 'default_snacks_drinks',
        'type': 'home_snacks_drinks',
      },
      <String, dynamic>{
        'uid': 'default_beauty_personal_care',
        'type': 'home_beauty_personal_care',
      },
      <String, dynamic>{
        'uid': 'default_grocery_kitchen_encore',
        'type': 'home_grocery_kitchen_encore',
      },
      <String, dynamic>{
        'uid': 'default_snacks_drinks_encore',
        'type': 'home_snacks_drinks_encore',
      },
      <String, dynamic>{
        'uid': 'default_beauty_personal_care_encore',
        'type': 'home_beauty_personal_care_encore',
      },
      <String, dynamic>{
        'uid': 'default_ice_cream_recommendations_encore',
        'type': 'home_ice_cream_recommendations_encore',
      },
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
