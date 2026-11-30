import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'filter_content.dart';
import 'filter_menu.dart';

class ProductFilterState {
  int selectedSortIndex;
  Map<String, Set<String>> selectedCheckboxes;

  ProductFilterState({
    this.selectedSortIndex = 0,
    Map<String, Set<String>>? selectedCheckboxes,
  }) : selectedCheckboxes = selectedCheckboxes ?? {};

  bool get hasActiveFilters {
    if (selectedSortIndex != 0) return true;
    for (final entry in selectedCheckboxes.values) {
      if (entry.isNotEmpty) return true;
    }
    return false;
  }

  ProductFilterState copy() {
    return ProductFilterState(
      selectedSortIndex: selectedSortIndex,
      selectedCheckboxes: {
        for (final entry in selectedCheckboxes.entries)
          entry.key: Set<String>.from(entry.value),
      },
    );
  }

  void clear() {
    selectedSortIndex = 0;
    selectedCheckboxes.clear();
  }
}

void showProductFilterBottomSheet(
  BuildContext context, {
  required ProductFilterState filterState,
  required VoidCallback onApply,
}) {
  showModalBottomSheet<void>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    barrierColor: Colors.transparent,
    backgroundColor: Colors.transparent,
    builder: (BuildContext ctx) {
      return _ProductFilterSheet(
        filterState: filterState,
        onApply: onApply,
      );
    },
  );
}

class _ProductFilterSheet extends StatefulWidget {
  final ProductFilterState filterState;
  final VoidCallback onApply;

  const _ProductFilterSheet({
    required this.filterState,
    required this.onApply,
  });

  @override
  State<_ProductFilterSheet> createState() => _ProductFilterSheetState();
}

class _ProductFilterSheetState extends State<_ProductFilterSheet> {
  static const double _figmaWidth = 1080.0;
  static const double _totalHeight = 2032.8;
  static const double _closeBtnSize = 111.6;
  static const double _closeIconSize = 32.4;
  static const double _closeToSheetGap = 45.6;

  static const double _sheetTopRadius = 43.2;
  static const double _titleFontSize = 38.4;
  static const double _titleLineHeight = 50.4;
  static const double _paddingH = 28.8;
  static const double _titleTopPad = 46.8;
  static const double _titleToSearchGap = 30.6;

  static const double _searchHeight = 134.4;
  static const double _searchRadius = 34.8;
  static const double _searchStroke = 2.16;
  static const double _searchIconLeft = 31.2;
  static const double _searchIconSize = 40.8;
  static const double _searchIconToTextGap = 28.8;
  static const double _searchFontSize = 33.6;
  static const double _searchLineHeight = 45.6;
  static const double _searchToOptionsGap = 34.8;

  static const double _optionsRadius = 25.2;
  static const double _optionsStroke = 2.76;
  static const double _optionsToBtnGap = 30.0;

  static const double _btnHeight = 133.2;
  static const double _clearBtnWidth = 487.2;
  static const double _applyBtnWidth = 489.6;
  static const double _clearRadius = 32.4;
  static const double _clearStroke = 2.04;
  static const double _applyRadius = 33.6;
  static const double _btnFontSize = 38.4;
  static const double _btnLineHeight = 50.4;
  static const double _btnToGestureGap = 37.2;

  static const double _gestureWidth = 379.2;
  static const double _gestureHeight = 10.8;
  static const double _gestureRadius = 6.0;
  static const double _bottomPad = 15.6;

  int _selectedMenuIndex = 0;
  late ProductFilterState _workingState;

  @override
  void initState() {
    super.initState();
    _workingState = widget.filterState.copy();
  }

  void _onSortChanged(int index) {
    setState(() {
      _workingState.selectedSortIndex = index;
    });
  }

  void _onCheckboxChanged(String category, String option) {
    setState(() {
      final Set<String> set =
          _workingState.selectedCheckboxes[category] ?? <String>{};
      if (set.contains(option)) {
        set.remove(option);
      } else {
        set.add(option);
      }
      _workingState.selectedCheckboxes[category] = set;
    });
  }

  void _onClear() {
    setState(() {
      _workingState.clear();
    });
  }

