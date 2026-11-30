import 'package:flutter/material.dart';

class CategoryItem {
  const CategoryItem({
    required this.id,
    required this.name,
    required this.label,
    required this.assetPath,
    required this.nodeId,
    required this.thumbNodeId,
    required this.labelNodeId,
  });

  final String id;
  final String name;
  final String label;
  final String assetPath;
  final String nodeId;
  final String thumbNodeId;
  final String labelNodeId;
}

class CategoriesSection extends StatefulWidget {
  const CategoriesSection({
    super.key,
    this.categories = figmaCategories,
    this.initialSelectedIndex = 0,
    this.onCategorySelected,
  });

  final List<CategoryItem> categories;
  final int initialSelectedIndex;
  final void Function(int index, CategoryItem category)? onCategorySelected;

  static const double referenceWidth = 1080.0;
  static const double figmaCategoriesWidth = 236.37010192871094;
  static const double figmaCategoriesHeight = 3597.437744140625;
  static const double figmaDividerWidth = 1.9217082262039185;

  static const double itemHeight = 282.4910888671875;
  static const double thumbX = 34.59074783325195;
  static const double thumbTop = 36.512451171875;
  static const double thumbSize = 157.580078125;
  static const double thumbRadius = 78.7900390625;

  static const double labelX = 13.451957702636719;
  static const double labelTop = 205.62277221679688;
  static const double labelWidth = 205.62277221679688;
  static const double labelHeight = 66.0;
  static const double labelFontSize = 26.903915405273438;
  static const double labelLineHeight = 32.66904067993164;

  static const double indicatorWidth = 11.530248641967773;
  static const double indicatorRadius = 11.53024959564209;

  static const Color backgroundColor = Color(0xFFFFFFFF);
  static const Color verticalDividerColor = Color(0xFFECECF1);
  static const Color indicatorColor = Color(0xFF298512);
  static const Color selectedLabelColor = Color(0xFF303035);
  static const Color unselectedLabelColor = Color(0xFF667085);

  static const List<CategoryItem> uniqueCategories = <CategoryItem>[
    CategoryItem(
      id: 'candles_diya_more',
      name: 'Candles, Diya & More',
      label: 'Candles, Diya\n& More',
      assetPath: 'assets/offer/categories/candles_diya_more.png',
      nodeId: '3:68',
      thumbNodeId: '3:68',
      labelNodeId: '3:69',
    ),
    CategoryItem(
      id: 'bed_bath_linen',
      name: 'Bed & Bath Linen',
      label: 'Bed & Bath\nLinen',
      assetPath: 'assets/offer/categories/bed_bath_linen.png',
      nodeId: '3:70',
      thumbNodeId: '3:70',
      labelNodeId: '3:71',
    ),
    CategoryItem(
      id: 'aroma_diffusers',
      name: 'Aroma & Diffusers',
      label: 'Aroma &\nDiffusers',
      assetPath: 'assets/offer/categories/aroma_diffusers.png',
      nodeId: '3:72',
      thumbNodeId: '3:72',
      labelNodeId: '3:73',
    ),
    CategoryItem(
      id: 'bottles_flasks',
      name: 'Bottles & Flasks',
      label: 'Bottles &\nFlasks',
      assetPath: 'assets/offer/categories/bottles_flasks.png',
      nodeId: '3:74',
      thumbNodeId: '3:74',
      labelNodeId: '3:75',
    ),
    CategoryItem(
      id: 'dining_serveware',
      name: 'Dining And Serveware',
      label: 'Dining And\nServeware',
      assetPath: 'assets/offer/categories/dining_serveware.png',
      nodeId: '3:76',
      thumbNodeId: '3:76',
      labelNodeId: '3:77',
    ),
    CategoryItem(
      id: 'cookware_sets',
      name: 'Cookware & Sets',
      label: 'Cookware &\nSets',
      assetPath: 'assets/offer/categories/cookware_sets.png',
      nodeId: '3:78',
      thumbNodeId: '3:78',
      labelNodeId: '3:79',
    ),
  ];

