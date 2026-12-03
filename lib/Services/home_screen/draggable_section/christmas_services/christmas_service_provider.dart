import 'package:flutter/foundation.dart';

/// A service provider card shown in the Christmas Services section.
///
/// All fields are provider-agnostic data so a future API response can be mapped
/// directly to this model without changing any widget code.
@immutable
class ChristmasServiceProvider {
  const ChristmasServiceProvider({
    required this.id,
    required this.categoryId,
    required this.relatedLabel,
    required this.providerName,
    required this.serviceType,
    required this.description,
    required this.imageAssets,
    required this.rating,
    required this.reviewCount,
    required this.availability,
    this.startingPrice,
    this.tags = const <String>[],
    this.isSample = true,
  }) : assert(imageAssets.length > 0, 'A provider needs at least one image.');

  final String id;
  final String categoryId;

  /// Label for the card-level "view all related services" button.
  final String relatedLabel;

  final String providerName;
  final String serviceType;
  final String description;

  /// Local image paths for this card's independent carousel.
  final List<String> imageAssets;

  /// Starting price in whole rupees. Null means "contact for a quote".
  final int? startingPrice;

  final double rating;
  final int reviewCount;
  final String availability;
  final List<String> tags;

  /// True for the bundled preview data. The section displays a sample-data
  /// note so no value here is presented as verified business information.
  final bool isSample;
}
