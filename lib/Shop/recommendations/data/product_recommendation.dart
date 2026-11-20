import 'recommendation_product.dart';

/// Data model for the Shop "Ice-cream product recommendations" section —
/// a heading (title + subtitle), the product card grid and the
/// "See all products" footer.
///
/// Source of truth: Figma file `bottom_data`, page `Page 2`, root frame
/// `5:2` ("Ice-cream product recommendations", 1080 × 1910) with the
/// heading frame `5:3` and the footer frame `5:10`.
///
/// Like [RecommendationProduct] this model is transport-agnostic: today it
/// is produced by `LocalProductRecommendationRepository`, tomorrow by the
/// Laravel REST API repository, without any change to the rendering
/// widgets.
class ProductRecommendation {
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
  final List<RecommendationProduct> products;

  /// Footer label exactly as rendered ("See all products").
  final String footerLabel;

  /// Footer preview image sources (local asset paths or future network
  /// URLs), rendered as the overlapping circles left of the label.
  final List<String> footerPreviews;

  /// Whitespace below the footer, in Figma design units at the 1080px
  /// reference width (20px: footer bottom 1890 → section bottom 1910).
  final double bottomPadding;

  const ProductRecommendation({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.products,
    required this.footerLabel,
    this.footerPreviews = const <String>[],
    this.bottomPadding = 20.0,
  });

  /// Products the section must render, in order — hidden ones excluded.
  List<RecommendationProduct> get visibleProducts {
    return <RecommendationProduct>[
      for (final RecommendationProduct product in products)
        if (product.visible) product,
    ];
  }

  ProductRecommendation copyWith({
    String? id,
    String? title,
    String? subtitle,
    List<RecommendationProduct>? products,
    String? footerLabel,
    List<String>? footerPreviews,
    double? bottomPadding,
  }) {
    return ProductRecommendation(
      id: id ?? this.id,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      products: products ?? this.products,
      footerLabel: footerLabel ?? this.footerLabel,
      footerPreviews: footerPreviews ?? this.footerPreviews,
      bottomPadding: bottomPadding ?? this.bottomPadding,
    );
  }

  factory ProductRecommendation.fromJson(Map<String, dynamic> json) {
    final Object? rawProducts = json['products'];
    final Object? rawPreviews = json['footer_previews'];
    return ProductRecommendation(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      subtitle: json['subtitle']?.toString() ?? '',
      products: rawProducts is List
          ? <RecommendationProduct>[
              for (final Object? item in rawProducts)
                if (item is Map<String, dynamic>)
                  RecommendationProduct.fromJson(item),
            ]
          : const <RecommendationProduct>[],
      footerLabel: json['footer_label']?.toString() ?? '',
      footerPreviews: rawPreviews is List
          ? <String>[for (final Object? item in rawPreviews) item?.toString() ?? '']
          : const <String>[],
      bottomPadding:
          json['bottom_padding'] is num ? (json['bottom_padding'] as num).toDouble() : 20.0,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'title': title,
      'subtitle': subtitle,
      'products': <Map<String, dynamic>>[
        for (final RecommendationProduct product in products) product.toJson(),
      ],
      'footer_label': footerLabel,
      'footer_previews': footerPreviews,
      'bottom_padding': bottomPadding,
    };
  }

  @override
  String toString() => 'ProductRecommendation($id, "$title", ${products.length} products)';
}
