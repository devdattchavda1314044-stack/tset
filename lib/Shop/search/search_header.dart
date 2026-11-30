import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../header/header_bg.dart';
import '../header/header_section.dart';
import '../header/mic_icon.dart';
import '../header/search_divider.dart';
import '../header/search_field.dart';
import '../header/search_icon.dart';
import 'search_controller.dart';

/// Full-screen search modal header.
///
/// Contains ONLY the search textbox positioned neatly below the status bar,
/// occupying the full available horizontal width with standard 13px insets.
/// No back button, no placeholder. Preserves the festive header gradient/background.
class SearchModalHeader extends StatelessWidget {
  const SearchModalHeader({
    super.key,
    required this.controller,
    required this.focusNode,
  });

  final ShopSearchController controller;
  final FocusNode focusNode;

  static const double searchHeight = SearchField.referenceHeight; // 50.0
  static const double searchInset =
      HeaderSection.searchFieldHorizontalInset; // 13.0
  static const double verticalPadding = 12.0;

  @override
  Widget build(BuildContext context) {
    final double topInset = MediaQuery.paddingOf(context).top;
    final double headerHeight = topInset + (verticalPadding * 2) + searchHeight;
    final double screenWidth = MediaQuery.sizeOf(context).width;
    final bool isLandscape = HeaderSection.isLandscapeWidth(screenWidth);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
      child: ClipRect(
        child: SizedBox(
          width: screenWidth,
          height: headerHeight,
          child: Stack(
            clipBehavior: Clip.hardEdge,
            children: <Widget>[
              // ── Header Background ──────────────────────────────────────────
              Positioned.fill(
                child: FittedBox(
                  fit: isLandscape ? BoxFit.fitWidth : BoxFit.cover,
                  alignment: Alignment.topCenter,
                  child: const HeaderBackground(),
                ),
              ),
              // ── Search Textbox Only (Full Width) ───────────────────────────
              Positioned(
                top: topInset + verticalPadding,
                left: searchInset,
                right: searchInset,
                height: searchHeight,
                child: _SearchTextBox(
                  controller: controller,
                  focusNode: focusNode,
                  height: searchHeight,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SearchTextBox extends StatelessWidget {
  const _SearchTextBox({
    required this.controller,
    required this.focusNode,
    required this.height,
  });

  final ShopSearchController controller;
  final FocusNode focusNode;
  final double height;

  static const double cornerRadius = SearchField.cornerRadius; // 12.0
  static const double horizontalPadding = SearchField.horizontalPadding; // 12.0

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: SearchField.backgroundColor,
        borderRadius: BorderRadius.circular(cornerRadius),
      ),
      clipBehavior: Clip.hardEdge,
      padding: const EdgeInsets.symmetric(horizontal: horizontalPadding),
      child: ListenableBuilder(
        listenable: controller.textController,
        builder: (BuildContext context, Widget? child) {
          final bool hasText = controller.textController.text.isNotEmpty;
          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              const SearchIcon(size: 21.0),
              const SizedBox(width: 10.0),
              Expanded(
                child: TextField(
                  controller: controller.textController,
                  focusNode: focusNode,
                  onChanged: controller.onQueryChanged,
                  onSubmitted: controller.submitSearch,
                  textInputAction: TextInputAction.search,
                  textAlignVertical: TextAlignVertical.center,
                  cursorColor: const Color(0xFF333333),
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 15.0,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF333333),
                    height: 1.25,
                  ),
                  decoration: const InputDecoration(
                    isCollapsed: true,
                    contentPadding: EdgeInsets.symmetric(vertical: 2.0),
                    border: InputBorder.none,
                    hintText: 'Search "healthy snacks"',
                    hintStyle: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 15.0,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF69778B),
                      height: 1.25,
                    ),
                  ),
                ),
              ),
              if (hasText) ...<Widget>[
                const SizedBox(width: 6.0),
                GestureDetector(
                  onTap: controller.clear,
                  behavior: HitTestBehavior.opaque,
                  child: const Padding(
                    padding: EdgeInsets.all(4.0),
                    child: Icon(
                      Icons.close,
                      color: Color(0xFF333333),
                      size: 20.0,
                    ),
                  ),
                ),
              ] else ...<Widget>[
                const SizedBox(width: 10.0),
                const SearchDivider(),
                const SizedBox(width: 10.0),
                const MicIcon(size: 17.0),
              ],
            ],
          );
        },
      ),
    );
  }
}
