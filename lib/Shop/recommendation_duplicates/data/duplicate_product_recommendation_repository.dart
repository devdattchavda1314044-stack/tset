import 'duplicate_product_recommendation.dart';

/// Contract every data source of the duplicated Shop "Ice-cream product
/// recommendations" section must fulfil.
///
/// This is the repository interface of the independent second occurrence of
/// the Figma `bottom_data` → Page 2 frame `5:2` UI at the absolute end of
/// the Shop screen — deliberately separate from the first occurrence's
/// `ProductRecommendationRepository` in `lib/Shop/recommendations/data/`, so
/// the two sections can be fed from different sources if required.
///
/// The UI widgets (`DuplicateProductRecommendationView`,
/// `DuplicateRecommendationProductCard`, the section widget) depend only on
/// this interface and on the plain data models — never on a concrete
/// source. Today the app wires `LocalDuplicateProductRecommendationRepository`
/// (bundled Figma data + local assets); when the Laravel REST API goes live,
/// a remote repository implementing this same interface replaces it — the
/// widgets keep working unchanged:
///
/// ```dart
/// // Future switch — no UI rewrite:
/// DuplicateIceCreamRecommendationSection(repository: remoteRepository)
/// ```
///
/// The repository is injectable both at construction time and at runtime
/// (`DuplicateProductRecommendationView` reloads when the repository
/// instance changes).
abstract interface class DuplicateProductRecommendationRepository {
  /// All duplicate product recommendations in display order.
  Future<List<DuplicateProductRecommendation>> loadRecommendations();

  /// A single recommendation by [sectionId], or `null` when the source does
  /// not know the id. Throwing [DuplicateProductRecommendationLoadException]
  /// renders the section's error state.
  Future<DuplicateProductRecommendation?> loadRecommendation(String sectionId);
}

/// Thrown by repositories when a duplicate recommendation cannot be loaded
/// (network failure, API error, bad payload…). Rendered as the section
/// error state with a retry affordance.
class DuplicateProductRecommendationLoadException implements Exception {
  const DuplicateProductRecommendationLoadException(this.message, {this.cause});

  final String message;

  /// Optional wrapped error for logging/debugging.
  final Object? cause;

  @override
  String toString() {
    return 'DuplicateProductRecommendationLoadException: $message'
        '${cause != null ? ' (cause: $cause)' : ''}';
  }
}
