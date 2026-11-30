import 'package:flutter/material.dart';

import '../../widgets/app_bottom_sheet/app_bottom_sheet.dart';
import '../../widgets/app_bottom_sheet/app_sheet_fields.dart';
import '../login_registration/login_registration_modal.dart';
import 'password_text_field.dart';

/// Opens the Change Password sheet using the shared Filter Modal presentation.
Future<void> showChangePasswordModal(BuildContext context) async {
  final GlobalKey<_ChangePasswordFormState> formKey =
      GlobalKey<_ChangePasswordFormState>();

  await showAppBottomSheet<bool>(
    context: context,
    title: 'Change Password',
    bodyBuilder: (BuildContext context, double scale, double maxBodyHeight) {
      return _ChangePasswordForm(
        key: formKey,
        scale: scale,
        maxBodyHeight: maxBodyHeight,
      );
    },
    footer: AppSheetActionButton(
      label: 'Change Password',
      onTap: () => formKey.currentState?.submit(),
    ),
  );
}

class _ChangePasswordForm extends StatefulWidget {
  const _ChangePasswordForm({
    super.key,
    required this.scale,
    required this.maxBodyHeight,
  });

  final double scale;
  final double maxBodyHeight;

  @override
  State<_ChangePasswordForm> createState() => _ChangePasswordFormState();
}

class _ChangePasswordFormState extends State<_ChangePasswordForm> {
  /// Mirrors the existing authentication policy in the login modal.
  /// Configurable so a future policy service can replace it.
  static const int minimumPasswordLength = 6;

  final TextEditingController _oldController = TextEditingController();
  final TextEditingController _newController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();
  final FocusNode _oldFocus = FocusNode();
  final FocusNode _newFocus = FocusNode();
  final FocusNode _confirmFocus = FocusNode();
  final ValueNotifier<bool> _hideOld = ValueNotifier<bool>(true);
  final ValueNotifier<bool> _hideNew = ValueNotifier<bool>(true);
  final ValueNotifier<bool> _hideConfirm = ValueNotifier<bool>(true);

  String? _oldError;
  String? _newError;
  String? _confirmError;

  double get _scale => widget.scale;

  @override
  void dispose() {
    // Never persist or log credentials — controllers are cleared on close.
    _oldController.clear();
    _newController.clear();
    _confirmController.clear();
    _oldController.dispose();
    _newController.dispose();
    _confirmController.dispose();
    _oldFocus.dispose();
    _newFocus.dispose();
    _confirmFocus.dispose();
    _hideOld.dispose();
    _hideNew.dispose();
    _hideConfirm.dispose();
    super.dispose();
  }

  void _clearError(String field) {
    setState(() {
      switch (field) {
        case 'old':
          _oldError = null;
        case 'new':
          _newError = null;
        case 'confirm':
          _confirmError = null;
      }
    });
  }

  void submit() {
    final String oldPassword = _oldController.text;
    final String newPassword = _newController.text;
    final String confirmPassword = _confirmController.text;

    String? oldError;
    String? newError;
    String? confirmError;

    if (oldPassword.isEmpty) oldError = 'Old password is required';
    if (newPassword.isEmpty) {
      newError = 'New password is required';
    } else if (newPassword.length < minimumPasswordLength) {
      newError = 'Password must be at least $minimumPasswordLength characters';
    } else if (newPassword == oldPassword) {
      newError = 'New password must be different from the old password';
    }
    if (confirmPassword.isEmpty) {
      confirmError = 'Please confirm your new password';
    } else if (confirmPassword != newPassword) {
      confirmError = 'Passwords do not match';
    }

    setState(() {
      _oldError = oldError;
      _newError = newError;
      _confirmError = confirmError;
    });

    if (oldError != null) {
      _oldFocus.requestFocus();
      return;
    }
    if (newError != null) {
      _newFocus.requestFocus();
      return;
    }
    if (confirmError != null) {
      _confirmFocus.requestFocus();
      return;
    }

    // Verify through the existing authentication mechanism. This intentionally
    // rejects unknown old passwords rather than accepting every value.
    if (!LoginMockCredentials.validatePassword(oldPassword)) {
      setState(() => _oldError = 'Old password is incorrect');
      _oldFocus.requestFocus();
      return;
    }

    // No password-change backend exists. Validation is complete, but nothing
    // is stored and no success claim is made.
    _oldController.clear();
    _newController.clear();
    _confirmController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Password changes are not connected to an authentication service yet. '
          'No password was saved.',
        ),
        behavior: SnackBarBehavior.floating,
        duration: Duration(seconds: 3),
      ),
    );
    Navigator.of(context).pop(false);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const ClampingScrollPhysics(),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: widget.maxBodyHeight),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            PasswordTextField(
              controller: _oldController,
              focusNode: _oldFocus,
              obscure: _hideOld,
              label: 'Old Password',
              hint: 'Enter your current password',
              errorText: _oldError,
              onChanged: (_) => _clearError('old'),
              onSubmitted: (_) => _newFocus.requestFocus(),
            ),
            SizedBox(height: 22.0 * _scale),
            PasswordTextField(
              controller: _newController,
              focusNode: _newFocus,
              obscure: _hideNew,
              label: 'New Password',
              hint: 'Enter a new password',
              errorText: _newError,
              onChanged: (_) => _clearError('new'),
              onSubmitted: (_) => _confirmFocus.requestFocus(),
            ),
            SizedBox(height: 22.0 * _scale),
            PasswordTextField(
              controller: _confirmController,
              focusNode: _confirmFocus,
              obscure: _hideConfirm,
              label: 'Confirm New Password',
              hint: 'Re-enter the new password',
              errorText: _confirmError,
              textInputAction: TextInputAction.done,
              onChanged: (_) => _clearError('confirm'),
              onSubmitted: (_) => submit(),
            ),
          ],
        ),
      ),
    );
  }
}
