import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

enum FilterType {
  filters,
  sort,
  price,
  fragrance,
}

class FilterBarSection extends StatefulWidget {
  const FilterBarSection({
    super.key,
    this.onFilterTap,
  });

  final void Function(FilterType type)? onFilterTap;

  static const double referenceWidth = 1080.0;
  static const double figmaWidth = 843.6298828125;
  static const double figmaHeight = 149.8932342529297;
  static const double figmaButtonHeight = 96.08541107177734;
  static const double figmaButtonRadius = 23.06049919128418;
  static const double figmaButtonStroke = 1.9217082262039185;
  static const double figmaButtonTop = 21.138784408569336;
  static const double figmaLeftPadding = 32.669029235839844;
  static const double figmaButtonGap = 15.37365;
  static const double figmaDividerHeight = 1.9217082262039185;

  static const double filtersWidth = 232.5266876220703;
  static const double sortWidth = 157.580078125;
  static const double priceWidth = 169.11032104492188;
  static const double fragranceWidth = 269.0391540527344;

  static const double slidersSize = 32.66904067993164;
  static const double expandWidth = 24.982206344604492;
  static const double expandHeight = 23.060497283935547;
  static const double fontSize = 30.747331619262695;

  static const Color backgroundColor = Color(0xFFFFFFFF);
  static const Color buttonStroke = Color(0xFFE3E5EB);
  static const Color dividerColor = Color(0xFFF0F0F0);
  static const Color textColor = Color(0xFF303035);

  static const String assetSliders = 'assets/offer/filter_bar/filter_sliders.svg';
  static const String assetExpand = 'assets/offer/filter_bar/filter_dropdown_arrow.svg';

  @override
  State<FilterBarSection> createState() => _FilterBarSectionState();
}

class _FilterBarSectionState extends State<FilterBarSection> {
  FilterType? _activeFilter;

  void _handleTap(FilterType type) {
    setState(() {
      _activeFilter = _activeFilter == type ? null : type;
    });
    widget.onFilterTap?.call(type);
  }

  @override
  Widget build(BuildContext context) {
    final MediaQueryData mq = MediaQuery.of(context);
    final double s = mq.size.width / FilterBarSection.referenceWidth;
    final double totalHeight = FilterBarSection.figmaHeight * s;
    final double dividerHeight = FilterBarSection.figmaDividerHeight * s;
    final double buttonHeight = FilterBarSection.figmaButtonHeight * s;
    final double buttonTop = FilterBarSection.figmaButtonTop * s;
    final double leftPadding = FilterBarSection.figmaLeftPadding * s;
    final double buttonGap = FilterBarSection.figmaButtonGap * s;

    return MediaQuery(
      data: mq.copyWith(textScaler: TextScaler.noScaling),
      child: Container(
        width: double.infinity,
        height: totalHeight,
        color: FilterBarSection.backgroundColor,
        child: Stack(
          children: <Widget>[
            Positioned(
              left: 0,
              right: 0,
              top: buttonTop,
              height: buttonHeight,
              child: ScrollConfiguration(
                behavior: const ScrollBehavior().copyWith(scrollbars: false),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.only(
                    left: leftPadding,
                    right: leftPadding,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      _buildFiltersButton(s),
                      SizedBox(width: buttonGap),
                      _buildSortButton(s),
                      SizedBox(width: buttonGap),
                      _buildPriceButton(s),
                      SizedBox(width: buttonGap),
                      _buildFragranceButton(s),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: dividerHeight,
              child: const ColoredBox(
                color: FilterBarSection.dividerColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFiltersButton(double s) {
    final double w = FilterBarSection.filtersWidth * s;
    final double h = FilterBarSection.figmaButtonHeight * s;
    final double radius = FilterBarSection.figmaButtonRadius * s;
    final double stroke = FilterBarSection.figmaButtonStroke * s;
    final double slidersSize = FilterBarSection.slidersSize * s;
    final double expandW = FilterBarSection.expandWidth * s;
    final double expandH = FilterBarSection.expandHeight * s;
    final double fontSize = FilterBarSection.fontSize * s;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => _handleTap(FilterType.filters),
      child: Container(
        width: w,
        height: h,
        decoration: BoxDecoration(
          color: FilterBarSection.backgroundColor,
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(
            color: FilterBarSection.buttonStroke,
            width: stroke,
          ),
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: const Color(0x1F000000),
              offset: Offset(0, 1.9217082262039185 * s),
              blurRadius: 5.765124797821045 * s,
            ),
          ],
        ),
        padding: EdgeInsets.symmetric(horizontal: 28.8256 * s),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            SvgPicture.asset(
              FilterBarSection.assetSliders,
              width: slidersSize,
              height: slidersSize,
            ),
            Text(
              'Filters',
              style: TextStyle(
                fontFamily: 'Nunito Sans',
                fontSize: fontSize,
                fontWeight: FontWeight.w600,
                color: FilterBarSection.textColor,
                height: 1.15,
              ),
            ),
            SvgPicture.asset(
              FilterBarSection.assetExpand,
              width: expandW,
              height: expandH,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSortButton(double s) {
    return _buildStandardFilterButton(
      type: FilterType.sort,
      label: 'Sort',
      width: FilterBarSection.sortWidth * s,
      s: s,
    );
  }

  Widget _buildPriceButton(double s) {
    return _buildStandardFilterButton(
      type: FilterType.price,
      label: 'Price',
      width: FilterBarSection.priceWidth * s,
      s: s,
    );
  }

  Widget _buildFragranceButton(double s) {
    return _buildStandardFilterButton(
      type: FilterType.fragrance,
      label: 'Fragrance',
      width: FilterBarSection.fragranceWidth * s,
      s: s,
    );
  }

  Widget _buildStandardFilterButton({
    required FilterType type,
    required String label,
    required double width,
    required double s,
  }) {
    final double h = FilterBarSection.figmaButtonHeight * s;
    final double radius = FilterBarSection.figmaButtonRadius * s;
    final double stroke = FilterBarSection.figmaButtonStroke * s;
    final double expandW = FilterBarSection.expandWidth * s;
    final double expandH = FilterBarSection.expandHeight * s;
    final double fontSize = FilterBarSection.fontSize * s;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => _handleTap(type),
      child: Container(
        width: width,
        height: h,
        decoration: BoxDecoration(
          color: FilterBarSection.backgroundColor,
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(
            color: FilterBarSection.buttonStroke,
            width: stroke,
          ),
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: const Color(0x1F000000),
              offset: Offset(0, 1.9217082262039185 * s),
              blurRadius: 5.765124797821045 * s,
            ),
          ],
        ),
        padding: EdgeInsets.symmetric(horizontal: 28.8256 * s),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Nunito Sans',
                fontSize: fontSize,
                fontWeight: FontWeight.w600,
                color: FilterBarSection.textColor,
                height: 1.15,
              ),
            ),
            SvgPicture.asset(
              FilterBarSection.assetExpand,
              width: expandW,
              height: expandH,
            ),
          ],
        ),
      ),
    );
  }
}
