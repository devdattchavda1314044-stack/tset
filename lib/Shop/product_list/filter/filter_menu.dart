import 'package:flutter/material.dart';

import 'product_filter_model.dart';

class FilterMenu extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelect;
  final double scale;

  const FilterMenu({
    super.key,
    required this.selectedIndex,
    required this.onSelect,
    required this.scale,
  });

  static const double _menuWidth = 278.4;
  static const double _dividerWidth = 3.6;
  static const double _itemHeight = 104.4;
  static const double _textLeft = 26.4;
  static const double _fontSize = 28.8;
  static const double _lineHeight = 34.8;
  static const double _indicatorWidth = 9.6;
  static const double _indicatorRadius = 19.2;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: (_menuWidth + _dividerWidth) * scale,
      child: Stack(
        children: [
          Positioned(
            right: 0,
            top: 0,
            bottom: 0,
            child: Container(
              width: _dividerWidth * scale,
              color: const Color(0xFFE4E7EF),
            ),
          ),
          ListView.builder(
            padding: EdgeInsets.zero,
            itemCount: filterCategories.length,
            itemBuilder: (context, index) {
              final bool isSelected = index == selectedIndex;
              final FilterCategory cat = filterCategories[index];
              return GestureDetector(
                onTap: () => onSelect(index),
                behavior: HitTestBehavior.opaque,
                child: SizedBox(
                  height: _itemHeight * scale,
                  child: Stack(
                    children: [
                      if (isSelected) ...[
                        Positioned.fill(
                          child: Container(
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                                colors: [
                                  Color(0xFFFFFFFF),
                                  Color(0xFFEBFFF0),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          right: _dividerWidth * scale,
                          top: 0,
                          bottom: 0,
                          child: Container(
                            width: _indicatorWidth * scale,
                            decoration: BoxDecoration(
                              color: const Color(0xFF328616),
                              borderRadius: BorderRadius.circular(
                                _indicatorRadius * scale,
                              ),
                            ),
                          ),
                        ),
                      ],
                      Positioned(
                        left: _textLeft * scale,
                        top: 0,
                        bottom: 0,
                        right: (_indicatorWidth + _dividerWidth + 4) * scale,
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            cat.label,
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: _fontSize * scale,
                              fontWeight:
                                  isSelected
                                      ? FontWeight.w700
                                      : FontWeight.w400,
                              height: _lineHeight / _fontSize,
                              color:
                                  isSelected
                                      ? const Color(0xFF328616)
                                      : const Color(0xFF363636),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
