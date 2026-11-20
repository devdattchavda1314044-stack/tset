import 'category_section.dart';

/// Contract every data source of the Shop "category sections" must fulfil.
///
/// The UI widgets (`CategorySectionView`, `CategoryCard`, the three section
/// widgets) depend only on this interface and on the plain data models —
/// never on a concrete source. Today the app wires
/// `LocalCategorySectionRepository` (bundled Figma data + local assets);
/// when the Laravel REST API goes live, a `RemoteCategorySectionRepository`
/// implementing this same interface replaces it — the widgets keep working
/// unchanged:
///
/// ```dart
/// // Future switch — no UI rewrite:
/// GroceryKitchenSection(repository: remoteCategorySectionRepository)
/// ```
///
/// The repository is injectable both at construction time and at runtime
/// (`CategorySectionView` reloads when the repository instance changes).
abstract interface class CategorySectionRepository {
  /// All category sections in display order.
  Future<List<CategorySection>> loadSections();

  /// A single section by [sectionId], or `null` when the source does not
  /// know the id. Throwing [CategorySectionLoadException] renders the
  /// section's error state.
  Future<CategorySection?> loadSection(String sectionId);
}

/// Thrown by repositories when a section cannot be loaded (network failure,
/// API error, bad payload…). Rendered as the section error state with a
/// retry affordance.
class CategorySectionLoadException implements Exception {
  const CategorySectionLoadException(this.message, {this.cause});

  final String message;

  /// Optional wrapped error for logging/debugging.
  final Object? cause;

  @override
  String toString() {
    return 'CategorySectionLoadException: $message'
        '${cause != null ? ' (cause: $cause)' : ''}';
  }
}