  void _onApply() {
    widget.filterState.selectedSortIndex = _workingState.selectedSortIndex;
    widget.filterState.selectedCheckboxes.clear();
    for (final entry in _workingState.selectedCheckboxes.entries) {
      if (entry.value.isNotEmpty) {
        widget.filterState.selectedCheckboxes[entry.key] = Set<String>.from(
          entry.value,
        );
      }
    }
    widget.onApply();
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double scale = screenWidth / _figmaWidth;
    final double targetHeight = _totalHeight * scale;
    final double maxAvailableHeight = MediaQuery.of(context).size.height;
    final double height = targetHeight > maxAvailableHeight ? maxAvailableHeight : targetHeight;
    final bool hasFilters = _workingState.hasActiveFilters;

    return SizedBox(
      height: height,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Center(
            child: GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: Container(
                width: _closeBtnSize * scale,
                height: _closeBtnSize * scale,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFF17171D),
                ),
                child: Center(
                  child: SvgPicture.asset(
                    'assets/shop/product_list/filter/close_icon.svg',
                    width: _closeIconSize * scale,
                    height: _closeIconSize * scale,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: _closeToSheetGap * scale),
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFF5F6FB),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(_sheetTopRadius * scale),
                  topRight: Radius.circular(_sheetTopRadius * scale),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                      left: _paddingH * scale,
                      top: _titleTopPad * scale,
                      bottom: _titleToSearchGap * scale,
                    ),
                    child: Text(
                      'Filters & Sort',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: _titleFontSize * scale,
                        fontWeight: FontWeight.w700,
                        height: _titleLineHeight / _titleFontSize,
                        color: const Color(0xFF363636),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: _paddingH * scale),
                    child: Container(
                      height: _searchHeight * scale,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(
                          _searchRadius * scale,
                        ),
                        border: Border.all(
                          color: const Color(0xFFD9DBE2),
                          width: _searchStroke * scale,
                        ),
                      ),
                      child: Row(
                        children: [
                          SizedBox(width: _searchIconLeft * scale),
                          SvgPicture.asset(
                            'assets/shop/product_list/filter/search_icon.svg',
                            width: _searchIconSize * scale,
                            height: _searchIconSize * scale,
                            colorFilter: const ColorFilter.mode(
                              Color(0xFF363636),
                              BlendMode.srcIn,
                            ),
                          ),
                          SizedBox(width: _searchIconToTextGap * scale),
                          Expanded(
                            child: Text(
                              'Search across filters...',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: _searchFontSize * scale,
                                fontWeight: FontWeight.w400,
                                height: _searchLineHeight / _searchFontSize,
                                color: const Color(0xFF767C8C),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: _searchToOptionsGap * scale),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: _paddingH * scale),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(
                            _optionsRadius * scale,
                          ),
                          border: Border.all(
                            color: const Color(0xFFE4E7EF),
                            width: _optionsStroke * scale,
                          ),
                        ),
                        clipBehavior: Clip.hardEdge,
                        child: Row(
                          children: [
                            FilterMenu(
                              selectedIndex: _selectedMenuIndex,
                              onSelect: (int i) {
                                setState(() {
                                  _selectedMenuIndex = i;
                                });
                              },
                              scale: scale,
                            ),
                            Expanded(
                              child: FilterContent(
                                categoryIndex: _selectedMenuIndex,
                                selectedSortIndex:
                                    _workingState.selectedSortIndex,
                                selectedCheckboxes:
                                    _workingState.selectedCheckboxes,
                                onSortChanged: _onSortChanged,
                                onCheckboxChanged: _onCheckboxChanged,
                                scale: scale,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: _optionsToBtnGap * scale),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 34.8 * scale),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: _onClear,
                          child: Container(
                            width: _clearBtnWidth * scale,
                            height: _btnHeight * scale,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF8F9FD),
                              borderRadius: BorderRadius.circular(
                                _clearRadius * scale,
                              ),
                              border: Border.all(
                                color: const Color(0xFF328616),
                                width: _clearStroke * scale,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              'Clear Filter',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: _btnFontSize * scale,
                                fontWeight: FontWeight.w400,
                                height: _btnLineHeight / _btnFontSize,
                                color:
                                    hasFilters
                                        ? const Color(0xFF328616)
                                        : const Color(0xFFADB2C0),
                              ),
                            ),
                          ),
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: _onApply,
                          child: Container(
                            width: _applyBtnWidth * scale,
                            height: _btnHeight * scale,
                            decoration: BoxDecoration(
                              color:
                                  hasFilters
                                      ? const Color(0xFF328616)
                                      : const Color(0xFFD0D4DD),
                              borderRadius: BorderRadius.circular(
                                _applyRadius * scale,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              'Apply',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: _btnFontSize * scale,
                                fontWeight: FontWeight.w400,
                                height: _btnLineHeight / _btnFontSize,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: _btnToGestureGap * scale),
                  Center(
                    child: Container(
                      width: _gestureWidth * scale,
                      height: _gestureHeight * scale,
                      decoration: BoxDecoration(
                        color: const Color(0xFFA7A8AC),
                        borderRadius: BorderRadius.circular(
                          _gestureRadius * scale,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: _bottomPad * scale),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
