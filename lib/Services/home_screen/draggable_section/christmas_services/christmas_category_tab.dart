import 'package:flutter/material.dart';

import 'christmas_service_category.dart';
import 'christmas_services_style.dart';

/// Icon and label for one category tab.
///
/// The surrounding arch is painted for the whole strip by
/// `ChristmasCategoryStripPainter`, so this widget only positions the content
/// inside its tab slot.
class ChristmasCategoryTab extends StatelessWidget {
  const ChristmasCategoryTab({
    super.key,
    required this.category,
    required this.selected,
    required this.scale,
  });

  final ChristmasServiceCategory category;
  final bool selected;
  final double scale;

  double get _height =>
      (selected
          ? ChristmasServicesStyle.selectedTabHeight
          : ChristmasServicesStyle.tabHeight) *
      scale;

  @override
  Widget build(BuildContext context) {
    final Color labelColor = selected
        ? Colors.white
        : ChristmasServicesStyle.cream;

    return Semantics(
      button: true,
      selected: selected,
      label: category.name,
      child: SizedBox(
        width: ChristmasServicesStyle.tabWidth * scale,
        height: _height,
        child: Padding(
          padding: EdgeInsets.only(
            left: 8 * scale,
            right: 8 * scale,
            top: 4 * scale,
            bottom: 4 * scale,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              _CategoryBadge(
                iconKey: category.iconKey,
                selected: selected,
                scale: scale,
              ),
              SizedBox(width: 6 * scale),
              Expanded(
                child: _CategoryLabel(
                  name: category.name,
                  color: labelColor,
                  selected: selected,
                  scale: scale,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryLabel extends StatelessWidget {
  const _CategoryLabel({
    required this.name,
    required this.color,
    required this.selected,
    required this.scale,
  });

  final String name;
  final Color color;
  final bool selected;
  final double scale;

  @override
  Widget build(BuildContext context) {
    // Multi-word names wrap naturally at spaces. Single words such as
    // "Photographers" cannot break cleanly, so they shrink slightly instead of
    // splitting mid-word.
    final bool isSingleWord = !name.contains(' ');
    final Widget label = Text(
      name,
      maxLines: isSingleWord ? 1 : 2,
      softWrap: !isSingleWord,
      overflow: TextOverflow.ellipsis,
      textHeightBehavior: const TextHeightBehavior(
        applyHeightToFirstAscent: false,
        applyHeightToLastDescent: false,
      ),
      style: TextStyle(
        fontFamily: 'Inter',
        fontSize: (selected ? 10.2 : 9.8) * scale,
        fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
        height: 1.18,
        letterSpacing: 0,
        color: color,
      ),
    );

    if (!isSingleWord) {
      return label;
    }

    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: label,
    );
  }
}

class _CategoryBadge extends StatelessWidget {
  const _CategoryBadge({
    required this.iconKey,
    required this.selected,
    required this.scale,
  });

  final String iconKey;
  final bool selected;
  final double scale;

  @override
  Widget build(BuildContext context) {
    final double size = 32 * scale;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const RadialGradient(
          center: Alignment(-0.25, -0.35),
          radius: 0.95,
          colors: <Color>[
            ChristmasServicesStyle.badgeTop,
            ChristmasServicesStyle.badgeDeep,
          ],
        ),
        border: Border.all(
          color: ChristmasServicesStyle.gold.withValues(
            alpha: selected ? 1 : 0.72,
          ),
          width: 1 * scale,
        ),
        boxShadow: selected
            ? <BoxShadow>[
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.22),
                  blurRadius: 5 * scale,
                  offset: Offset(0, 1.5 * scale),
                ),
              ]
            : null,
      ),
      alignment: Alignment.center,
      child: Icon(
        _iconFor(iconKey),
        size: 18 * scale,
        color: selected
            ? ChristmasServicesStyle.goldLight
            : ChristmasServicesStyle.gold.withValues(alpha: 0.9),
      ),
    );
  }
}

IconData _iconFor(String iconKey) {
  switch (iconKey) {
    case 'workspace_premium':
      return Icons.workspace_premium_rounded;
    case 'content_cut':
      return Icons.content_cut_rounded;
    case 'laptop_mac':
      return Icons.laptop_mac_rounded;
    case 'electrical_services':
      return Icons.electrical_services_rounded;
    case 'plumbing':
      return Icons.plumbing_rounded;
    case 'carpenter':
      return Icons.carpenter_rounded;
    case 'photo_camera':
      return Icons.photo_camera_rounded;
    case 'event_available':
      return Icons.event_available_rounded;
    case 'cleaning_services':
      return Icons.cleaning_services_rounded;
    case 'home_repair_service':
    default:
      return Icons.home_repair_service_rounded;
  }
}
