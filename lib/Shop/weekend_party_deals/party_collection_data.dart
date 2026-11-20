import 'package:flutter/foundation.dart';

@immutable
class PartyCollectionData {
  const PartyCollectionData({
    required this.startingPrice,
    required this.name,
    required this.thumbnailAsset,
    required this.width,
    required this.selected,
  });

  final String startingPrice;
  final String name;
  final String thumbnailAsset;
  final double width;
  final bool selected;
}
