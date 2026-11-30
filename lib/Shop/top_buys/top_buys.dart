import 'package:flutter/material.dart';

import '../../shared/widgets/skeleton_loading/skeleton_loading.dart';

import '../cart_state/cart_scope.dart';
import '../product_screen/product_detail.dart';
import '../product_list/navigation_helper.dart';
import '../widgets/add_quantity_button/add_quantity_button.dart';
import '../widgets/product_card_image_slider/product_card_image_slider.dart';
import '../widgets/product_card_image_slider/product_image_gallery.dart';

/// "Top buys" section — an exact, self-contained copy of the Shop Home
/// Screen's "Indulgent ice-cream you must try" section
/// (`lib/Shop/recommendations/…`, Figma file `bottom_data`, page `Page 2`,
/// root frame `5:2`, 1080 × 1910).
///
/// Rendered on the Shop screen whenever a category other than "All" is
/// selected (Party, Electronics, Beauty, Gifting, Decor), replacing the
/// previous Top Buys carousel implementation.
///
/// This file is deliberately independent of the original ice-cream
/// section: the widget hierarchy, every layout measurement, card
/// dimension, image fitting, typography, color, border, corner radius,
/// spacing and responsive scaling behavior are identical, but the code is
/// duplicated here so future Top Buys changes can never modify the
/// original section (and vice versa). Only the exported Figma image
/// assets (`assets/shop/recommendations/…`) are shared, because both
/// sections render the same visual content initially.
///
/// All content (heading, every product field, footer) is loaded through
/// the injectable [TopBuysRepository] — by default the bundled Figma data
/// ([LocalTopBuysRepository]); a future Laravel REST API repository can
/// replace it without touching this file:
///
/// ```dart
/// TopBuysSection(repository: remoteRepository)
/// ```
class TopBuysSection extends StatelessWidget {
  const TopBuysSection({
    super.key,
    this.repository = const LocalTopBuysRepository(),
  });

  static const double referenceWidth = 1080.0;
  static const String sectionId = 'top-buys';

  final TopBuysRepository repository;