  static const List<CategoryItem> figmaCategories = <CategoryItem>[
    CategoryItem(
      id: 'candles_diya_more_1',
      name: 'Candles, Diya & More',
      label: 'Candles, Diya\n& More',
      assetPath: 'assets/offer/categories/candles_diya_more.png',
      nodeId: '3:68',
      thumbNodeId: '3:68',
      labelNodeId: '3:69',
    ),
    CategoryItem(
      id: 'bed_bath_linen_1',
      name: 'Bed & Bath Linen',
      label: 'Bed & Bath\nLinen',
      assetPath: 'assets/offer/categories/bed_bath_linen.png',
      nodeId: '3:70',
      thumbNodeId: '3:70',
      labelNodeId: '3:71',
    ),
    CategoryItem(
      id: 'aroma_diffusers_1',
      name: 'Aroma & Diffusers',
      label: 'Aroma &\nDiffusers',
      assetPath: 'assets/offer/categories/aroma_diffusers.png',
      nodeId: '3:72',
      thumbNodeId: '3:72',
      labelNodeId: '3:73',
    ),
    CategoryItem(
      id: 'bottles_flasks_1',
      name: 'Bottles & Flasks',
      label: 'Bottles &\nFlasks',
      assetPath: 'assets/offer/categories/bottles_flasks.png',
      nodeId: '3:74',
      thumbNodeId: '3:74',
      labelNodeId: '3:75',
    ),
    CategoryItem(
      id: 'dining_serveware_1',
      name: 'Dining And Serveware',
      label: 'Dining And\nServeware',
      assetPath: 'assets/offer/categories/dining_serveware.png',
      nodeId: '3:76',
      thumbNodeId: '3:76',
      labelNodeId: '3:77',
    ),
    CategoryItem(
      id: 'cookware_sets_1',
      name: 'Cookware & Sets',
      label: 'Cookware &\nSets',
      assetPath: 'assets/offer/categories/cookware_sets.png',
      nodeId: '3:78',
      thumbNodeId: '3:78',
      labelNodeId: '3:79',
    ),
    CategoryItem(
      id: 'candles_diya_more_2',
      name: 'Candles, Diya & More',
      label: 'Candles, Diya\n& More',
      assetPath: 'assets/offer/categories/candles_diya_more.png',
      nodeId: '3:81',
      thumbNodeId: '3:68',
      labelNodeId: '3:81',
    ),
    CategoryItem(
      id: 'bed_bath_linen_2',
      name: 'Bed & Bath Linen',
      label: 'Bed & Bath\nLinen',
      assetPath: 'assets/offer/categories/bed_bath_linen.png',
      nodeId: '3:82',
      thumbNodeId: '3:82',
      labelNodeId: '3:83',
    ),
    CategoryItem(
      id: 'aroma_diffusers_2',
      name: 'Aroma & Diffusers',
      label: 'Aroma &\nDiffusers',
      assetPath: 'assets/offer/categories/aroma_diffusers.png',
      nodeId: '3:84',
      thumbNodeId: '3:84',
      labelNodeId: '3:85',
    ),
    CategoryItem(
      id: 'bottles_flasks_2',
      name: 'Bottles & Flasks',
      label: 'Bottles &\nFlasks',
      assetPath: 'assets/offer/categories/bottles_flasks.png',
      nodeId: '3:86',
      thumbNodeId: '3:86',
      labelNodeId: '3:87',
    ),
    CategoryItem(
      id: 'dining_serveware_2',
      name: 'Dining And Serveware',
      label: 'Dining And\nServeware',
      assetPath: 'assets/offer/categories/dining_serveware.png',
      nodeId: '3:88',
      thumbNodeId: '3:88',
      labelNodeId: '3:89',
    ),
    CategoryItem(
      id: 'cookware_sets_2',
      name: 'Cookware & Sets',
      label: 'Cookware &\nSets',
      assetPath: 'assets/offer/categories/cookware_sets.png',
      nodeId: '3:90',
      thumbNodeId: '3:90',
      labelNodeId: '3:91',
    ),
  ];

