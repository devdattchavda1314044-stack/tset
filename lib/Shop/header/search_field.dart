import 'package:flutter/material.dart';

import 'animated_search_placeholder.dart';
import 'mic_icon.dart';
import 'search_divider.dart';
import 'search_icon.dart';

/// Search field matching Figma node 98:35 ("Search field").
///
/// Inspected Figma Properties:
/// - Node ID: 98:35
/// - Reference Dimensions: 374 x 50 px (fixed / fixed)
/// - Position in Header (98:4): x: 13 px, y: 103 px
/// - Layout: Horizontal Row (auto-layout)
/// - Alignment: CrossAxisAlignment.center
/// - Padding: Left 12 px, Right 12 px, Top 0, Bottom 0
/// - Item spacing (gap): 11 px
/// - Background: Solid #FFFFFF (Colors.white)
/// - Corner radius: 12 px (BorderRadius.circular(12))
/// - Clip: Clip.hardEdge (clipsContent: true)
/// - No border, no drop shadow (verified in Figma)
///
/// Children:
/// 1. search (98:36) -> 21 x 21 px icon
/// 2. Search placeholder (98:38) -> Inter Regular 13px #333333 (Expanded / flexible)
/// 3. Divider (98:39) -> 1 x 19 px #F1F1F3
/// 4. mic (98:40) -> 17 x 17 px icon
class SearchField extends StatelessWidget {
  const SearchField({
    super.key,
    this.placeholder = 'Search "healthy snacks"',
    this.onTap,
    this.onMicTap,
    this.height = referenceHeight,
    this.animatePlaceholder = true,
  });

  /// Retained for API compatibility. The textbox now displays the rotating
  /// [kAnimatedSearchPlaceholders] sequence via [AnimatedSearchPlaceholder].
  final String placeholder;
  final VoidCallback? onTap;
  final VoidCallback? onMicTap;
  final double height;

  /// False while a duplicate/hidden copy of the textbox (e.g. the scrolled-out
  /// header behind the sticky bar) must not run its own rotation clock.
  final bool animatePlaceholder;

  static const double referenceWidth = 374.0;
  static const double referenceHeight = 50.0;
  static const double cornerRadius = 12.0;
  static const double horizontalPadding = 12.0;
  static const double itemSpacing = 11.0;
  static const Color backgroundColor = Colors.white;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(cornerRadius),
      ),
      clipBehavior: Clip.hardEdge,
      padding: const EdgeInsets.symmetric(horizontal: horizontalPadding),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SearchIcon(onTap: onTap),
          const SizedBox(width: itemSpacing),
          Expanded(
            child: GestureDetector(
              onTap: onTap,
              behavior: HitTestBehavior.opaque,
              child: AnimatedSearchPlaceholder(
                enabled: animatePlaceholder,
              ),
            ),
          ),
          const SizedBox(width: itemSpacing),
          const SearchDivider(),
          const SizedBox(width: itemSpacing),
          MicIcon(onTap: onMicTap),
        ],
      ),
    );
  }
}