  @override
  Widget build(BuildContext context) {
    return TopBuysSectionView(
      sectionId: sectionId,
      repository: repository,
      referenceWidth: referenceWidth,
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Data model — one product card
// ─────────────────────────────────────────────────────────────────────────────

/// Data model for one product card inside the Top buys section.
///
/// Exact copy of `RecommendationProduct` from the ice-cream section
/// (Figma file `bottom_data`, page `Page 2`, root frame `5:2`). Each
/// instance maps to one card frame (`5:4`–`5:9`) and its child nodes.
///
/// The model is transport-agnostic so the same UI can be fed from the
/// bundled Figma data today and from the future Laravel REST API
/// (MySQL-backed) tomorrow. [fromJson] accepts today's asset paths
/// (`assets/...`) as well as future network URLs (`https://...`); the image
/// widget picks asset or network rendering from the scheme, so the UI never
/// needs to change.
///
/// Fields that are absent in Figma stay `null` and are simply not rendered
/// (e.g. card `5:6` has no MRP, no discount and no options tray); nothing
/// is invented downstream.
class TopBuysProduct {
  /// Stable identifier — the Figma card node id locally, a database id via
  /// the API.
  final String id;

  /// Product name exactly as it must be rendered.
  ///
  /// The local data keeps Figma's explicit line breaks (e.g.
  /// `Get-A-Way Black\nForest Ice Cream\nCake Slice`); the API may supply
  /// plain text, which the card wraps naturally.
  final String name;

  /// Product photograph source: local asset path or absolute http(s) URL.
  final String image;
  final List<String> imageAssets;

  /// Box of the product photograph inside the card, in Figma design units
  /// at the 1080px reference width (e.g. 267 × 175 at (26, 99) for card
  /// `5:4`). Every card has its own photo box, so it is data, not layout.
  final Rect photoBox;

  /// Quantity label exactly as rendered (may contain explicit line breaks,
  /// e.g. `75 ml\nPack of 4` on card `5:6`).
  final String quantity;

  /// Selling price text exactly as rendered (e.g. `₹120`).
  final String price;

  /// Struck-through original price, or `null` when the card has none
  /// (card `5:6`).
  final String? mrp;

  /// Discount line under the price (`22% OFF on MRP`, or `Price Drop` on
  /// card `5:7`), or `null` when the card has none.
  final String? discount;

  /// Number of options shown in the tray above the ADD button bottom edge
  /// (`2` renders `2 options`), or `null` when the card has no tray.
  final int? optionsCount;

  /// Badge label (e.g. `No Added Sugar`), or `null` when the card has no
  /// badge.
  final String? badge;

  /// Whether the yellow price-drop highlight sits behind the price
  /// (card `5:7` only in the Figma data).
  final bool priceDrop;

  /// Low-stock label (e.g. `2 left`), or `null` when the card has none.
  final String? lowStock;

  /// Delivery estimate text (e.g. `25 mins`).
  final String delivery;

  /// Whether the vegetarian mark is shown.
  final bool isVeg;

  /// Visibility flag. Hidden products are skipped by the section view, so
  /// visibility can be toggled by the data source without touching widgets.
  final bool visible;

  /// Card frame height in design units at the 1080px reference width.
  /// Figma row 1 cards (`5:4`–`5:6`) are 780 tall, row 2 cards (`5:7`–`5:9`)
  /// 775 tall; the row renders at the tallest card it contains.
  final double cardHeight;

  const TopBuysProduct({
    required this.id,
    required this.name,
    required this.image,
    this.imageAssets = const <String>[],
    required this.photoBox,
    required this.quantity,
    required this.price,
    required this.delivery,
    this.mrp,
    this.discount,
    this.optionsCount,
    this.badge,
    this.priceDrop = false,
    this.lowStock,
    this.isVeg = true,
    this.visible = true,
    this.cardHeight = 780.0,
  });

  TopBuysProduct copyWith({
    String? id,
    String? name,
    String? image,
    Rect? photoBox,
    String? quantity,
    String? price,
    String? delivery,
    String? mrp,
    String? discount,
    bool? clearMrp,
    bool? clearDiscount,
    int? optionsCount,
    bool? clearOptionsCount,
    String? badge,
    bool? clearBadge,
    bool? priceDrop,
    String? lowStock,
    bool? clearLowStock,
    bool? isVeg,
    bool? visible,
    double? cardHeight,
  }) {
    return TopBuysProduct(
      id: id ?? this.id,
      name: name ?? this.name,
      image: image ?? this.image,
      photoBox: photoBox ?? this.photoBox,
      quantity: quantity ?? this.quantity,
      price: price ?? this.price,
      delivery: delivery ?? this.delivery,
      mrp: clearMrp == true ? null : (mrp ?? this.mrp),
      discount: clearDiscount == true ? null : (discount ?? this.discount),
      optionsCount: clearOptionsCount == true
          ? null
          : (optionsCount ?? this.optionsCount),
      badge: clearBadge == true ? null : (badge ?? this.badge),
      priceDrop: priceDrop ?? this.priceDrop,
      lowStock: clearLowStock == true ? null : (lowStock ?? this.lowStock),
      isVeg: isVeg ?? this.isVeg,
      visible: visible ?? this.visible,
      cardHeight: cardHeight ?? this.cardHeight,
    );
  }

  factory TopBuysProduct.fromJson(Map<String, dynamic> json) {
    final Object? rawPhoto = json['photo_box'];
    return TopBuysProduct(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      image: json['image']?.toString() ?? '',
      photoBox: rawPhoto is Map<String, dynamic>
          ? Rect.fromLTWH(
              (rawPhoto['x'] as num?)?.toDouble() ?? 0,
              (rawPhoto['y'] as num?)?.toDouble() ?? 0,
              (rawPhoto['width'] as num?)?.toDouble() ?? 0,
              (rawPhoto['height'] as num?)?.toDouble() ?? 0,
            )
          : Rect.zero,
      quantity: json['quantity']?.toString() ?? '',
      price: json['price']?.toString() ?? '',
      delivery: json['delivery']?.toString() ?? '',
      mrp: json['mrp']?.toString(),
      discount: json['discount']?.toString(),
      optionsCount: json['options_count'] is num
          ? (json['options_count'] as num).toInt()
          : null,
      badge: json['badge']?.toString(),
      priceDrop: json['price_drop'] is bool
          ? json['price_drop'] as bool
          : false,
      lowStock: json['low_stock']?.toString(),
      isVeg: json['is_veg'] is bool ? json['is_veg'] as bool : true,
      visible: json['visible'] is bool ? json['visible'] as bool : true,
      cardHeight: (json['card_height'] as num?)?.toDouble() ?? 780.0,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'image': image,
      'photo_box': <String, dynamic>{
        'x': photoBox.left,
        'y': photoBox.top,
        'width': photoBox.width,
        'height': photoBox.height,
      },
      'quantity': quantity,
      'price': price,
      'delivery': delivery,
      if (mrp != null) 'mrp': mrp,
      if (discount != null) 'discount': discount,
      if (optionsCount != null) 'options_count': optionsCount,
      if (badge != null) 'badge': badge,
      'price_drop': priceDrop,
      if (lowStock != null) 'low_stock': lowStock,
      'is_veg': isVeg,
      'visible': visible,
      'card_height': cardHeight,
    };
  }

  @override
  bool operator ==(Object other) {
    return other is TopBuysProduct &&
        other.id == id &&
        other.name == name &&
        other.image == image &&
        other.photoBox == photoBox &&
        other.quantity == quantity &&
        other.price == price &&
        other.delivery == delivery &&
        other.mrp == mrp &&
        other.discount == discount &&
        other.optionsCount == optionsCount &&
        other.badge == badge &&
        other.priceDrop == priceDrop &&
        other.lowStock == lowStock &&
        other.isVeg == isVeg &&
        other.visible == visible &&
        other.cardHeight == cardHeight;
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    image,
    photoBox,
    quantity,
    price,
    delivery,
    mrp,
    discount,
    optionsCount,
    badge,
    priceDrop,
    lowStock,
    isVeg,
    visible,
    cardHeight,
  );

  @override
  String toString() => 'TopBuysProduct($id, $name, $price)';
}

// ─────────────────────────────────────────────────────────────────────────────
// Data model — the whole section
// ─────────────────────────────────────────────────────────────────────────────

/// Data model for the Top buys section — a heading (title + subtitle), the
/// product card grid and the "See all products" footer.
///
/// Exact copy of `ProductRecommendation` from the ice-cream section.
/// Source of truth: Figma file `bottom_data`, page `Page 2`, root frame
/// `5:2` ("Ice-cream product recommendations", 1080 × 1910) with the
/// heading frame `5:3` and the footer frame `5:10`.
///
/// Like [TopBuysProduct] this model is transport-agnostic: today it
/// is produced by `LocalTopBuysRepository`, tomorrow by the Laravel REST
/// API repository, without any change to the rendering widgets.
class TopBuysRecommendation {
  /// Stable section identifier (Figma root frame id locally, database id
  /// via the API). Section widgets look their content up by this id.
  final String id;

  /// Section heading title exactly as rendered
  /// ("Indulgent ice-cream you must try").
  final String title;

  /// Section heading subtitle exactly as rendered
  /// ("Because you bought ice cream tub").
  final String subtitle;

  /// Products in display order. The rendering widget shows them in list
  /// order, three per row, so re-ordering is purely a data change.
  final List<TopBuysProduct> products;

  /// Footer label exactly as rendered ("See all products").
  final String footerLabel;

  /// Footer preview image sources (local asset paths or future network
  /// URLs), rendered as the overlapping circles left of the label.
  final List<String> footerPreviews;

  /// Whitespace below the footer, in Figma design units at the 1080px
  /// reference width (20px: footer bottom 1890 → section bottom 1910).
  final double bottomPadding;

  const TopBuysRecommendation({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.products,
    required this.footerLabel,
    this.footerPreviews = const <String>[],
    this.bottomPadding = 20.0,
  });

  /// Products the section must render, in order — hidden ones excluded.
  List<TopBuysProduct> get visibleProducts {
    return <TopBuysProduct>[
      for (final TopBuysProduct product in products)
        if (product.visible) product,
    ];
  }

  TopBuysRecommendation copyWith({
    String? id,
    String? title,
    String? subtitle,
    List<TopBuysProduct>? products,
    String? footerLabel,
    List<String>? footerPreviews,
    double? bottomPadding,
  }) {
    return TopBuysRecommendation(
      id: id ?? this.id,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      products: products ?? this.products,
      footerLabel: footerLabel ?? this.footerLabel,
      footerPreviews: footerPreviews ?? this.footerPreviews,
      bottomPadding: bottomPadding ?? this.bottomPadding,
    );
  }

  factory TopBuysRecommendation.fromJson(Map<String, dynamic> json) {
    final Object? rawProducts = json['products'];
    final Object? rawPreviews = json['footer_previews'];
    return TopBuysRecommendation(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      subtitle: json['subtitle']?.toString() ?? '',
      products: rawProducts is List
          ? <TopBuysProduct>[
              for (final Object? item in rawProducts)
                if (item is Map<String, dynamic>) TopBuysProduct.fromJson(item),
            ]
          : const <TopBuysProduct>[],
      footerLabel: json['footer_label']?.toString() ?? '',
      footerPreviews: rawPreviews is List
          ? <String>[
              for (final Object? item in rawPreviews) item?.toString() ?? '',
            ]
          : const <String>[],
      bottomPadding: json['bottom_padding'] is num
          ? (json['bottom_padding'] as num).toDouble()
          : 20.0,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'title': title,
      'subtitle': subtitle,
      'products': <Map<String, dynamic>>[
        for (final TopBuysProduct product in products) product.toJson(),
      ],
      'footer_label': footerLabel,
      'footer_previews': footerPreviews,
      'bottom_padding': bottomPadding,
    };
  }

  @override
  String toString() =>
      'TopBuysRecommendation($id, "$title", ${products.length} products)';
}

// ─────────────────────────────────────────────────────────────────────────────
// Repository contract
// ─────────────────────────────────────────────────────────────────────────────

/// Contract every data source of the Top buys section must fulfil.
///
/// Exact copy of `ProductRecommendationRepository` from the ice-cream
/// section. The UI widgets (`TopBuysSectionView`, `TopBuysProductCard`,
/// the section widget) depend only on this interface and on the plain data
/// models — never on a concrete source. Today the app wires
/// `LocalTopBuysRepository` (bundled Figma data + local assets); when the
/// Laravel REST API goes live, a remote repository implementing this same
/// interface replaces it — the widgets keep working unchanged:
///
/// ```dart
/// // Future switch — no UI rewrite:
/// TopBuysSection(repository: remoteTopBuysRepository)
/// ```
///
/// The repository is injectable both at construction time and at runtime
/// (`TopBuysSectionView` reloads when the repository instance changes).
abstract interface class TopBuysRepository {
  /// All product recommendations in display order.
  Future<List<TopBuysRecommendation>> loadRecommendations();

  /// A single recommendation by [sectionId], or `null` when the source does
  /// not know the id. Throwing [TopBuysLoadException] renders the section's
  /// error state.
  Future<TopBuysRecommendation?> loadRecommendation(String sectionId);
}

/// Thrown by repositories when a recommendation cannot be loaded (network
/// failure, API error, bad payload…). Rendered as the section error state
/// with a retry affordance.
class TopBuysLoadException implements Exception {
  const TopBuysLoadException(this.message, {this.cause});

  final String message;

  /// Optional wrapped error for logging/debugging.
  final Object? cause;

  @override
  String toString() {
    return 'TopBuysLoadException: $message'
        '${cause != null ? ' (cause: $cause)' : ''}';
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Local repository — bundled Figma data
// ─────────────────────────────────────────────────────────────────────────────

/// Local (offline) implementation of [TopBuysRepository].
///
/// Exact copy of `LocalProductRecommendationRepository` from the ice-cream
/// section: it supplies the exact Figma data of file `bottom_data`, page
/// `Page 2`, root frame `5:2` ("Ice-cream product recommendations",
/// 1080 × 1910), together with the image crops exported from the product
/// photograph rectangles of each card (`assets/shop/recommendations/…`,
/// one PNG per product, native 1×). The asset files are shared with the
/// original section because both sections render the same visual content
/// initially; the section id (`top-buys`) keeps this section independent.
///
/// Absent Figma fields are kept absent — card `5:6` has no MRP, no discount
/// and no options tray; card `5:5` has no badge; only card `5:7` carries
/// the price-drop highlight; only card `5:9` carries the low-stock label.
/// Nothing is invented downstream.
///
/// This is the ONLY place where product names, prices, asset paths and
/// counts exist. UI widgets receive everything through the repository, so a
/// future `RemoteTopBuysRepository` (Laravel REST API) can replace this
/// class without any widget change.
class LocalTopBuysRepository implements TopBuysRepository {
  const LocalTopBuysRepository();

  static const String _assetPrefix = 'assets/shop/recommendations';

  /// ── Card `5:4` — Black forest cake slice (326 × 780) ──────────────────
  static const TopBuysProduct blackForestCakeSlice = TopBuysProduct(
    id: '5:4',
    name: 'Get-A-Way Black\nForest Ice Cream\nCake Slice',
    image: '$_assetPrefix/rec_black_forest_cake_slice.png',
    imageAssets: <String>[
      '$_assetPrefix/rec_black_forest_cake_slice.png',
      '$_assetPrefix/rec_death_by_chocolate_cake_jar.png',
      '$_assetPrefix/rec_lotte_popsicle.png',
    ],
    photoBox: Rect.fromLTWH(26, 99, 267, 175),
    quantity: '150 ml',
    price: '₹120',
    mrp: '₹155',
    discount: '22% OFF on MRP',
    optionsCount: 2,
    badge: 'No Added Sugar',
    delivery: '25 mins',
    cardHeight: 780,
  );

  /// ── Card `5:5` — Death by chocolate cake jar (326 × 780) ──────────────
  static const TopBuysProduct deathByChocolateCakeJar = TopBuysProduct(
    id: '5:5',
    name: 'Get-A-Way Death\nBy Chocolate Cake\nJar',
    image: '$_assetPrefix/rec_death_by_chocolate_cake_jar.png',
    photoBox: Rect.fromLTWH(26, 74, 267, 205),
    quantity: '80 g',
    price: '₹173',
    mrp: '₹230',
    discount: '24% OFF on MRP',
    optionsCount: 2,
    delivery: '25 mins',
    cardHeight: 780,
  );

  /// ── Card `5:6` — Lotte ice cream popsicle (326 × 780) ─────────────────
  /// No MRP, no discount, no options tray, no badge — exactly as in Figma.
  static const TopBuysProduct lottePopsicle = TopBuysProduct(
    id: '5:6',
    name: 'Lotte Orange &\nStrawberry Ice\nCream Popsicle',
    image: '$_assetPrefix/rec_lotte_popsicle.png',
    photoBox: Rect.fromLTWH(69, 49, 179, 265),
    quantity: '75 ml\nPack of 4',
    price: '₹80',
    delivery: '25 mins',
    cardHeight: 780,
  );

  /// ── Card `5:7` — Tiramisu jar (326 × 775) ─────────────────────────────
  /// Carries the price-drop highlight and no options tray.
  static const TopBuysProduct tiramisuJar = TopBuysProduct(
    id: '5:7',
    name: 'Get-A-Way Tiramisu\nJar',
    image: '$_assetPrefix/rec_tiramisu_jar.png',
    photoBox: Rect.fromLTWH(27, 77, 266, 200),
    quantity: '80 g',
    price: '₹150',
    mrp: '₹200',
    discount: 'Price Drop',
    priceDrop: true,
    delivery: '25 mins',
    cardHeight: 775,
  );

  /// ── Card `5:8` — Blueberry cheesecake jar (326 × 775) ─────────────────
  static const TopBuysProduct blueberryCheesecakeJar = TopBuysProduct(
    id: '5:8',
    name: 'Get-A-Way\nBlueberry\nCheesecake Jar',
    image: '$_assetPrefix/rec_blueberry_cheesecake_jar.png',
    photoBox: Rect.fromLTWH(27, 76, 266, 201),
    quantity: '80 g',
    price: '₹188',
    mrp: '₹250',
    discount: '24% OFF on MRP',
    optionsCount: 2,
    delivery: '25 mins',
    cardHeight: 775,
  );

  /// ── Card `5:9` — Dark truffle ice cream stick (326 × 775) ─────────────
  /// Carries the badge and the low-stock indicator.
  static const TopBuysProduct darkTruffleIceCreamStick = TopBuysProduct(
    id: '5:9',
    name: 'Get-A-Way Dark\nTruffle Ice Cream\nStick',
    image: '$_assetPrefix/rec_dark_truffle_stick.png',
    photoBox: Rect.fromLTWH(46, 49, 229, 262),
    quantity: '70 ml',
    price: '₹89',
    mrp: '₹120',
    discount: '25% OFF on MRP',
    optionsCount: 2,
    badge: 'No Added Sugar',
    lowStock: '2 left',
    delivery: '25 mins',
    cardHeight: 775,
  );

  /// The six cards in Figma layer order (`5:4`–`5:9`).
  static const List<TopBuysProduct> kTopBuysProducts = <TopBuysProduct>[
    blackForestCakeSlice,
    deathByChocolateCakeJar,
    lottePopsicle,
    tiramisuJar,
    blueberryCheesecakeJar,
    darkTruffleIceCreamStick,
  ];

  /// The single Top buys section, with the exact heading (`5:11`, `5:12`)
  /// and footer (`5:10`) content of the copied ice-cream design.
  static const TopBuysRecommendation kTopBuysRecommendation =
      TopBuysRecommendation(
        id: 'top-buys',
        title: 'Indulgent ice-cream you must try',
        subtitle: 'Because you bought ice cream tub',
        products: kTopBuysProducts,
        footerLabel: 'See all products',
        footerPreviews: <String>[
          '$_assetPrefix/rec_preview_1.png',
          '$_assetPrefix/rec_preview_2.png',
          '$_assetPrefix/rec_preview_3.png',
        ],
        bottomPadding: 20.0,
      );

  @override
  Future<List<TopBuysRecommendation>> loadRecommendations() async =>
      const <TopBuysRecommendation>[kTopBuysRecommendation];

  @override
  Future<TopBuysRecommendation?> loadRecommendation(String sectionId) async {
    if (kTopBuysRecommendation.id == sectionId) {
      return kTopBuysRecommendation;
    }
    return null;
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Image widget
// ─────────────────────────────────────────────────────────────────────────────

/// Renders a Top buys image from either a local asset path or a future
/// network URL, chosen purely from the source string.
///
/// Exact copy of `ProductCardImage` from the ice-cream section.
///
/// - `assets/…` (today's Figma crops) → [Image.asset]
/// - `http://…` / `https://…` (future Laravel CDN image) → [Image.network]
///   with a loading placeholder and an error placeholder, so API-driven
///   products degrade gracefully while loading or offline.
///
/// Both render with the same [fit] so switching data sources never changes
/// the card layout.
class TopBuysProductImage extends StatelessWidget {
  const TopBuysProductImage({
    super.key,
    required this.source,
    this.fit = BoxFit.fill,
    this.semanticLabel,
  });

  /// Asset path or absolute http(s) URL of the image.
  final String source;

  /// How the image should inscribe itself into its box.
  final BoxFit fit;

  /// Accessibility description of the image.
  final String? semanticLabel;

  /// Neutral placeholder shown while a network image loads or when any
  /// source fails to resolve. `#F1F3F5` (design-system grey family).
  static const Color _placeholderColor = Color(0xFFF1F3F5);

  static bool _isNetworkSource(String source) {
    final Uri? uri = Uri.tryParse(source);
    return uri != null &&
        (uri.scheme == 'http' || uri.scheme == 'https') &&
        uri.host.isNotEmpty;
  }

  Widget _placeholder() {
    return const ColoredBox(color: _placeholderColor);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final int? cacheWidth = _decodeExtent(context, constraints);
        if (_isNetworkSource(source)) {
          return Image.network(
            source,
            fit: fit,
            semanticLabel: semanticLabel,
            cacheWidth: cacheWidth,
            filterQuality: FilterQuality.medium,
            loadingBuilder:
                (BuildContext context, Widget child, ImageChunkEvent? progress) {
                  return progress == null ? child : _placeholder();
                },
            errorBuilder:
                (BuildContext context, Object error, StackTrace? stackTrace) {
                  return _placeholder();
                },
          );
        }
        return Image.asset(
          source,
          fit: fit,
          semanticLabel: semanticLabel,
          cacheWidth: cacheWidth,
          filterQuality: FilterQuality.medium,
          errorBuilder:
              (BuildContext context, Object error, StackTrace? stackTrace) {
                return _placeholder();
              },
        );
      },
    );
  }

  /// Decodes the asset at the card's laid-out width instead of its full
  /// source resolution. Height follows from the aspect ratio.
  int? _decodeExtent(BuildContext context, BoxConstraints constraints) {
    final double width = constraints.maxWidth;
    if (!width.isFinite || width <= 0) return null;
    return (width * MediaQuery.devicePixelRatioOf(context)).round();
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Product card
// ─────────────────────────────────────────────────────────────────────────────

/// One product card of the Top buys section — an exact copy of
/// `RecommendationProductCard` from the ice-cream section (Figma file
/// `bottom_data`, page `Page 2`, root frame `5:2`, card frames `5:4`–`5:9`,
/// 326 × 780 in row 1, 326 × 775 in row 2).
///
/// All visible content comes from [TopBuysProduct] (repository data):
/// name, photograph box, quantity, price, MRP, discount, options, badge,
/// price-drop flag, low-stock label, delivery text and visibility. The
/// card chrome — panel, wishlist heart, pagination dots, veg mark,
/// divider, ADD button — is identical on every card and lives here.
///
/// Geometry at the 1080px Figma reference width (design units, multiplied
/// by [scale]):
/// - Background panel: 316 × 449 at (0, 0), #F8F9FD, stroke #E5E8EF 3px
///   INSIDE, radius 29. The ADD button (to y = 460) and the options tray
///   (to y = 456) intentionally overflow its bottom edge exactly as in
///   Figma; the card frames don't clip, so the Stack uses `Clip.none`.
/// - Product photograph: per-card box from the data (e.g. 267 × 175 at
///   (26, 99) for card `5:4`), `BoxFit.fill`, exact exported crop.
/// - Wishlist heart: 36 × 35 at (251, 29) (exported Figma vector).
/// - Pagination dots: active 14px dot at (21, 327) #363B3E, three inactive
///   12px dots at x = 41 / 61 / 81 #969CA9.
/// - Veg mark: 40 × 40 at (252, 299), white, stroke #299C4C 3px INSIDE,
///   radius 8, with a 22 × 22 #2A9D4D dot at (261, 308).
/// - Quantity divider: 316 × 3 at (0, 363), #E5E8EF.
/// - Quantity: Poppins SemiBold 24px / 33px, #363636, at (21, vertically
///   centered in the 87px zone below the divider — top 390 for one line,
///   374 for two).
/// - ADD button: 158 × 97 at (169, 363), white, stroke #328617 3px INSIDE,
///   radius 22. Label Poppins SemiBold 32px / 44px #328617, horizontally
///   centered in the button, at y = 372 with an options tray, y = 390
///   without.
/// - Options tray: 152 × 34 tint #EAFFEE at (172, 422) with 19px bottom
///   corners only; label Poppins Regular 24px / 32px #596477, centered.
/// - Price: Poppins SemiBold 48px / 58px, letter-spacing −1, #363636, at
///   (0, 465) — or (10, 465) when the price-drop highlight is shown.
/// - Price-drop highlight: 127 × 62 at (0, 465) (exported Figma vector).
/// - MRP: Poppins Regular 24px / 36px, strikethrough, #596477, at
///   (price right edge + 6, 480).
/// - Discount: Poppins SemiBold 26px / 36px #276FDF at (0, 528).
/// - Product name: Poppins Medium 30px / 38px #2F3035, at (0, 565) when a
///   price row exists (MRP or discount), else (0, 527).
/// - Badge: 233 × 45 at (0, 689), #FCF6E6, stroke #EBE4CC 3px INSIDE,
///   radius 11; label Poppins Medium 25px / 34px #655318 at (11, 693).
/// - Delivery row: 23 × 23 clock icon at (0, text top + 5); text Poppins
///   SemiBold 22px / 32px #596477 at (28, 745 when a badge is shown, else
///   name bottom + 23 for two-line names / + 15 otherwise).
/// - Low-stock row: 43 × 24 icon at (132, text top + 6); text Poppins
///   SemiBold 22px / 32px #596477 at (179, delivery text top).
class TopBuysProductCard extends StatelessWidget {
  const TopBuysProductCard({
    super.key,
    required this.product,
    required this.scale,
  });

  /// Data for this card — every text, flag and the photo box come from the
  /// repository; nothing content-related is hardcoded here.
  final TopBuysProduct product;

  /// Geometry scale factor: rendered width / 1080 (Figma reference width).
  final double scale;

  // ── Card frame constants (5:4–5:9) ──────────────────────────────────────
  static const double cardWidth = 326;

  // Background panel (5:13 et al.).
  static const double _panelWidth = 316;
  static const double _panelHeight = 449;
  static const double _panelRadius = 29;
  static const double _panelStrokeWidth = 3;
  static const Color _panelFill = Color(0xFFF8F9FD);
  static const Color _panelStroke = Color(0xFFE5E8EF);

  // Wishlist heart (5:15 et al.).
  static const double _heartLeft = 251;
  static const double _heartTop = 29;
  static const double _heartWidth = 36;
  static const double _heartHeight = 35;
  static const String _heartAsset =
      'assets/shop/recommendations/rec_wishlist_heart.png';

  // Pagination dots (5:17–5:20 et al.).
  static const double _activeDotLeft = 21;
  static const double _inactiveDotLeft = 41;
  static const double _inactiveDotGap = 20;
  static const int _inactiveDotCount = 3;
  static const double _dotTop = 327;
  static const double _activeDotSize = 14;
  static const double _inactiveDotSize = 12;
  static const Color _activeDotColor = Color(0xFF363B3E);
  static const Color _inactiveDotColor = Color(0xFF969CA9);

  // Vegetarian mark (5:21/5:22 et al.).
  static const double _vegLeft = 252;
  static const double _vegTop = 299;
  static const double _vegSize = 40;
  static const double _vegRadius = 8;
  static const double _vegStrokeWidth = 3;
  static const Color _vegStroke = Color(0xFF299C4C);
  static const double _vegDotLeft = 261;
  static const double _vegDotTop = 308;
  static const double _vegDotSize = 22;
  static const Color _vegDotColor = Color(0xFF2A9D4D);

  // Quantity divider (5:23 et al.).
  static const double _dividerTop = 363;
  static const double _dividerHeight = 3;

  // Quantity zone (5:24 et al.): between the divider and the panel bottom.
  static const double _qtyZoneTop = 363;
  static const double _qtyZoneHeight = 87;
  static const double _qtyLeft = 21;
  static const double _qtyWidth = 145;
  static const double _qtyFontSize = 24;
  static const double _qtyLineHeight = 33;
  static const Color _qtyColor = Color(0xFF363636);

  // ADD button (5:25 et al.).
  static const double _addButtonLeft = 169;
  static const double _addButtonTop = 363;
  static const double _addButtonWidth = 158;
  static const double _addButtonHeight = 97;
  static const double _addButtonRadius = 22;
  static const double _addButtonStrokeWidth = 3;
  static const Color _addGreen = Color(0xFF328617);

  // ADD label (5:28 et al.).
  static const double _addLabelFontSize = 32;
  static const double _addLabelLineHeight = 44;
  static const double _addLabelTopWithOptions = 372;
  static const double _addLabelTopWithoutOptions = 390;

  // Options tray (5:26/5:27 et al.).
  static const double _optionsLeft = 172;
  static const double _optionsTop = 422;
  static const double _optionsHeight = 34;
  static const double _optionsRadius = 19;
  static const Color _optionsTint = Color(0xFFEAFFEE);
  static const double _optionsFontSize = 24;

  // Price row (5:29/5:109 et al.).
  static const double _priceTop = 465;
  static const double _priceFontSize = 48;
  static const double _priceLineHeight = 58;
  static const double _priceLetterSpacing = -1;
  static const double _priceDropLeft = 10;
  static const double _priceHighlightWidth = 127;
  static const double _priceHighlightHeight = 62;
  static const String _priceHighlightAsset =
      'assets/shop/recommendations/rec_price_drop_highlight.png';

  // MRP (5:30 et al.): top 480, left = price right edge + 6.
  static const double _mrpTop = 480;
  static const double _mrpFontSize = 24;
  static const double _mrpLineHeight = 36;
  static const double _mrpGapAfterPrice = 6;

  // Discount (5:31 et al.).
  static const double _discountTop = 528;
  static const double _discountWidth = 320;
  static const double _discountHeight = 36;
  static const double _discountFontSize = 26;
  static const double _discountLineHeight = 36;
  static const Color _discountColor = Color(0xFF276FDF);

  // Product name (5:32 et al.).
  static const double _nameWidth = 326;
  static const double _nameFontSize = 30;
  static const double _nameLineHeight = 38;
  static const double _nameTopWithPriceRow = 565;
  static const double _nameTopWithoutPriceRow = 527;
  static const Color _nameColor = Color(0xFF2F3035);

  // Badge (5:33/5:34 et al.).
  static const double _badgeTop = 689;
  static const double _badgeWidth = 233;
  static const double _badgeHeight = 45;
  static const double _badgeRadius = 11;
  static const double _badgeStrokeWidth = 3;
  static const Color _badgeFill = Color(0xFFFCF6E6);
  static const Color _badgeStroke = Color(0xFFEBE4CC);
  static const double _badgeLabelLeft = 11;
  static const double _badgeLabelTop = 693;
  static const double _badgeLabelFontSize = 25;
  static const double _badgeLabelLineHeight = 34;
  static const Color _badgeLabelColor = Color(0xFF655318);

  // Delivery row (5:35/5:38 et al.).
  static const double _deliveryIconSize = 23;
  static const double _deliveryIconTopOffset = 5; // icon top = text top + 5
  static const double _deliveryTextLeft = 28;
  static const double _deliveryFontSize = 22;
  static const double _deliveryLineHeight = 32;
  static const double _deliveryTextTopWithBadge = 745;
  static const double _deliveryGapTwoLineName = 23;
  static const double _deliveryGapOtherName = 15;
  static const String _clockAsset =
      'assets/shop/recommendations/rec_delivery_clock.png';

  // Low-stock row (5:163/5:166).
  static const double _lowStockIconLeft = 132;
  static const double _lowStockIconWidth = 43;
  static const double _lowStockIconHeight = 24;
  static const double _lowStockIconTopOffset = 6; // icon top = text top + 6
  static const double _lowStockTextLeft = 179;
  static const String _lowStockAsset =
      'assets/shop/recommendations/rec_low_stock.png';

  // Shared text colors.
  static const Color _headingColor = Color(0xFF363636);
  static const Color _mutedColor = Color(0xFF596477);

  // Reference text styles for line counting (design scale).
  static const TextStyle _qtyStyle = TextStyle(
    fontFamily: 'Poppins',
    fontWeight: FontWeight.w600, // Poppins SemiBold
    fontSize: _qtyFontSize,
    height: _qtyLineHeight / _qtyFontSize,
  );
  static const TextStyle _nameStyle = TextStyle(
    fontFamily: 'Poppins',
    fontWeight: FontWeight.w500, // Poppins Medium
    fontSize: _nameFontSize,
    height: _nameLineHeight / _nameFontSize,
  );
  static const TextStyle _priceStyle = TextStyle(
    fontFamily: 'Poppins',
    fontWeight: FontWeight.w600, // Poppins SemiBold
    fontSize: _priceFontSize,
    height: _priceLineHeight / _priceFontSize,
    letterSpacing: _priceLetterSpacing,
  );

  /// Number of lines [text] occupies in a [maxWidth]-wide box with [style]:
  /// explicit line breaks are used directly; plain text (future API data)
  /// is measured against the box width.
  static int _lineCount(String text, double maxWidth, TextStyle style) {
    if (text.contains('\n')) {
      return text.split('\n').length;
    }
    final TextPainter painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: maxWidth);
    final int lines = painter.computeLineMetrics().length;
    painter.dispose();
    return lines;
  }

  /// Measured width of [text] at the design scale with [style].
  static double _textWidth(String text, TextStyle style) {
    final TextPainter painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
    )..layout();
    final double width = painter.width;
    painter.dispose();
    return width;
  }

  // ── Derived positions (exact for all six Figma cards) ───────────────────

  /// Quantity lines in the 145px-wide quantity box.
  int get quantityLines => _lineCount(product.quantity, _qtyWidth, _qtyStyle);

  /// Quantity top: vertically centered in the 87px zone below the divider
  /// (390 for one line, 374 for two).
  double get quantityTop {
    final double contentHeight = quantityLines * _qtyLineHeight;
    return _qtyZoneTop +
        (((_qtyZoneHeight - contentHeight) / 2).ceilToDouble());
  }

  /// ADD label top: 372 when an options tray is shown, 390 otherwise.
  double get addLabelTop => product.optionsCount != null
      ? _addLabelTopWithOptions
      : _addLabelTopWithoutOptions;

  /// Price left: shifted right onto the price-drop highlight.
  double get priceLeft => product.priceDrop ? _priceDropLeft : 0;

  /// MRP left: price right edge + 6.
  double get mrpLeft =>
      priceLeft + _textWidth(product.price, _priceStyle) + _mrpGapAfterPrice;

  /// Whether a price row (MRP or discount) pushes the name down to 565.
  bool get _hasPriceRow => product.mrp != null || product.discount != null;

  /// Name lines in the 326px-wide name box.
  int get nameLines => _lineCount(product.name, _nameWidth, _nameStyle);

  /// Name top: 565 when a price row exists, else 527.
  double get nameTop =>
      _hasPriceRow ? _nameTopWithPriceRow : _nameTopWithoutPriceRow;

  /// Delivery text top: 745 when a badge is shown, else name bottom + 23
  /// for two-line names / + 15 otherwise.
  double get deliveryTextTop {
    if (product.badge != null) {
      return _deliveryTextTopWithBadge;
    }
    final double nameBottom = nameTop + nameLines * _nameLineHeight;
    return nameBottom +
        (nameLines == 2 ? _deliveryGapTwoLineName : _deliveryGapOtherName);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapUp: (TapUpDetails details) {
        // The ADD button has its own tap handler; ignore card taps inside it
        // so adding a product does not also navigate to Product Detail.
        final double left = _addButtonLeft * scale;
        final double top = _addButtonTop * scale;
        final double right = (_addButtonLeft + _addButtonWidth) * scale;
        final double bottom = (_addButtonTop + _addButtonHeight) * scale;
        final Offset p = details.localPosition;
        if (p.dx >= left && p.dx <= right && p.dy >= top && p.dy <= bottom) {
          return;
        }
        openProductDetailScreen(context);
      },
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: cardWidth * scale,
        height: product.cardHeight * scale,
        // The Figma card frames don't clip: the ADD button and options tray
        // overflow the panel bottom, and the ADD button box is 1px wider
        // than the card frame (169 + 158 = 327 > 326).
        child: Stack(
          clipBehavior: Clip.none,
          children: <Widget>[
            _buildPanel(),
            _buildPhoto(),
            _buildHeart(),
            ..._buildDots(),
            if (product.isVeg) ..._buildVegMark(),
            _buildDivider(),
            _buildQuantity(),
            _buildAddControls(context),
            if (product.priceDrop) ..._buildPriceDrop(),
            _buildPrice(),
            if (product.mrp != null) _buildMrp(),
            if (product.discount != null) _buildDiscount(),
            _buildName(),
            if (product.badge != null) ..._buildBadge(),
            ..._buildDelivery(),
            if (product.lowStock != null) ..._buildLowStock(),
          ],
        ),
      ),
    );
  }

  // ── Chrome ───────────────────────────────────────────────────────────────

  Widget _buildPanel() {
    return _box(
      left: 0,
      top: 0,
      width: _panelWidth,
      height: _panelHeight,
      decoration: BoxDecoration(
        color: _panelFill,
        borderRadius: BorderRadius.circular(_panelRadius * scale),
        border: Border.all(
          color: _panelStroke,
          width: _panelStrokeWidth * scale,
        ),
      ),
    );
  }

  Widget _buildPhoto() {
    return Positioned(
      left: product.photoBox.left * scale,
      top: product.photoBox.top * scale,
      width: product.photoBox.width * scale,
      height: product.photoBox.height * scale,
      child: ProductCardImageSlider(
        images: ProductImageGallery.forProduct(
          primary: product.image,
          existing: product.imageAssets,
        ),
        width: product.photoBox.width * scale,
        height: product.photoBox.height * scale,
        fit: BoxFit.fill,
        showDots: false,
      ),
    );
  }

  Widget _buildHeart() {
    return Positioned(
      left: _heartLeft * scale,
      top: _heartTop * scale,
      width: _heartWidth * scale,
      height: _heartHeight * scale,
      child: GestureDetector(
        onTap: () {},
        behavior: HitTestBehavior.opaque,
        child: Image.asset(_heartAsset, fit: BoxFit.fill),
      ),
    );
  }

  List<Widget> _buildDots() {
    return <Widget>[
      _dot(_activeDotLeft, _activeDotSize, _activeDotColor),
      for (int i = 0; i < _inactiveDotCount; i++)
        _dot(
          _inactiveDotLeft + _inactiveDotGap * i,
          _inactiveDotSize,
          _inactiveDotColor,
        ),
    ];
  }

  Widget _dot(double left, double size, Color color) {
    return Positioned(
      left: left * scale,
      top: _dotTop * scale,
      width: size * scale,
      height: size * scale,
      child: DecoratedBox(
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
    );
  }

  List<Widget> _buildVegMark() {
    return <Widget>[
      _box(
        left: _vegLeft,
        top: _vegTop,
        width: _vegSize,
        height: _vegSize,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(_vegRadius * scale),
          border: Border.all(color: _vegStroke, width: _vegStrokeWidth * scale),
        ),
      ),
      Positioned(
        left: _vegDotLeft * scale,
        top: _vegDotTop * scale,
        width: _vegDotSize * scale,
        height: _vegDotSize * scale,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: _vegDotColor,
            shape: BoxShape.circle,
          ),
        ),
      ),
    ];
  }

  Widget _buildDivider() {
    return Positioned(
      left: 0,
      top: _dividerTop * scale,
      width: _panelWidth * scale,
      height: _dividerHeight * scale,
      child: ColoredBox(color: _panelStroke),
    );
  }

  // ── Quantity + ADD button cluster ────────────────────────────────────────

  Widget _buildQuantity() {
    return Positioned(
      left: _qtyLeft * scale,
      top: quantityTop * scale,
      width: _qtyWidth * scale,
      height: quantityLines * _qtyLineHeight * scale,
      child: Text(
        product.quantity,
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: _qtyFontSize * scale,
          fontWeight: FontWeight.w600, // Poppins SemiBold
          height: _qtyLineHeight / _qtyFontSize, // 33 / 24
          color: _qtyColor,
        ),
      ),
    );
  }