  @override
  State<CategoriesSection> createState() => _CategoriesSectionState();
}

class _CategoriesSectionState extends State<CategoriesSection> {
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialSelectedIndex;
  }

  @override
  void didUpdateWidget(CategoriesSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialSelectedIndex != widget.initialSelectedIndex) {
      _selectedIndex = widget.initialSelectedIndex;
    }
  }

  @override
  Widget build(BuildContext context) {
    final MediaQueryData mq = MediaQuery.of(context);
    final double s = mq.size.width / CategoriesSection.referenceWidth;
    final double categoriesWidth = CategoriesSection.figmaCategoriesWidth * s;
    final double dividerWidth = CategoriesSection.figmaDividerWidth * s;

    return MediaQuery(
      data: mq.copyWith(textScaler: TextScaler.noScaling),
      child: Container(
        width: categoriesWidth,
        color: CategoriesSection.backgroundColor,
        child: Stack(
          children: <Widget>[
            Positioned(
              top: 0,
              bottom: 0,
              right: 0,
              width: dividerWidth,
              child: const ColoredBox(
                color: CategoriesSection.verticalDividerColor,
              ),
            ),
            Positioned.fill(
              child: ScrollConfiguration(
                behavior: const ScrollBehavior().copyWith(scrollbars: false),
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  physics: const ClampingScrollPhysics(),
                  itemCount: widget.categories.length,
                  itemBuilder: (BuildContext context, int index) {
                    return _buildCategoryItem(context, index, s);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryItem(BuildContext context, int index, double s) {
    final CategoryItem item = widget.categories[index];
    final bool isSelected = index == _selectedIndex;

    final double itemHeight = CategoriesSection.itemHeight * s;
    final double thumbX = CategoriesSection.thumbX * s;
    final double thumbTop = CategoriesSection.thumbTop * s;
    final double thumbSize = CategoriesSection.thumbSize * s;
    final double labelX = CategoriesSection.labelX * s;
    final double labelTop = CategoriesSection.labelTop * s;
    final double labelWidth = CategoriesSection.labelWidth * s;
    final double labelHeight = CategoriesSection.labelHeight * s;
    final double fontSize = CategoriesSection.labelFontSize * s;
    final double lineHeight = CategoriesSection.labelLineHeight * s;
    final double indicatorWidth = CategoriesSection.indicatorWidth * s;
    final double indicatorRadius = CategoriesSection.indicatorRadius * s;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        if (_selectedIndex != index) {
          setState(() {
            _selectedIndex = index;
          });
          widget.onCategorySelected?.call(index, item);
        }
      },
      child: SizedBox(
        width: double.infinity,
        height: itemHeight,
        child: Stack(
          clipBehavior: Clip.none,
          children: <Widget>[
            Positioned(
              left: thumbX,
              top: thumbTop,
              width: thumbSize,
              height: thumbSize,
              child: Image.asset(
                item.assetPath,
                width: thumbSize,
                height: thumbSize,
                fit: BoxFit.contain,
              ),
            ),
            Positioned(
              left: labelX,
              top: labelTop,
              width: labelWidth,
              height: labelHeight,
              child: Center(
                child: Text(
                  item.label,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  style: TextStyle(
                    fontFamily: 'Nunito Sans',
                    fontSize: fontSize,
                    fontWeight: isSelected ? FontWeight.w800 : FontWeight.w400,
                    color: isSelected
                        ? CategoriesSection.selectedLabelColor
                        : CategoriesSection.unselectedLabelColor,
                    height: lineHeight / fontSize,
                  ),
                ),
              ),
            ),
            if (isSelected)
              Positioned(
                right: 0,
                top: 0,
                bottom: 0,
                width: indicatorWidth,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: CategoriesSection.indicatorColor,
                    borderRadius: BorderRadius.horizontal(
                      left: Radius.circular(indicatorRadius),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
