import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'product_filter_model.dart';

class FilterContent extends StatelessWidget {
  final int categoryIndex;
  final int selectedSortIndex;
  final Map<String, Set<String>> selectedCheckboxes;
  final ValueChanged<int> onSortChanged;
  final void Function(String category, String option) onCheckboxChanged;
  final double scale;

  const FilterContent({
    super.key,
    required this.categoryIndex,
    required this.selectedSortIndex,
    required this.selectedCheckboxes,
    required this.onSortChanged,
    required this.onCheckboxChanged,
    required this.scale,
  });

  static const double _iconTileSize = 88.8;
  static const double _iconTileRadius = 21.6;
  static const double _iconTileStroke = 2.64;
  static const double _iconSize = 52.8;
  static const double _textLeft = 146.4;
  static const double _radioSize = 56.4;
  static const double _radioStroke = 5.4;
  static const double _radioDotSize = 28.8;
  static const double _rowHeight = 136.8;
  static const double _topPadding = 21.6;
  static const double _iconTileLeft = 36.0;
  static const double _fontSize = 28.8;
  static const double _lineHeight = 38.4;
  static const double _separatorHeight = 1.92;

  @override
  Widget build(BuildContext context) {
    final String categoryLabel = filterCategories[categoryIndex].label;
    if (categoryIndex == 0) {
      return _buildSortContent();
    }
    return _buildCheckboxContent(categoryLabel);
  }

  Widget _buildSortContent() {
    return ListView.builder(
      padding: EdgeInsets.only(top: _topPadding * scale),
      itemCount: sortOptions.length,
      itemBuilder: (context, index) {
        final SortOption option = sortOptions[index];
        final bool isSelected = index == selectedSortIndex;
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (index == 5)
              Container(
                height: _separatorHeight * scale,
                margin: EdgeInsets.only(bottom: 4 * scale),
                color: const Color(0xFFE4E7EF),
              ),
            GestureDetector(
              onTap: () => onSortChanged(index),
              behavior: HitTestBehavior.opaque,
              child: SizedBox(
                height: _rowHeight * scale,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: _iconTileLeft * scale),
                  child: Row(
                    children: [
                      Container(
                        width: _iconTileSize * scale,
                        height: _iconTileSize * scale,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF7F8FC),
                          borderRadius: BorderRadius.circular(
                            _iconTileRadius * scale,
                          ),
                          border: Border.all(
                            color: const Color(0xFFE4E7EF),
                            width: _iconTileStroke * scale,
                          ),
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            option.iconAsset,
                            width: _iconSize * scale,
                            height: _iconSize * scale,
                          ),
                        ),
                      ),
                      SizedBox(width: (_textLeft - _iconTileLeft - _iconTileSize) * scale),
                      Expanded(
                        child: Text(
                          option.label,
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: _fontSize * scale,
                            fontWeight: FontWeight.w400,
                            height: _lineHeight / _fontSize,
                            color: const Color(0xFF2F3035),
                          ),
                        ),
                      ),
                      _buildRadio(isSelected),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildRadio(bool isSelected) {
    return Container(
      width: _radioSize * scale,
      height: _radioSize * scale,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: const Color(0xFF328616),
          width: _radioStroke * scale,
        ),
      ),
      child:
          isSelected
              ? Center(
                child: Container(
                  width: _radioDotSize * scale,
                  height: _radioDotSize * scale,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFF328616),
                  ),
                ),
              )
              : null,
    );
  }

  Widget _buildCheckboxContent(String categoryLabel) {
    final List<String>? options = filterOptionsMap[categoryLabel];
    if (options == null || options.isEmpty) {
      return Center(
        child: Text(
          'No options available',
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: _fontSize * scale,
            color: const Color(0xFF767C8C),
          ),
        ),
      );
    }
    final Set<String> selected = selectedCheckboxes[categoryLabel] ?? {};
    return ListView.builder(
      padding: EdgeInsets.only(top: _topPadding * scale),
      itemCount: options.length,
      itemBuilder: (context, index) {
        final String option = options[index];
        final bool isChecked = selected.contains(option);
        return GestureDetector(
          onTap: () => onCheckboxChanged(categoryLabel, option),
          behavior: HitTestBehavior.opaque,
          child: SizedBox(
            height: _rowHeight * scale,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: _iconTileLeft * scale,
              ),
              child: Row(
                children: [
                  _buildCheckbox(isChecked),
                  SizedBox(width: 24 * scale),
                  Expanded(
                    child: Text(
                      option,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: _fontSize * scale,
                        fontWeight: FontWeight.w400,
                        height: _lineHeight / _fontSize,
                        color: const Color(0xFF2F3035),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCheckbox(bool isChecked) {
    return Container(
      width: _radioSize * scale,
      height: _radioSize * scale,
      decoration: BoxDecoration(
        color: isChecked ? const Color(0xFF328616) : Colors.transparent,
        borderRadius: BorderRadius.circular(8 * scale),
        border: Border.all(
          color:
              isChecked ? const Color(0xFF328616) : const Color(0xFFE4E7EF),
          width: _radioStroke * scale * 0.5,
        ),
      ),
      child:
          isChecked
              ? Icon(
                Icons.check,
                size: 28 * scale,
                color: Colors.white,
              )
              : null,
    );
  }
}