  Widget _buildAddControls(BuildContext context) {
    final bool hasOptions = product.optionsCount != null;
    final double labelTop =
        (hasOptions ? _addLabelTopWithOptions : _addLabelTopWithoutOptions) -
        _addButtonTop;
    return Positioned(
      left: _addButtonLeft * scale,
      top: _addButtonTop * scale,
      width: _addButtonWidth * scale,
      height: _addButtonHeight * scale,
      child: AddQuantityButton(
        productId: product.id,
        thumbnailAsset: product.image,
        productName: product.name,
        productPrice: product.price,
        productMrp: product.mrp,
        productUnit: product.quantity,
        controller: CartScope.read(context),
        borderColor: _addGreen,
        textColor: _addGreen,
        borderWidth: _addButtonStrokeWidth * scale,
        borderRadius: _addButtonRadius * scale,
        fontFamily: 'Poppins',
        fontSize: _addLabelFontSize * scale,
        fontWeight: FontWeight.w600,
        lineHeight: _addLabelLineHeight * scale,
        optionsCount: product.optionsCount,
        optionsFontSize: _optionsFontSize * scale,
        addLabelTopInset: labelTop * scale,
        optionsTopInset: (_optionsTop - _addButtonTop) * scale,
        optionsHeight: _optionsHeight * scale,
        optionsHorizontalInset: (_optionsLeft - _addButtonLeft) * scale,
        optionsTint: _optionsTint,
        optionsTextColor: _mutedColor,
        optionsRadius: _optionsRadius * scale,
      ),
    );
  }

