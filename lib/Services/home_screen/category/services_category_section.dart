import 'package:flutter/material.dart';

import 'services_category_data.dart';
import 'services_category_item.dart';

/// 4-column Services category grid with a collapsed 3-row layout.
///
/// The first 11 categories plus the "Show More" tile fill the initial 3x4
/// grid. Tapping "Show More" reveals every remaining category in the data
/// source, and tapping it again returns to the compact layout. All 16 data
/// items stay in [ServicesCategoryData.items]; only the visible slice changes.
class ServicesCategorySection extends StatefulWidget {
  const ServicesCategorySection({
    super.key,
    this.categories = ServicesCategoryData.items,
  });

  /// Flat white section background.
  static const Color backgroundColor = Color(0xFFFFFFFF);

  /// The reference grid is 4 columns wide.
  static const int crossAxisCount = 4;

  /// Number of categories visible before "Show More" is tapped.
  static const int collapsedCategoryCount = 11;

  /// Row height relative to one cell width. The old 0.94 ratio made every
  /// tile much taller than its icon + two-line label + optional badge, which
  /// read as large vertical gaps between rows even though mainAxisSpacing
  /// was already zero. 0.76 fits the tallest tile (two-line label + badge)
  /// without clipping and keeps every row evenly spaced.
  static const double rowHeightRatio = 0.76;

  final List<ServicesCategoryData> categories;

  @override
  State<ServicesCategorySection> createState() =>
      _ServicesCategorySectionState();
}

class _ServicesCategorySectionState extends State<ServicesCategorySection> {
  bool _showAll = false;

  /// Collapsed: first 11 categories + the existing "Show More" tile as the
  /// 12th cell. Expanded: the untouched data source in its original order,
  /// which keeps "Show More" last so it can collapse the grid again.
  List<ServicesCategoryData> get _visibleCategories {
    final List<ServicesCategoryData> items = widget.categories;
    if (_showAll ||
        items.length <= ServicesCategorySection.collapsedCategoryCount + 1) {
      return items;
    }
    return <ServicesCategoryData>[
      ...items.take(ServicesCategorySection.collapsedCategoryCount),
      items.last,
    ];
  }

  void _toggleShowMore() {
    setState(() {
      _showAll = !_showAll;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<ServicesCategoryData> categories = _visibleCategories;
    final int lastIndex = categories.length - 1;
    final bool hasToggle =
        widget.categories.length >
        ServicesCategorySection.collapsedCategoryCount + 1;

    // Opaque white canvas for the complete section. The page background and
    // every grid gap inherit this exact #FFFFFF surface.
    return ColoredBox(
      color: ServicesCategorySection.backgroundColor,
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final double width = constraints.maxWidth.isFinite
              ? constraints.maxWidth
              : 400.0;
          final double cellWidth =
              width / ServicesCategorySection.crossAxisCount;

          return AnimatedSize(
            duration: const Duration(milliseconds: 260),
            curve: Curves.easeInOutCubic,
            alignment: Alignment.topCenter,
            child: GridView.count(
              crossAxisCount: ServicesCategorySection.crossAxisCount,
              shrinkWrap: true,
              primary: false,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              crossAxisSpacing: 0,
              mainAxisSpacing: 0,
              childAspectRatio: 1 / ServicesCategorySection.rowHeightRatio,
              children: <Widget>[
                for (int index = 0; index < categories.length; index++)
                  ServicesCategoryItem(
                    data: categories[index],
                    cellWidth: cellWidth,
                    onTap: hasToggle && index == lastIndex
                        ? _toggleShowMore
                        : null,
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
