import 'package:flutter/material.dart';

import '../models/shots_filter_model.dart';

class ShotsFilterOptions extends StatelessWidget {
  const ShotsFilterOptions({
    super.key,
    required this.sellers,
    required this.selectedSellerIds,
    required this.onSellerToggled,
    required this.selectedMinViews,
    required this.onViewThresholdSelected,
    required this.selectedPopularity,
    required this.onPopularitySelected,
  });

  final List<SellerItem> sellers;
  final Set<String> selectedSellerIds;
  final ValueChanged<String> onSellerToggled;

  final int? selectedMinViews;
  final ValueChanged<int?> onViewThresholdSelected;

  final ShotsPopularitySort? selectedPopularity;
  final ValueChanged<ShotsPopularitySort?> onPopularitySelected;

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, top: 12.0),
      child: Text(
        title,
        style: const TextStyle(
          fontFamily: 'Inter',
          fontSize: 12.5,
          fontWeight: FontWeight.w600,
          color: Color(0xFFFFFFFF),
          letterSpacing: -0.1,
        ),
      ),
    );
  }

  Widget _buildSelectableChip({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
    IconData? leadingIcon,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0x2EFF3870)
              : const Color(0xFF222226),
          borderRadius: BorderRadius.circular(16.0),
          border: Border.all(
            color: isSelected
                ? const Color(0xFFFF3870)
                : const Color(0xFF333338),
            width: 1.0,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            if (leadingIcon != null) ...<Widget>[
              Icon(
                leadingIcon,
                size: 13.0,
                color: isSelected
                    ? const Color(0xFFFF3870)
                    : const Color(0xFFA1A1AA),
              ),
              const SizedBox(width: 4.0),
            ],
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 11.5,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                color: isSelected
                    ? const Color(0xFFFF3870)
                    : const Color(0xFFE4E4E7),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(14.0, 2.0, 14.0, 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          _buildSectionHeader('Top sellers'),
          Wrap(
            spacing: 8.0,
            runSpacing: 8.0,
            children: sellers.map((SellerItem seller) {
              final bool isSelected =
                  selectedSellerIds.contains(seller.id);
              return _buildSelectableChip(
                label: seller.name,
                isSelected: isSelected,
                leadingIcon: isSelected ? Icons.check : null,
                onTap: () => onSellerToggled(seller.id),
              );
            }).toList(),
          ),
          _buildSectionHeader('Top viewer'),
          Wrap(
            spacing: 8.0,
            runSpacing: 8.0,
            children: ShotsViewThreshold.values.map((ShotsViewThreshold item) {
              final bool isSelected = selectedMinViews == item.minViews;
              return _buildSelectableChip(
                label: item.label,
                isSelected: isSelected,
                leadingIcon: isSelected ? Icons.visibility : Icons.visibility_outlined,
                onTap: () => onViewThresholdSelected(item.minViews),
              );
            }).toList(),
          ),
          _buildSectionHeader('All time popular'),
          Wrap(
            spacing: 8.0,
            runSpacing: 8.0,
            children: ShotsPopularitySort.values.map((ShotsPopularitySort item) {
              final bool isSelected = selectedPopularity == item;
              IconData icon;
              switch (item) {
                case ShotsPopularitySort.mostViewed:
                  icon = Icons.remove_red_eye_outlined;
                  break;
                case ShotsPopularitySort.mostLiked:
                  icon = Icons.favorite_border;
                  break;
                case ShotsPopularitySort.trending:
                  icon = Icons.trending_up;
                  break;
              }
              return _buildSelectableChip(
                label: item.label,
                isSelected: isSelected,
                leadingIcon: icon,
                onTap: () => onPopularitySelected(item),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