  // ── Price row ────────────────────────────────────────────────────────────

  List<Widget> _buildPriceDrop() {
    return <Widget>[
      Positioned(
        left: 0,
        top: _priceTop * scale,
        width: _priceHighlightWidth * scale,
        height: _priceHighlightHeight * scale,
        child: Image.asset(_priceHighlightAsset, fit: BoxFit.fill),
      ),
    ];
  }

  Widget _buildPrice() {
    return Positioned(
      left: priceLeft * scale,
      top: _priceTop * scale,
      child: Text(
        product.price,
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: _priceFontSize * scale,
          fontWeight: FontWeight.w600, // Poppins SemiBold
          height: _priceLineHeight / _priceFontSize, // 58 / 48
          letterSpacing: _priceLetterSpacing * scale,
          color: _headingColor,
        ),
      ),
    );
  }

  Widget _buildMrp() {
    return Positioned(
      left: mrpLeft * scale,
      top: _mrpTop * scale,
      child: Text(
        product.mrp!,
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: _mrpFontSize * scale,
          fontWeight: FontWeight.w400, // Poppins Regular
          height: _mrpLineHeight / _mrpFontSize, // 36 / 24
          color: _mutedColor,
          decoration: TextDecoration.lineThrough,
        ),
      ),
    );
  }

  Widget _buildDiscount() {
    return Positioned(
      left: 0,
      top: _discountTop * scale,
      width: _discountWidth * scale,
      height: _discountHeight * scale,
      child: Text(
        product.discount!,
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: _discountFontSize * scale,
          fontWeight: FontWeight.w600, // Poppins SemiBold
          height: _discountLineHeight / _discountFontSize, // 36 / 26
          color: _discountColor,
        ),
      ),
    );
  }

  Widget _buildName() {
    return Positioned(
      left: 0,
      top: nameTop * scale,
      width: _nameWidth * scale,
      height: nameLines * _nameLineHeight * scale,
      child: Text(
        product.name,
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: _nameFontSize * scale,
          fontWeight: FontWeight.w500, // Poppins Medium
          height: _nameLineHeight / _nameFontSize, // 38 / 30
          color: _nameColor,
        ),
      ),
    );
  }

  // ── Badge ────────────────────────────────────────────────────────────────

  List<Widget> _buildBadge() {
    return <Widget>[
      _box(
        left: 0,
        top: _badgeTop,
        width: _badgeWidth,
        height: _badgeHeight,
        decoration: BoxDecoration(
          color: _badgeFill,
          borderRadius: BorderRadius.circular(_badgeRadius * scale),
          border: Border.all(
            color: _badgeStroke,
            width: _badgeStrokeWidth * scale,
          ),
        ),
      ),
      Positioned(
        left: _badgeLabelLeft * scale,
        top: _badgeLabelTop * scale,
        child: Text(
          product.badge!,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: _badgeLabelFontSize * scale,
            fontWeight: FontWeight.w500, // Poppins Medium
            height: _badgeLabelLineHeight / _badgeLabelFontSize, // 34 / 25
            color: _badgeLabelColor,
          ),
        ),
      ),
    ];
  }

  // ── Delivery + low stock rows ────────────────────────────────────────────

  List<Widget> _buildDelivery() {
    return <Widget>[
      Positioned(
        left: 0,
        top: (deliveryTextTop + _deliveryIconTopOffset) * scale,
        width: _deliveryIconSize * scale,
        height: _deliveryIconSize * scale,
        child: Image.asset(_clockAsset, fit: BoxFit.fill),
      ),
      Positioned(
        left: _deliveryTextLeft * scale,
        top: deliveryTextTop * scale,
        child: _mutedSemiBoldText(product.delivery),
      ),
    ];
  }

  List<Widget> _buildLowStock() {
    return <Widget>[
      Positioned(
        left: _lowStockIconLeft * scale,
        top: (deliveryTextTop + _lowStockIconTopOffset) * scale,
        width: _lowStockIconWidth * scale,
        height: _lowStockIconHeight * scale,
        child: Image.asset(_lowStockAsset, fit: BoxFit.fill),
      ),
      Positioned(
        left: _lowStockTextLeft * scale,
        top: deliveryTextTop * scale,
        child: _mutedSemiBoldText(product.lowStock!),
      ),
    ];
  }

  Widget _mutedSemiBoldText(String text) {
    return Text(
      text,
      style: TextStyle(
        fontFamily: 'Poppins',
        fontSize: _deliveryFontSize * scale,
        fontWeight: FontWeight.w600, // Poppins SemiBold
        height: _deliveryLineHeight / _deliveryFontSize, // 32 / 22
        color: _mutedColor,
      ),
    );
  }

  // ── Helpers ──────────────────────────────────────────────────────────────

  /// Positioned box with a [BoxDecoration] at design-unit coordinates.
  Widget _box({
    required double left,
    required double top,
    required double width,
    required double height,
    required BoxDecoration decoration,
  }) {
    return Positioned(
      left: left * scale,
      top: top * scale,
      width: width * scale,
      height: height * scale,
      child: DecoratedBox(decoration: decoration),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Section view — data-driven renderer
// ─────────────────────────────────────────────────────────────────────────────

/// Design-unit X positions of the 3 grid columns (Figma card frames at
/// x = 33 / 382 / 731 in the 1080px-wide section).
const List<double> _kColumnX = <double>[33, 382, 731];

/// Data-driven renderer for the Top buys section — an exact copy of
/// `ProductRecommendationView` from the ice-cream section (Figma file
/// `bottom_data`, page `Page 2`, root frame `5:2`, 1080 × 1910).
///
/// Everything visible comes from [TopBuysRepository]: the heading
/// title/subtitle, the product list (count, order, visibility, every field
/// of every card), the footer label, previews and bottom padding. Nothing
/// is hardcoded here, so the same widget keeps working when the local
/// repository is replaced by the future Laravel REST API repository.
///
/// Figma geometry at the 1080px reference width (design units, scaled by
/// `renderedWidth / 1080`):
/// - Title `5:11`: Poppins Bold 40px / 52px, letter-spacing −0.4px,
///   #363636, at (32, 19).
/// - Subtitle `5:12`: Poppins Regular 30px / 42px, #363636, at (32, 79).
/// - Card grid: 3 columns at x = 33 / 382 / 731 (326px cards), row 1 at
///   y = 150, rows 29px apart (row 1 bottom 930 → row 2 top 959).
/// - Footer `5:10`: 1014 × 117 at (33, 1773) — 39px below the last row —
///   #F8F9FD, stroke #E6E9EE 2px INSIDE, radius 22, with three overlapping
///   84px preview circles at (271 / 312 / 355, 17), the label
///   Poppins Medium 30px / 42px #404B83 at (463, 37) and a 14 × 25 arrow
///   at (726, 47).
/// - Section bottom padding comes from the section data (20px).
///
/// Async states for the future API integration are built in: a loading
/// skeleton, an empty state and an error state with retry. The state
/// placeholders use neutral UI (no Figma counterpart exists for them).
class TopBuysSectionView extends StatefulWidget {
  const TopBuysSectionView({
    super.key,
    required this.sectionId,
    required this.repository,
    this.referenceWidth = 1080.0,
  });

  /// Which recommendation to load from the repository.
  final String sectionId;

  /// Injectable data source — swap local ↔ API without touching the UI.
  final TopBuysRepository repository;

  /// Figma reference width the geometry constants are expressed in.
  final double referenceWidth;

  @override
  State<TopBuysSectionView> createState() => _TopBuysSectionViewState();
}

class _TopBuysSectionViewState extends State<TopBuysSectionView> {
  late Future<TopBuysRecommendation?> _future;

  @override
  void initState() {
    super.initState();
    _future = widget.repository.loadRecommendation(widget.sectionId);
  }

  @override
  void didUpdateWidget(TopBuysSectionView oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Reload when the data source or the section id changes — this is what
    // makes switching local → API repository possible without rebuilding
    // the widget tree.
    if (oldWidget.repository != widget.repository ||
        oldWidget.sectionId != widget.sectionId) {
      _future = widget.repository.loadRecommendation(widget.sectionId);
    }
  }

  void _retry() {
    setState(() {
      _future = widget.repository.loadRecommendation(widget.sectionId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width =
            constraints.maxWidth.isFinite && constraints.maxWidth > 0
            ? constraints.maxWidth
            : widget.referenceWidth;
        final double scale = width / widget.referenceWidth;

        return FutureBuilder<TopBuysRecommendation?>(
          future: _future,
          builder:
              (
                BuildContext context,
                AsyncSnapshot<TopBuysRecommendation?> snapshot,
              ) {
                // ── Loading (future API) ───────────────────────────────────
                if (snapshot.connectionState != ConnectionState.done) {
                  return SkeletonShimmerScope(
                    child: _LoadingSkeleton(scale: scale),
                  );
                }
                // ── Error (future API) ─────────────────────────────────────
                if (snapshot.hasError) {
                  return _ErrorState(onRetry: _retry);
                }
                // ── Unknown section id ─────────────────────────────────────
                final TopBuysRecommendation? recommendation = snapshot.data;
                if (recommendation == null) {
                  return const _EmptyState(message: 'Section not available');
                }
                // ── Empty (future API) ─────────────────────────────────────
                final List<TopBuysProduct> products =
                    recommendation.visibleProducts;
                if (products.isEmpty) {
                  return const _EmptyState(
                    message: 'No recommendations available',
                  );
                }
                // ── Ready: exact Figma layout ──────────────────────────────
                return _TopBuysContent(
                  recommendation: recommendation,
                  products: products,
                  scale: scale,
                );
              },
        );
      },
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Ready state — pixel-exact Figma layout
// ─────────────────────────────────────────────────────────────────────────────

/// Splits the visible products into rows of [_kColumnX.length] cards.
List<List<TopBuysProduct>> _rowsOf(List<TopBuysProduct> products) {
  final List<List<TopBuysProduct>> rows = <List<TopBuysProduct>>[];
  final int columns = _kColumnX.length;
  for (int i = 0; i < products.length; i += columns) {
    final int end = i + columns <= products.length
        ? i + columns
        : products.length;
    rows.add(products.sublist(i, end));
  }
  return rows;
}

class _TopBuysContent extends StatelessWidget {
  const _TopBuysContent({
    required this.recommendation,
    required this.products,
    required this.scale,
  });

  final TopBuysRecommendation recommendation;
  final List<TopBuysProduct> products;
  final double scale;

  // Heading constants (5:11 / 5:12).
  static const double _headingLeft = 32;
  static const double _titleTop = 19;
  static const double _titleFontSize = 40;
  static const double _titleLineHeight = 52;
  static const double _titleLetterSpacing = -0.4;
  static const double _subtitleTop = 79;
  static const double _subtitleFontSize = 30;
  static const double _subtitleLineHeight = 42;
  static const Color _headingColor = Color(0xFF363636);

  // Grid constants (5:4–5:9).
  static const double _gridTop = 150; // = title top 19 + 52 + 8 + 42 + 29
  static const double _rowGap = 29;

  // Last row → footer gap (39).
  static const double _footerGap = 39; // last row bottom 1734 → footer 1773

  @override
  Widget build(BuildContext context) {
    final List<List<TopBuysProduct>> rows = _rowsOf(products);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        // ── Title box top offset (19) ──────────────────────────────────
        SizedBox(height: _titleTop * scale),
        // ── Section title (5:11) ───────────────────────────────────────
        Padding(
          padding: EdgeInsets.only(left: _headingLeft * scale),
          child: Text(
            recommendation.title,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: _titleFontSize * scale,
              fontWeight: FontWeight.w700, // Poppins Bold
              height: _titleLineHeight / _titleFontSize, // 52 / 40
              letterSpacing: _titleLetterSpacing * scale,
              color: _headingColor,
            ),
          ),
        ),
        // ── Title → subtitle gap (79 − 19 − 52 = 8) ────────────────────
        SizedBox(height: (_subtitleTop - _titleTop - _titleLineHeight) * scale),
        // ── Section subtitle (5:12) ────────────────────────────────────
        Padding(
          padding: EdgeInsets.only(left: _headingLeft * scale),
          child: Text(
            recommendation.subtitle,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: _subtitleFontSize * scale,
              fontWeight: FontWeight.w400, // Poppins Regular
              height: _subtitleLineHeight / _subtitleFontSize, // 42 / 30
              color: _headingColor,
            ),
          ),
        ),
        // ── Subtitle → row 1 gap (150 − 79 − 42 = 29) ──────────────────
        SizedBox(
          height: (_gridTop - _subtitleTop - _subtitleLineHeight) * scale,
        ),
        // ── Card rows, 29px apart ──────────────────────────────────────
        for (int i = 0; i < rows.length; i++) ...<Widget>[
          if (i > 0) SizedBox(height: _rowGap * scale),
          _TopBuysRow(products: rows[i], scale: scale),
        ],
        // ── Last row → footer gap (39) ─────────────────────────────────
        SizedBox(height: _footerGap * scale),
        // ── Footer (5:10) ──────────────────────────────────────────────
        _TopBuysFooterBar(recommendation: recommendation, scale: scale),
        // ── Section bottom padding (20, from the section data) ────────
        SizedBox(height: recommendation.bottomPadding * scale),
      ],
    );
  }
}

class _TopBuysRow extends StatelessWidget {
  const _TopBuysRow({required this.products, required this.scale});

  final List<TopBuysProduct> products;
  final double scale;

  @override
  Widget build(BuildContext context) {
    // Row height = tallest card in the row (matches the Figma row heights:
    // 780 for row 1, 775 for row 2).
    double rowHeight = 0;
    for (final TopBuysProduct product in products) {
      if (product.cardHeight > rowHeight) {
        rowHeight = product.cardHeight;
      }
    }

    return SizedBox(
      height: rowHeight * scale,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          for (int i = 0; i < products.length && i < _kColumnX.length; i++)
            Positioned(
              left: _kColumnX[i] * scale,
              top: 0,
              child: TopBuysProductCard(product: products[i], scale: scale),
            ),
        ],
      ),
    );
  }
}

