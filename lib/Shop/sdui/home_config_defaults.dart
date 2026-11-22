import 'home_config.dart';
import 'media_ref.dart';
import 'render/shop_home_sections.dart';

/// The app's compiled-in defaults — decision H4 of
/// UDUR Backend Docs/11-home-sdui-build.md.
///
/// **These are the values the Shop home screen rendered before SDUI existed,
/// copied verbatim.** They are the third and last tier of
/// [HomeConfigRepository]: with no network and no cache, the screen must look
/// exactly as it always has. That is what makes this whole change additive
/// rather than a rewrite — delete the server and nothing breaks.
///
/// Mirrored from:
///   lib/Shop/header/header_section.dart    brand / deliveryTime / address /
///                                          searchPlaceholder
///   lib/Shop/header/header_bg.dart         assets/header/header_bg.png
///   lib/Shop/header/profile_icon.dart      assets/header/profile_icon.png
///   lib/Shop/header/shopping_category.dart kShoppingCategories
///
/// If one of those constants changes, change it here too — they are a pair.
///
/// The body is the second half of the same promise: `ShopHomeSections.defaults`
/// is the ordered list of bands `screen.dart` used to hold as a hardcoded
/// `Column`, so an app with no network and no cache renders the whole home
/// screen, not just its header.
class HomeConfigDefaults {
  const HomeConfigDefaults._();

  static const HomeConfig config = HomeConfig(
    header: header,
    sections: ShopHomeSections.defaults,
  );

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
