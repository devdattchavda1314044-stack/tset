import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_bottom_sheet.dart';

/// Text field shell taken from the Filter Modal's search field: white fill,
/// 0xFFD9DBE2 outline, rounded corners and Inter typography.
class AppSheetTextField extends StatelessWidget {
  const AppSheetTextField({
    super.key,
    required this.controller,
    this.focusNode,
    this.hint,
    this.leadingIcon,
    this.suffix,
    this.keyboardType,
    this.textInputAction,
    this.inputFormatters,
    this.obscureText = false,
    this.maxLines = 1,
    this.maxLength,
    this.enabled = true,
    this.errorText,
    this.onChanged,
    this.onSubmitted,
  });

  final TextEditingController controller;
  final FocusNode? focusNode;
  final String? hint;
  final IconData? leadingIcon;
  final Widget? suffix;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final bool obscureText;
  final int maxLines;
  final int? maxLength;
  final bool enabled;
  final String? errorText;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    final double scale =
        MediaQuery.sizeOf(context).width / AppBottomSheetStyle.figmaWidth;
    final Color borderColor = errorText != null
        ? const Color(0xFFD32F2F)
        : const Color(0xFFD9DBE2);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          height: 134.4 * scale,
          padding: EdgeInsets.only(left: 31.2 * scale),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(34.8 * scale),
            border: Border.all(
              color: borderColor,
              width: 2.16 * scale,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              if (leadingIcon != null) ...<Widget>[
                Icon(
                  leadingIcon,
                  size: 40.8 * scale,
                  color: const Color(0xFF363636),
                ),
                SizedBox(width: 28.8 * scale),
              ],
              Expanded(
                child: TextField(
                  controller: controller,
                  focusNode: focusNode,
                  keyboardType: keyboardType,
                  textInputAction: textInputAction,
                  inputFormatters: inputFormatters,
                  obscureText: obscureText,
                  maxLines: maxLines,
                  maxLength: maxLength,
                  enabled: enabled,
                  onChanged: onChanged,
                  onSubmitted: onSubmitted,
                  textAlignVertical: TextAlignVertical.center,
                  style: TextStyle(
                    fontFamily: AppBottomSheetStyle.fontFamily,
                    fontSize: 33.6 * scale,
                    fontWeight: FontWeight.w400,
                    height: 45.6 / 33.6,
                    color: AppBottomSheetStyle.titleColor,
                  ),
                  decoration: InputDecoration(
                    hintText: hint,
                    hintStyle: TextStyle(
                      fontFamily: AppBottomSheetStyle.fontFamily,
                      fontSize: 33.6 * scale,
                      fontWeight: FontWeight.w400,
                      height: 45.6 / 33.6,
                      color: const Color(0xFF767C8C),
                    ),
                    counterText: '',
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    disabledBorder: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.only(right: 14.0 * scale),
                  ),
                ),
              ),
              if (suffix != null)
                SizedBox(
                  width: 54.0 * scale,
                  height: 134.4 * scale,
                  child: Center(child: suffix),
                ),
              SizedBox(width: 20.0 * scale),
            ],
          ),
        ),
        if (errorText != null)
          Padding(
            padding: EdgeInsets.only(left: 8.0 * scale, top: 7.0 * scale),
            child: Text(
              errorText!,
              style: TextStyle(
                fontFamily: AppBottomSheetStyle.fontFamily,
                fontSize: 28.0 * scale,
                fontWeight: FontWeight.w500,
                height: 1.2,
                color: const Color(0xFFD32F2F),
              ),
            ),
          ),
      ],
    );
  }
}

/// Full-width green action button matching the Filter Modal's "Apply" button.
class AppSheetActionButton extends StatelessWidget {
  const AppSheetActionButton({
    super.key,
    required this.label,
    required this.onTap,
    this.enabled = true,
    this.height = 133.2,
    this.fontSize = 38.4,
  });

  final String label;
  final VoidCallback? onTap;
  final bool enabled;
  final double height;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final double scale =
        MediaQuery.sizeOf(context).width / AppBottomSheetStyle.figmaWidth;
    return SizedBox(
      width: double.infinity,
      height: height * scale,
      child: Material(
        color: enabled ? const Color(0xFF328616) : const Color(0xFFD0D4DD),
        borderRadius: BorderRadius.circular(33.6 * scale),
        child: InkWell(
          onTap: enabled ? onTap : null,
          borderRadius: BorderRadius.circular(33.6 * scale),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontFamily: AppBottomSheetStyle.fontFamily,
                fontSize: fontSize * scale,
                fontWeight: FontWeight.w400,
                height: 50.4 / 38.4,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Filter-style selectable chip used by the address type picker.
class AppSheetChoiceChip extends StatelessWidget {
  const AppSheetChoiceChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final double scale =
        MediaQuery.sizeOf(context).width / AppBottomSheetStyle.figmaWidth;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 96.0 * scale,
        padding: EdgeInsets.symmetric(horizontal: 26.0 * scale),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFE2F2EF) : Colors.white,
          borderRadius: BorderRadius.circular(25.2 * scale),
          border: Border.all(
            color: selected
                ? const Color(0xFF328616)
                : const Color(0xFFE4E7EF),
            width: 2.76 * scale,
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            fontFamily: AppBottomSheetStyle.fontFamily,
            fontSize: 30.0 * scale,
            fontWeight: FontWeight.w500,
            color: selected
                ? const Color(0xFF328616)
                : const Color(0xFF767C8C),
          ),
        ),
      ),
    );
  }
}

/// Small label used above sheet fields.
class AppSheetFieldLabel extends StatelessWidget {
  const AppSheetFieldLabel({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final double scale =
        MediaQuery.sizeOf(context).width / AppBottomSheetStyle.figmaWidth;
    return Padding(
      padding: EdgeInsets.only(bottom: 12.0 * scale),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: AppBottomSheetStyle.fontFamily,
          fontSize: 30.0 * scale,
          fontWeight: FontWeight.w600,
          color: AppBottomSheetStyle.titleColor,
        ),
      ),
    );
  }
}