class _TopBuysFooterBar extends StatelessWidget {
  const _TopBuysFooterBar({required this.recommendation, required this.scale});

  final TopBuysRecommendation recommendation;
  final double scale;

  // Footer constants (5:10).
  static const double _footerLeft = 33;
  static const double _footerWidth = 1014;
  static const double _footerHeight = 117;
  static const double _footerRadius = 22;
  static const double _footerStrokeWidth = 2;
  static const Color _footerFill = Color(0xFFF8F9FD);
  static const Color _footerStroke = Color(0xFFE6E9EE);
  static const double _previewSize = 84;
  static const double _previewTop = 17;
  static const List<double> _previewLefts = <double>[271, 312, 355];
  static const double _footerLabelLeft = 463;
  static const double _footerLabelTop = 37;
  static const double _footerLabelFontSize = 30;
  static const double _footerLabelLineHeight = 42;
  static const Color _footerLabelColor = Color(0xFF404B83);
  static const double _footerArrowLeft = 726;
  static const double _footerArrowTop = 47;
  static const double _footerArrowWidth = 14;
  static const double _footerArrowHeight = 25;
  static const String _footerArrowAsset =
      'assets/shop/recommendations/rec_see_all_arrow.png';

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => openProductListScreen(context),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        height: _footerHeight * scale,
        child: Stack(
          clipBehavior: Clip.none,
          children: <Widget>[
            Positioned(
              left: _footerLeft * scale,
              top: 0,
              width: _footerWidth * scale,
              height: _footerHeight * scale,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: _footerFill,
                  borderRadius: BorderRadius.circular(_footerRadius * scale),
                  border: Border.all(
                    color: _footerStroke,
                    width: _footerStrokeWidth * scale,
                  ),
                ),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: <Widget>[
                    // ── Overlapping product previews ────────────────────
                    for (
                      int i = 0;
                      i < recommendation.footerPreviews.length &&
                          i < _previewLefts.length;
                      i++
                    )
                      Positioned(
                        left: _previewLefts[i] * scale,
                        top: _previewTop * scale,
                        width: _previewSize * scale,
                        height: _previewSize * scale,
                        child: TopBuysProductImage(
                          source: recommendation.footerPreviews[i],
                          fit: BoxFit.fill,
                        ),
                      ),
                    // ── Label (5:174) ───────────────────────────────────
                    Positioned(
                      left: _footerLabelLeft * scale,
                      top: _footerLabelTop * scale,
                      child: Text(
                        recommendation.footerLabel,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: _footerLabelFontSize * scale,
                          fontWeight: FontWeight.w500, // Poppins Medium
                          height:
                              _footerLabelLineHeight /
                              _footerLabelFontSize, // 42 / 30
                          color: _footerLabelColor,
                        ),
                      ),
                    ),
                    // ── Arrow (5:175) ───────────────────────────────────
                    Positioned(
                      left: _footerArrowLeft * scale,
                      top: _footerArrowTop * scale,
                      width: _footerArrowWidth * scale,
                      height: _footerArrowHeight * scale,
                      child: Image.asset(_footerArrowAsset, fit: BoxFit.fill),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Loading / empty / error states (future API integration — no Figma
// counterpart; neutral styling built from the design palette)
// ─────────────────────────────────────────────────────────────────────────────

class _LoadingSkeleton extends StatelessWidget {
  const _LoadingSkeleton({required this.scale});

  final double scale;

  static const double _height = 1910; // design height of the section
  Widget _boneBox(
    double left,
    double top,
    double width,
    double height,
    double radius,
  ) {
    return Positioned(
      left: left * scale,
      top: top * scale,
      width: width * scale,
      height: height * scale,
      child: SkeletonBox(
        width: width * scale,
        height: height * scale,
        borderRadius: BorderRadius.circular(radius * scale),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _height * scale,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          // Heading placeholders (32, 19, 420 × 52) and (32, 79, 340 × 42)
          _boneBox(32, 19, 420, 52, 8),
          _boneBox(32, 79, 340, 42, 8),
          // Two rows of card placeholders at the exact grid positions
          for (final double top in <double>[150, 959])
            for (final double left in _kColumnX)
              _boneBox(left, top, 326, top == 150 ? 780 : 775, 29),
          // Footer placeholder
          _boneBox(33, 1773, 1014, 117, 22),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160,
      child: Center(
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 14, color: Color(0xFF596477)),
        ),
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const Icon(Icons.cloud_off, size: 40, color: Color(0xFF969CA9)),
            const SizedBox(height: 12),
            const Text(
              "Couldn't load recommendations",
              style: TextStyle(fontSize: 14, color: Color(0xFF596477)),
            ),
            const SizedBox(height: 4),
            TextButton(onPressed: onRetry, child: const Text('Retry')),
          ],
        ),
      ),
    );
  }
}
