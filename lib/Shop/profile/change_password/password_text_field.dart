import 'package:flutter/material.dart';

import '../../widgets/app_bottom_sheet/app_bottom_sheet.dart';
import '../../widgets/app_bottom_sheet/app_sheet_fields.dart';

/// Password field with its own show/hide control.
///
/// The controller, focus node and obscure notifier are owned by the modal and
/// passed in, so rebuilds never recreate them and text/cursor alignment with
/// the hint and password dots stays consistent.
class PasswordTextField extends StatelessWidget {
  const PasswordTextField({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.obscure,
    required this.label,
    required this.hint,
    this.errorText,
    this.textInputAction = TextInputAction.next,
    this.onChanged,
    this.onSubmitted,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueNotifier<bool> obscure;
  final String label;
  final String hint;
  final String? errorText;
  final TextInputAction textInputAction;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        AppSheetFieldLabel(label: label),
        ValueListenableBuilder<bool>(
          valueListenable: obscure,
          builder: (BuildContext context, bool hidden, Widget? _) {
            return AppSheetTextField(
              controller: controller,
              focusNode: focusNode,
              hint: hint,
              leadingIcon: Icons.lock_outline_rounded,
              obscureText: hidden,
              textInputAction: textInputAction,
              errorText: errorText,
              onChanged: onChanged,
              onSubmitted: onSubmitted,
              suffix: IconButton(
                padding: EdgeInsets.zero,
                onPressed: () => obscure.value = !hidden,
                icon: Icon(
                  hidden
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  size: 38.0 *
                      MediaQuery.sizeOf(context).width /
                      AppBottomSheetStyle.figmaWidth,
                  color: const Color(0xFF767C8C),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
