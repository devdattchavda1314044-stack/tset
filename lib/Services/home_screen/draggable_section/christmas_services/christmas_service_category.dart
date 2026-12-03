import 'package:flutter/foundation.dart';

/// A service category shown in the Christmas Services menu.
///
/// [iconKey] is intentionally a plain string so this model can come from an API
/// or database later. The UI maps the key to a Material icon.
@immutable
class ChristmasServiceCategory {
  const ChristmasServiceCategory({
    required this.id,
    required this.name,
    required this.iconKey,
  });

  final String id;
  final String name;
  final String iconKey;
}
