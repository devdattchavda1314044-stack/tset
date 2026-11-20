/// Data model for one category card inside the Shop "category sections"
/// (Grocery & Kitchen, Snacks & Drinks, Beauty & Personal Care).
///
/// Source of truth: Figma file `bottom_data`, page `Page 1`, root frame
/// `2:2` ("Category sections", 1080 × 2064). Each instance maps to one card
/// frame (e.g. `2:7` "Vegetables & Fruits") plus its artwork rectangle
/// (e.g. `2:8`).
///
/// The model is transport-agnostic so the same UI can be fed from the
/// bundled Figma data today and from the future Laravel REST API
/// (MySQL-backed) tomorrow. [fromJson] accepts today's asset paths
/// (`assets/...`) as well as future network URLs (`https://...`); the image
/// widget picks asset or network rendering from the scheme, so the UI never
/// needs to change.
class ShopCategory {
  /// Stable identifier — the Figma card node id locally, a database id via
  /// the API.
  final String id;

  /// Display label exactly as it must be rendered.
  ///
  /// The local data keeps Figma's explicit line breaks (e.g.
  /// `Vegetables &\nFruits`); the API may supply plain text, which the UI
  /// wraps naturally. Nothing is "fixed up" downstream — see the preserved
  /// verbatim `Beauty &` label of card `2:76`.
  final String name;

  /// Image source: local asset path or absolute http(s) URL.
  final String image;

  /// Visibility flag. Hidden categories are skipped by the section view, so
  /// visibility can be toggled by the data source without touching widgets.
  final bool visible;

  const ShopCategory({
    required this.id,
    required this.name,
    required this.image,
    this.visible = true,
  });

  ShopCategory copyWith({String? id, String? name, String? image, bool? visible}) {
    return ShopCategory(
      id: id ?? this.id,
      name: name ?? this.name,
      image: image ?? this.image,
      visible: visible ?? this.visible,
    );
  }

  factory ShopCategory.fromJson(Map<String, dynamic> json) {
    return ShopCategory(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      image: json['image']?.toString() ?? '',
      visible: json['visible'] is bool ? json['visible'] as bool : true,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{'id': id, 'name': name, 'image': image, 'visible': visible};
  }

  @override
  bool operator ==(Object other) {
    return other is ShopCategory &&
        other.id == id &&
        other.name == name &&
        other.image == image &&
        other.visible == visible;
  }

  @override
  int get hashCode => Object.hash(id, name, image, visible);

  @override
  String toString() => 'ShopCategory($id, $name, visible: $visible)';
}
