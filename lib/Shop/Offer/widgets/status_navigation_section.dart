import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Phase 1 — Status and navigation header widget.
///
/// Exact 1:1 implementation of Figma node 3:3 ("Status and navigation")
/// from file `offer`, page `Page 1` (frame `3:2`).
///
/// Figma Specifications (Frame 3:3):
/// - Reference Dimensions: 1080 × 245.98 px
/// - Background: #FFFFFF (node 3:9)
/// - Status bar area: Y: 0..111.46 (111.46 design units)
/// - Back button (node 3:27):
///     X: 34.59, Y: 111.46, Size: 113.38 × 111.46, Radius: 57.65
///     Fill: #FFFFFF, Stroke: #EFF0F5 (width 1.92)
///     Icon (node 3:28): 48.04 × 48.04, stroke #303035
/// - Delivery destination (node 3:30):
///     X: 180.64, Y: 111.46, Size: 582.28 × 111.46, Radius: 57.65
///     Fill: #FFFFFF, Stroke: #E8EBF3 (width 1.92)
///     Title (node 3:31): "Gifts for Mom & Dad", Nunito Sans ExtraBold (800), 36.51 px, #303035
///     Prefix (node 3:32): "Delivering to Home:", Nunito Sans Bold (700), 30.75 px, #005A61
///     Address (node 3:33): "B/h nature...", Nunito Sans Bold (700), 30.75 px, #303035
///     Dropdown (node 3:34): 21.14 × 21.14, fill #303035
/// - Search button (node 3:36):
///     X: 936.98, Y: 111.46, Size: 113.38 × 111.46, Radius: 57.65
///     Fill: #FFFFFF, Stroke: #EFF0F5 (width 1.92)
///     Icon (node 3:37): 53.81 × 53.81, stroke #303035
/// - Header divider (node 3:43):
///     X: 0, Y: 244.06, Size: 1080 × 1.92, Fill: #EDEDF1
class StatusNavigationSection extends StatelessWidget {
  const StatusNavigationSection({
    super.key,
    this.title = 'Gifts for Mom & Dad',
    this.deliveryPrefix = 'Delivering to Home:',
    this.deliveryAddress = 'B/h nature...',
    this.onBackTap,
    this.onDeliveryTap,
    this.onSearchTap,
  });

  final String title;
  final String deliveryPrefix;
  final String deliveryAddress;
  final VoidCallback? onBackTap;
  final VoidCallback? onDeliveryTap;
  final VoidCallback? onSearchTap;

  // Exact Figma reference geometry
  static const double referenceWidth = 1080.0;
  static const double referenceHeight = 245.97865295410156;
  static const double figmaStatusBarHeight = 111.45907592773438;
  static const double figmaContentHeight = 111.45907592773438;
  static const double figmaBottomPadding = 21.13922312158203;
  static const double figmaDividerHeight = 1.9217082262039185;

  // Back button geometry (node 3:27)
  static const double backButtonX = 34.59074783325195;
  static const double backButtonW = 113.38078308105469;
  static const double backButtonH = 111.45907592773438;
  static const double backButtonRadius = 57.6512451171875;
  static const double backArrowSize = 48.04270553588867;

  // Delivery destination geometry (node 3:30)
  static const double destinationX = 180.64056396484375;
  static const double destinationW = 582.277587890625;
  static const double destinationH = 111.45907592773438;
  static const double destinationRadius = 57.6512451171875;
  static const double titleX = 34.59075164794922;
  static const double titleY = 11.530247688293457;
  static const double titleFontSize = 36.512454986572266;
  static const double deliveryRowY = 55.72953796386719;
  static const double deliveryRowFontSize = 30.747331619262695;
  static const double prefixX = 34.59075164794922;
  static const double addressX = 336.2989501953125;
  static const double dropdownX = 526.5480346679688;
  static const double dropdownY = 65.33807373046875;
  static const double dropdownSize = 21.138790130615234;

  // Search button geometry (node 3:36)
  static const double searchButtonX = 936.9786376953125;
  static const double searchButtonW = 113.38078308105469;
  static const double searchButtonH = 111.45907592773438;
  static const double searchButtonRadius = 57.6512451171875;
  static const double searchIconSize = 53.807830810546875;

  // Colors
  static const Color whiteBackground = Color(0xFFFFFFFF);
  static const Color buttonStroke = Color(0xFFEFF0F5);
  static const Color destinationStroke = Color(0xFFE8EBF3);
  static const Color dividerColor = Color(0xFFEDEDF1);
  static const Color textDark = Color(0xFF303035);
  static const Color tealPrefix = Color(0xFF005A61);

