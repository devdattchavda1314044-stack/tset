import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Builds the scrollable/body area of an [AppBottomSheet].
///
/// [scale] is the Filter Modal's `screenWidth / 1080` factor and
/// [maxBodyHeight] is the largest height the body may use on the current
/// screen (keyboard already accounted for).
typedef AppSheetBodyBuilder = Widget Function(
  BuildContext context,
  double scale,
  double maxBodyHeight,
);

/// The single modal-bottom-sheet presentation used by the new profile
/// features. Its metrics, colours and presentation flags are copied from the
/// working Product List "Filters & Sort" sheet so every sheet has the same
/// professional shape: dark round close button above a pale sheet with two
/// rounded top corners.
abstract final class AppBottomSheetStyle {
  static const double figmaWidth = 1080.0;

  static const double closeButtonSize = 111.6;
  static const double closeIconSize = 32.4;
  static const double closeToSheetGap = 45.6;

  static const double sheetTopRadius = 43.2;
  static const Color sheetBackground = Color(0xFFF5F6FB);

  static const double paddingH = 28.8;
  static const double titleTopPad = 46.8;
  static const double titleToBodyGap = 30.6;
  static const double actionGap = 30.0;
  static const double bottomPad = 15.6;

  static const double titleFontSize = 38.4;
  static const double titleLineHeight = 50.4;
  static const String fontFamily = 'Inter';
  static const Color titleColor = Color(0xFF363636);

  static const double gestureWidth = 379.2;
  static const double gestureHeight = 10.8;
  static const double gestureRadius = 6.0;
  static const Color gestureColor = Color(0xFFA7A8AC);

  static const String closeIconAsset =
      'assets/shop/product_list/filter/close_icon.svg';
}

/// Opens a bottom sheet styled exactly like the Product List Filter Modal.
///
/// The keyboard inset is applied once here (and never by the individual
/// bodies), so the sheet resizes smoothly and text fields stay above the
/// keyboard without double padding.
Future<T?> showAppBottomSheet<T>({
  required BuildContext context,
  required String title,
  required AppSheetBodyBuilder bodyBuilder,
  Widget? footer,
  bool isDismissible = true,
  bool enableDrag = true,
}) {
  return showModalBottomSheet<T>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    isDismissible: isDismissible,
    enableDrag: enableDrag,
    barrierColor: Colors.transparent,
    backgroundColor: Colors.transparent,
    builder: (BuildContext ctx) {
      return _AppBottomSheet(
        title: title,
        bodyBuilder: bodyBuilder,
        footer: footer,
      );
    },
  );
}

class _AppBottomSheet extends StatelessWidget {
  const _AppBottomSheet({
    required this.title,
    required this.bodyBuilder,
    required this.footer,
  });

  final String title;
  final AppSheetBodyBuilder bodyBuilder;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final MediaQueryData media = MediaQuery.of(context);
    final double scale = media.size.width / AppBottomSheetStyle.figmaWidth;
    final double keyboardInset = media.viewInsets.bottom;
    final double safeTop = media.padding.top;
    final double safeBottom = media.padding.bottom;

    // SafeArea (applied by showModalBottomSheet) already consumes the system
    // insets; only the keyboard needs manual handling here.
    final double availableHeight = math.max(
      220.0,
      media.size.height - safeTop - safeBottom - keyboardInset,
    );

    final double chromeHeight =
        (AppBottomSheetStyle.closeButtonSize +
                AppBottomSheetStyle.closeToSheetGap) *
            scale;
    final double titleHeight = (AppBottomSheetStyle.titleTopPad +
            AppBottomSheetStyle.titleLineHeight +
            AppBottomSheetStyle.titleToBodyGap) *
        scale;
    final double footerHeight = footer == null
        ? AppBottomSheetStyle.bottomPad * scale
        : (AppBottomSheetStyle.actionGap + 133.2) * scale;
    final double maxBodyHeight = math.max(
      160.0,
      availableHeight - chromeHeight - titleHeight - footerHeight,
    );

    return AnimatedPadding(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOut,
      padding: EdgeInsets.only(bottom: keyboardInset),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: availableHeight),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Center(child: _SheetCloseButton(scale: scale)),
            SizedBox(height: AppBottomSheetStyle.closeToSheetGap * scale),
            Flexible(
              fit: FlexFit.loose,
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppBottomSheetStyle.sheetBackground,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(
                      AppBottomSheetStyle.sheetTopRadius * scale,
                    ),
                    topRight: Radius.circular(
                      AppBottomSheetStyle.sheetTopRadius * scale,
                    ),
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Padding(
                      padding: EdgeInsets.only(
                        left: AppBottomSheetStyle.paddingH * scale,
                        right: AppBottomSheetStyle.paddingH * scale,
                        top: AppBottomSheetStyle.titleTopPad * scale,
                        bottom: AppBottomSheetStyle.titleToBodyGap * scale,
                      ),
                      child: Text(
                        title,
                        style: TextStyle(
                          fontFamily: AppBottomSheetStyle.fontFamily,
                          fontSize: AppBottomSheetStyle.titleFontSize * scale,
                          fontWeight: FontWeight.w700,
                          height: AppBottomSheetStyle.titleLineHeight /
                              AppBottomSheetStyle.titleFontSize,
                          color: AppBottomSheetStyle.titleColor,
                        ),
                      ),
                    ),
                    Flexible(
                      fit: FlexFit.loose,
                      child: ConstrainedBox(
                        constraints: BoxConstraints(maxHeight: maxBodyHeight),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppBottomSheetStyle.paddingH * scale,
                          ),
                          child: bodyBuilder(context, scale, maxBodyHeight),
                        ),
                      ),
                    ),
                    if (footer != null)
                      Padding(
                        padding: EdgeInsets.fromLTRB(
                          AppBottomSheetStyle.paddingH * scale,
                          AppBottomSheetStyle.actionGap * scale,
                          AppBottomSheetStyle.paddingH * scale,
                          0.0,
                        ),
                        child: footer,
                      )
                    else
                      const SizedBox.shrink(),
                    Center(
                      child: Container(
                        width: AppBottomSheetStyle.gestureWidth * scale,
                        height: AppBottomSheetStyle.gestureHeight * scale,
                        decoration: BoxDecoration(
                          color: AppBottomSheetStyle.gestureColor,
                          borderRadius: BorderRadius.circular(
                            AppBottomSheetStyle.gestureRadius * scale,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: AppBottomSheetStyle.bottomPad * scale),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SheetCloseButton extends StatelessWidget {
  const _SheetCloseButton({required this.scale});

  final double scale;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).pop(),
      child: Container(
        width: AppBottomSheetStyle.closeButtonSize * scale,
        height: AppBottomSheetStyle.closeButtonSize * scale,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Color(0xFF17171D),
        ),
        child: Center(
          child: SvgPicture.asset(
            AppBottomSheetStyle.closeIconAsset,
            width: AppBottomSheetStyle.closeIconSize * scale,
            height: AppBottomSheetStyle.closeIconSize * scale,
          ),
        ),
      ),
    );
  }
}
