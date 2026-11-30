import 'package:flutter/material.dart';

import '../controllers/shots_filter_controller.dart';
import '../models/shots_filter_model.dart';
import 'shots_filter_category_list.dart';
import 'shots_filter_options.dart';

class ShotsFilterBottomSheet extends StatefulWidget {
  const ShotsFilterBottomSheet({
    super.key,
    this.initialFilter = const ShotsFilterModel(),
    this.onApply,
    this.height,
  });

  final ShotsFilterModel initialFilter;
  final ValueChanged<ShotsFilterModel>? onApply;
  final double? height;

  static Future<ShotsFilterModel?> show({
    required BuildContext context,
    required ShotsFilterModel currentFilter,
  }) {
    final double sheetHeight = MediaQuery.of(context).size.height * 0.52;
    return showModalBottomSheet<ShotsFilterModel>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return ShotsFilterBottomSheet(
          initialFilter: currentFilter,
          height: sheetHeight,
        );
      },
    );
  }

  @override
  State<ShotsFilterBottomSheet> createState() => _ShotsFilterBottomSheetState();
}

class _ShotsFilterBottomSheetState extends State<ShotsFilterBottomSheet> {
  late final ShotsFilterController _controller;

  @override
  void initState() {
    super.initState();
    _controller = ShotsFilterController(initialFilter: widget.initialFilter);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleClear() {
    _controller.clear();
  }

  void _handleApply() {
    final ShotsFilterModel applied = _controller.filter;
    widget.onApply?.call(applied);
    Navigator.of(context).pop(applied);
  }

  @override
  Widget build(BuildContext context) {
    final double calculatedHeight =
        widget.height ?? (MediaQuery.of(context).size.height * 0.52);

    return Container(
      height: calculatedHeight,
      decoration: const BoxDecoration(
        color: Color(0xFF18181B),
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          // Drag handle
          Center(
            child: Container(
              width: 36.0,
              height: 4.0,
              margin: const EdgeInsets.only(top: 8.0, bottom: 6.0),
              decoration: BoxDecoration(
                color: const Color(0xFF3F3F46),
                borderRadius: BorderRadius.circular(2.0),
              ),
            ),
          ),
          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
            child: Row(
              children: <Widget>[
                const Text(
                  'Filters',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 16.0,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFFFFFFF),
                    letterSpacing: -0.2,
                  ),
                ),
                ListenableBuilder(
                  listenable: _controller,
                  builder: (BuildContext context, Widget? child) {
                    final int count = _controller.filter.activeFilterCount;
                    if (count == 0) return const SizedBox.shrink();
                    return Container(
                      margin: const EdgeInsets.only(left: 8.0),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7.0,
                        vertical: 2.0,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFF3870),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      child: Text(
                        '$count',
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 11.0,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    );
                  },
                ),
                const Spacer(),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => Navigator.of(context).pop(),
                  child: const Padding(
                    padding: EdgeInsets.all(4.0),
                    child: Icon(
                      Icons.close,
                      size: 20.0,
                      color: Color(0xFFA1A1AA),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Divider(
            height: 1.0,
            thickness: 1.0,
            color: Color(0xFF27272A),
          ),
          // Two-column layout
          Expanded(
            child: ListenableBuilder(
              listenable: _controller,
              builder: (BuildContext context, Widget? child) {
                final ShotsFilterModel current = _controller.filter;

                return Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    // Left column: 15 categories
                    SizedBox(
                      width: 140.0,
                      child: ShotsFilterCategoryList(
                        categories: ShotsFilterController.categories15,
                        selectedCategoryId: current.selectedCategoryId,
                        onCategorySelected: _controller.selectCategory,
                      ),
                    ),
                    const VerticalDivider(
                      width: 1.0,
                      thickness: 1.0,
                      color: Color(0xFF27272A),
                    ),
                    // Right column: Options
                    Expanded(
                      child: ShotsFilterOptions(
                        sellers: ShotsFilterController.topSellers,
                        selectedSellerIds: current.selectedSellerIds,
                        onSellerToggled: _controller.toggleSeller,
                        selectedMinViews: current.minViews,
                        onViewThresholdSelected: _controller.selectViewThreshold,
                        selectedPopularity: current.popularitySort,
                        onPopularitySelected: _controller.selectPopularity,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          const Divider(
            height: 1.0,
            thickness: 1.0,
            color: Color(0xFF27272A),
          ),
          // Bottom action buttons
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
            color: const Color(0xFF18181B),
            child: SafeArea(
              top: false,
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _handleClear,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFFE4E4E7),
                        side: const BorderSide(color: Color(0xFF3F3F46)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12.0),
                      ),
                      child: const Text(
                        'Clear',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 14.0,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12.0),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _handleApply,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFF3870),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12.0),
                      ),
                      child: const Text(
                        'Filter',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 14.0,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
