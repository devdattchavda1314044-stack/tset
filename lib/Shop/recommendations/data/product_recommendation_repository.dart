import 'product_recommendation.dart';

/// Contract every data source of the Shop "Ice-cream product
/// recommendations" section must fulfil.
///
/// The UI widgets (`ProductRecommendationView`, `RecommendationProductCard`,
/// the section widget) depend only on this interface and on the plain data
/// models — never on a concrete source. Today the app wires
/// `LocalProductRecommendationRepository` (bundled Figma data + local
/// assets); when the Laravel REST API goes live, a
/// `RemoteProductRecommendationRepository` implementing this same interface
/// replaces it — the widgets keep working unchanged:
///
/// ```dart
/// // Future switch — no UI rewrite:
/// IceCreamRecommendationSection(repository: remoteProductRecommendationRepository)
/// ```
///
/// The repository is injectable both at construction time and at runtime
/// (`ProductRecommendationView` reloads when the repository instance
/// changes).
abstract interface class ProductRecommendationRepository {
  /// All product recommendations in display order.
  Future<List<ProductRecommendation>> loadRecommendations();

  /// A single recommendation by [sectionId], or `null` when the source does
  /// not know the id. Throwing [ProductRecommendationLoadException] renders
  /// the section's error state.
  Future<ProductRecommendation?> loadRecommendation(String sectionId);
}

/// Thrown by repositories when a recommendation cannot be loaded (network
/// failure, API error, bad payload…). Rendered as the section error state
/// with a retry affordance.
class ProductRecommendationLoadException implements Exception {
  const ProductRecommendationLoadException(this.message, {this.cause});

  final String message;

  /// Optional wrapped error for logging/debugging.
  final Object? cause;

  @override
  String toString() {
    return 'ProductRecommendationLoadException: $message'
        '${cause != null ? ' (cause: $cause)' : ''}';
  }
}
