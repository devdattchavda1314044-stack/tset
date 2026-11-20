import 'package:flutter/material.dart';

import 'party_collection_data.dart';
import 'party_collection_tab.dart';

class PartyCollectionsSection extends StatefulWidget {
  final ValueChanged<int>? onTabSelected;
  final int initialIndex;

  const PartyCollectionsSection({
    super.key,
    this.onTabSelected,
    this.initialIndex = 0,
  });

  static const double referenceWidth = 400;
  static const double referenceHeight = 82;

  static const List<PartyCollectionData> baseCollections = [
    PartyCollectionData(
      startingPrice: 'Starting at ₹39',
      name: 'Halloween\nSpecials',
      thumbnailAsset:
          'assets/shop/weekend_party_deals/collection_halloween.png',
      width: 112,
      selected: false,
    ),
    PartyCollectionData(
      startingPrice: 'Starting at ₹19',
      name: 'Candy\nCorner',
      thumbnailAsset:
          'assets/shop/weekend_party_deals/collection_candy_corner.png',
      width: 112,
      selected: false,
    ),
    PartyCollectionData(
      startingPrice: 'Starting at ₹49',
      name: 'Card Party\n& Poker Sets',
      thumbnailAsset:
          'assets/shop/weekend_party_deals/collection_card_party.png',
      width: 112,
      selected: false,
    ),
  ];

  @override
  State<PartyCollectionsSection> createState() =>
      _PartyCollectionsSectionState();
}

class _PartyCollectionsSectionState extends State<PartyCollectionsSection> {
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
    return LayoutBuilder(
      builder: (context, constraints) {
        final scale = constraints.maxWidth / PartyCollectionsSection.referenceWidth;

        // Design widths: selected 136, unselected 112
        // Total design width: 136 + 112 + 112 = 360
        // Proportional distribution across full available width
        final designWidths = List<double>.generate(3, (i) => _selectedIndex == i ? 136.0 : 112.0);
        final totalDesignWidth = designWidths.fold<double>(0, (sum, w) => sum + w);
        
        // Distribute full available width proportionally
        final availableWidth = constraints.maxWidth;
        final widths = designWidths.map((w) => (w / totalDesignWidth) * availableWidth).toList();
        
        // Calculate positions sequentially: each tab starts where previous ends
        final lefts = <double>[0.0];
        lefts.add(widths[0]);
        lefts.add(widths[0] + widths[1]);

        return SizedBox(
          width: constraints.maxWidth,
          height: PartyCollectionsSection.referenceHeight * scale,
          child: ColoredBox(
            color: const Color(0xFFFFF1D0),
            child: Stack(
              clipBehavior: Clip.hardEdge,
              children: [
                for (int i = 0; i < 3; i++)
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
                            startingPrice: PartyCollectionsSection
                                .baseCollections[i]
                                .startingPrice,
                            name: PartyCollectionsSection.baseCollections[i].name,
                            thumbnailAsset: PartyCollectionsSection
                                .baseCollections[i]
                                .thumbnailAsset,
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
