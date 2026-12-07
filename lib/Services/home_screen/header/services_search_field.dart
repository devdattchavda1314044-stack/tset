import 'package:flutter/material.dart';

import 'services_animated_search_placeholder.dart';
import 'services_mic_icon.dart';
import 'services_search_divider.dart';
import 'services_search_icon.dart';

/// Services header search field matching the Shop Category header.
///
/// Mirrors Figma node 98:35: 374 x 50 px, white, 12 px corner radius, 12 px
/// horizontal padding, 11 px item spacing, with search icon, animated
/// placeholder, divider and microphone icon.
class ServicesSearchField extends StatelessWidget {
  const ServicesSearchField({
    super.key,
    this.placeholder = 'Search "healthy snacks"',
    this.onTap,
    this.onMicTap,
    this.height = referenceHeight,
    this.animatePlaceholder = true,
  });

  /// Retained for API compatibility. The textbox displays the rotating
  /// [kServicesAnimatedSearchPlaceholders] sequence via
  /// [ServicesAnimatedSearchPlaceholder].
  final String placeholder;
  final VoidCallback? onTap;
  final VoidCallback? onMicTap;
  final double height;

  /// False while a duplicate/hidden copy of the textbox (e.g. a scrolled-out
  /// header behind a sticky bar) must not run its own rotation clock.
  final bool animatePlaceholder;

  static const double referenceWidth = 374.0;
  static const double referenceHeight = 50.0;
  static const double cornerRadius = 12.0;
  static const double horizontalPadding = 12.0;
  static const double itemSpacing = 11.0;
  static const Color backgroundColor = Colors.white;

  /// Hairline outline that keeps the white field distinguishable from the
  /// pure-white header behind it.
  static const Color outlineColor = Color(0xFFE5E7EB);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor,
        border: Border.all(color: outlineColor),
        borderRadius: BorderRadius.circular(cornerRadius),
      ),
      clipBehavior: Clip.hardEdge,
      padding: const EdgeInsets.symmetric(horizontal: horizontalPadding),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ServicesSearchIcon(onTap: onTap),
          const SizedBox(width: itemSpacing),
          Expanded(
            child: GestureDetector(
              onTap: onTap,
              behavior: HitTestBehavior.opaque,
              child: ServicesAnimatedSearchPlaceholder(
                enabled: animatePlaceholder,
              ),
            ),
          ),
          const SizedBox(width: itemSpacing),
          const ServicesSearchDivider(),
          const SizedBox(width: itemSpacing),
          ServicesMicIcon(onTap: onMicTap),
        ],
      ),
    );
  }
}
