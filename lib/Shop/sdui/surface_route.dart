import 'package:flutter/material.dart';

import '../../Offer/offer_screen.dart';
import '../product_list/navigation_helper.dart';

/// Where a payload's `action` goes — the app's surface router
/// (12-sdui-generic-catalogue.md §8 step F).
///
/// ## What this replaces
///
/// `screen.dart`'s `_onBlockAction` routed `surface` and `category` both to
/// the product list, with a comment saying it was a stand-in "because
/// `shops.home` is the only surface the app renders". That stopped being true
/// when `shops.offers` landed, so the stand-in is now a real route and this is
/// the one place that knows the map.
///
/// It is a function over a key rather than a `GoRouter` table on purpose: the
/// app navigates with `Navigator.push` everywhere else, and introducing a
/// routing package to serve two surfaces would be a larger change than the
/// thing it enables. When there are enough surfaces for a URL scheme to earn
/// its keep, this is the single function that moves.
///
/// ## Why an unknown key is not an error
///
/// A payload can name a surface a build does not have — that is the whole
/// point of being able to publish before shipping (§7's dark shipping). So an
/// unknown key is skipped with a log line and the tap does nothing visible,
/// which is fail-soft rule 1 applied to navigation rather than to rendering.
/// The alternative — falling back to *some* screen — would send a user
/// somewhere they did not ask to go, which is worse than a tap that misses.
class SurfaceRoute {
  const SurfaceRoute._();

  /// The Shop home screen.
  static const String home = 'shops.home';

  /// The Shop offers screen.
  static const String offers = 'shops.offers';

  /// True when this build can open [surfaceKey].
  ///
  /// `shops.home` is routable but deliberately **not** pushed: it is the root
  /// this app launches into, so pushing another copy onto the stack would give
  /// the user two home screens and a back button that appears to do nothing.
  /// A link to the surface you are already on is a no-op, not a navigation.
  static bool knows(String surfaceKey) =>
      surfaceKey == home || surfaceKey == offers;

  /// Opens [surfaceKey], or does nothing if this build does not know it.
  ///
  /// Returns whether anything was opened, so a caller can log the miss rather
  /// than guess.
  static bool open(BuildContext context, String surfaceKey) {
    switch (surfaceKey) {
      case offers:
        Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => const OfferScreen()),
        );
        return true;
      case home:
        // Already the root. See [knows].
        return true;
      default:
        return false;
    }
  }

  /// Routes one block `action` map from a payload.
  ///
  /// The kinds are `SectionConfig::ACTION_KINDS` on the server — `surface`,
  /// `category`, `url`, `none`:
  ///
  /// * **`surface`** opens that surface. This is the new part, and the thing
  ///   that makes "surfaces" mean more than "two independent screens".
  /// * **`category`** opens the product list, which is what the two retired
  ///   CTA bands did, so behaviour is preserved rather than invented. It is
  ///   still a stand-in: a category action carries a `uid` the product list
  ///   has no way to filter by yet.
  /// * **`url`** is **not** launched. That needs `url_launcher`, and opening
  ///   an arbitrary payload-supplied address from a merchandising block is a
  ///   decision about external navigation, not a rendering detail. Logged and
  ///   ignored rather than half-implemented.
  ///
  /// Returns whether the tap went anywhere.
  static bool follow(BuildContext context, Map<String, Object?> action) {
    final Object? kind = action['kind'];

    if (kind == 'surface') {
      final Object? target = action['target'];

      if (target is String && open(context, target)) return true;

      debugPrint(
        'SDUI: no route for surface "$target"; this build does not render it',
      );
      return false;
    }

    if (kind == 'category') {
      openProductListScreen(context);
      return true;
    }

    debugPrint(
      'SDUI: block action $kind is not routable yet '
      '(${action['target'] ?? action['url'] ?? action['uid']})',
    );
    return false;
  }
}