  // Asset paths
  static const String assetBackArrow = 'assets/offer/back_arrow.svg';
  static const String assetDropdownArrow = 'assets/offer/dropdown_arrow.svg';
  static const String assetSearchIcon = 'assets/offer/search_icon.svg';

  @override
  Widget build(BuildContext context) {
    final MediaQueryData mq = MediaQuery.of(context);
    final double screenWidth = mq.size.width;
    final double s = screenWidth / referenceWidth;
    final double topInset = mq.padding.top;
    final double defaultStatusH = figmaStatusBarHeight * s;
    final double statusBarH = topInset > defaultStatusH ? topInset : defaultStatusH;
    final double contentH = figmaContentHeight * s;
    final double bottomPad = figmaBottomPadding * s;
    final double dividerH = figmaDividerHeight * s;
    final double totalH = statusBarH + contentH + bottomPad + dividerH;

    return MediaQuery(
      data: mq.copyWith(textScaler: TextScaler.noScaling),
      child: Container(
        width: screenWidth,
        height: totalH,
        color: whiteBackground,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // Status bar area placeholder (#FFFFFF background already covers it)
            // Interactive navigation row
            Positioned(
              left: 0,
              right: 0,
              top: statusBarH,
              height: contentH,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  _buildBackButton(context, s),
                  _buildDeliveryDestination(s),
                  _buildSearchButton(s),
                ],
              ),
            ),
            // Header divider line (node 3:43)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: dividerH,
              child: const ColoredBox(color: dividerColor),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBackButton(BuildContext context, double s) {
    return Positioned(
      left: backButtonX * s,
      top: 0,
      width: backButtonW * s,
      height: backButtonH * s,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onBackTap ?? () => Navigator.of(context).maybePop(),
        child: Container(
          decoration: BoxDecoration(
            color: whiteBackground,
            shape: BoxShape.circle,
            border: Border.all(
              color: buttonStroke,
              width: figmaDividerHeight * s,
            ),
          ),
          alignment: Alignment.center,
          child: SvgPicture.asset(
            assetBackArrow,
            width: backArrowSize * s,
            height: backArrowSize * s,
          ),
        ),
      ),
    );
  }

  Widget _buildDeliveryDestination(double s) {
    return Positioned(
      left: destinationX * s,
      top: 0,
      width: destinationW * s,
      height: destinationH * s,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onDeliveryTap,
        child: Container(
          decoration: BoxDecoration(
            color: whiteBackground,
            borderRadius: BorderRadius.circular(destinationRadius * s),
            border: Border.all(
              color: destinationStroke,
              width: figmaDividerHeight * s,
            ),
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // Screen title (node 3:31)
              Positioned(
                left: titleX * s,
                top: titleY * s,
                child: Text(
                  title,
                  style: TextStyle(
                    fontFamily: 'Nunito Sans',
                    fontWeight: FontWeight.w800,
                    fontSize: titleFontSize * s,
                    color: textDark,
                    height: 1.15,
                  ),
                ),
              ),
              // Delivery row (nodes 3:32, 3:33, 3:34)
              Positioned(
                left: prefixX * s,
                top: deliveryRowY * s,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      deliveryPrefix,
                      style: TextStyle(
                        fontFamily: 'Nunito Sans',
                        fontWeight: FontWeight.w700,
                        fontSize: deliveryRowFontSize * s,
                        color: tealPrefix,
                        letterSpacing: -0.4 * s,
                        height: 1.15,
                      ),
                    ),
                    SizedBox(width: 18.0 * s),
                    Text(
                      deliveryAddress,
                      style: TextStyle(
                        fontFamily: 'Nunito Sans',
                        fontWeight: FontWeight.w700,
                        fontSize: deliveryRowFontSize * s,
                        color: textDark,
                        letterSpacing: -0.2 * s,
                        height: 1.15,
                      ),
                    ),
                    SizedBox(width: 16.0 * s),
                    SvgPicture.asset(
                      assetDropdownArrow,
                      width: dropdownSize * s,
                      height: dropdownSize * s,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchButton(double s) {
    return Positioned(
      left: searchButtonX * s,
      top: 0,
      width: searchButtonW * s,
      height: searchButtonH * s,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onSearchTap,
        child: Container(
          decoration: BoxDecoration(
            color: whiteBackground,
            shape: BoxShape.circle,
            border: Border.all(
              color: buttonStroke,
              width: figmaDividerHeight * s,
            ),
          ),
          alignment: Alignment.center,
          child: SvgPicture.asset(
            assetSearchIcon,
            width: searchIconSize * s,
            height: searchIconSize * s,
          ),
        ),
      ),
    );
  }
}
