import 'package:flutter/material.dart';

import '../../../category_sections/data/shop_category.dart';

class ShotsFilterCategoryList extends StatelessWidget {
  const ShotsFilterCategoryList({
    super.key,
    required this.categories,
    required this.selectedCategoryId,
    required this.onCategorySelected,
  });

  final List<ShopCategory> categories;
  final String? selectedCategoryId;
  final ValueChanged<String?> onCategorySelected;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: const Color(0xFF141416),
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 4.0),
        itemCount: categories.length,
        itemBuilder: (BuildContext context, int index) {
          final ShopCategory category = categories[index];
          final bool isSelected = category.id == selectedCategoryId;

          final String displayName =
              category.name.replaceAll('\n', ' ').trim();

          return InkWell(
            onTap: () => onCategorySelected(category.id),
            child: Container(
              height: 52.0,
              color: isSelected
                  ? const Color(0xFF222226)
                  : Colors.transparent,
              child: Row(
                children: <Widget>[
                  Container(
                    width: 3.0,
                    height: 36.0,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? const Color(0xFFFF3870)
                          : Colors.transparent,
                      borderRadius: const BorderRadius.only(
                        topRight: Radius.circular(2.0),
                        bottomRight: Radius.circular(2.0),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8.0),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6.0),
                    child: Container(
                      width: 32.0,
                      height: 32.0,
                      color: const Color(0xFF27272A),
                      child: Image.asset(
                        category.image,
                        fit: BoxFit.cover,
                        errorBuilder: (BuildContext context, Object error,
                            StackTrace? stackTrace) {
                          return const Center(
                            child: Icon(
                              Icons.category_outlined,
                              size: 16.0,
                              color: Color(0xFF71717A),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(width: 8.0),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(right: 6.0),
                      child: Text(
                        displayName,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 11.5,
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.w400,
                          height: 1.25,
                          color: isSelected
                              ? const Color(0xFFFFFFFF)
                              : const Color(0xFFA1A1AA),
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
    );
  }
}
