import 'package:flutter/material.dart';

import '../../weekend_party_deals/party_collection_data.dart';
import '../../weekend_party_deals/party_collection_tab.dart';
import 'deal_of_day_data.dart';

/// Collection tabs for the Startup "Deal of Day" section.
///
/// Same layout and behavior as the Home Screen Party Collections section,
/// driven by the independent [DealOfDayCollections] data.
class DealOfDayCollectionsSection extends StatefulWidget {
  const DealOfDayCollectionsSection({
    super.key,
    this.onTabSelected,
    this.initialIndex = 0,
  });

  final ValueChanged<int>? onTabSelected;
  final int initialIndex;

  static const double referenceWidth = 400;
  static const double referenceHeight = 82;

  @override
  State<DealOfDayCollectionsSection> createState() =>
      _DealOfDayCollectionsSectionState();
}

class _DealOfDayCollectionsSectionState
    extends State<DealOfDayCollectionsSection> {
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
  }

  void _onTabTap(int index) {
    if (_selectedIndex == index) return;
    setState(() {
      _selectedIndex = index;
    });
    widget.onTabSelected?.call(index);
  }

  @override
  Widget build(BuildContext context) {
    final List<PartyCollectionData> collections = DealOfDayCollections.items;

    return LayoutBuilder(
      builder: (context, constraints) {
        final double scale =
            constraints.maxWidth / DealOfDayCollectionsSection.referenceWidth;

        // Design widths: selected 136, unselected 112.
        final List<double> designWidths = List<double>.generate(
          collections.length,
          (int i) => _selectedIndex == i ? 136.0 : 112.0,
        );
        final double totalDesignWidth =
            designWidths.fold<double>(0, (double sum, double w) => sum + w);

        final double availableWidth = constraints.maxWidth;
        final List<double> widths = designWidths
            .map((double w) => (w / totalDesignWidth) * availableWidth)
            .toList();

        final List<double> lefts = <double>[0.0];
        for (int i = 1; i < widths.length; i++) {
          lefts.add(lefts[i - 1] + widths[i - 1]);
        }

        return SizedBox(
          width: constraints.maxWidth,
          height: DealOfDayCollectionsSection.referenceHeight * scale,
          child: ColoredBox(
            color: const Color(0xFFFFF1D0),
            child: Stack(
              clipBehavior: Clip.hardEdge,
              children: <Widget>[
                for (int i = 0; i < collections.length; i++)
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeInOut,
                    left: lefts[i],
                    top: (_selectedIndex == i ? 4 : 8) * scale,
                    child: GestureDetector(
                      onTap: () => _onTabTap(i),
                      behavior: HitTestBehavior.opaque,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        curve: Curves.easeInOut,
                        width: widths[i],
                        child: PartyCollectionTab(
                          data: PartyCollectionData(
                            startingPrice: collections[i].startingPrice,
                            name: collections[i].name,
                            thumbnailAsset: collections[i].thumbnailAsset,
                            width: _selectedIndex == i ? 136.0 : 112.0,
                            selected: _selectedIndex == i,
                          ),
                          scale: scale,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
