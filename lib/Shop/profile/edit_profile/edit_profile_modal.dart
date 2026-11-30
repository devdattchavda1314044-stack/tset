import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../widgets/app_bottom_sheet/app_bottom_sheet.dart';
import '../../widgets/app_bottom_sheet/app_sheet_fields.dart';
import '../profile_state/profile_controller.dart';
import '../profile_validators.dart';
import 'profile_photo_picker.dart';

/// Opens the Edit Profile sheet using the shared Filter Modal presentation.
Future<void> showEditProfileModal(BuildContext context) async {
  final GlobalKey<_EditProfileFormState> formKey =
      GlobalKey<_EditProfileFormState>();

  await showAppBottomSheet<bool>(
    context: context,
    title: 'Edit Profile',
    bodyBuilder: (BuildContext context, double scale, double maxBodyHeight) {
      return _EditProfileForm(
        key: formKey,
        scale: scale,
        maxBodyHeight: maxBodyHeight,
      );
    },
    footer: AppSheetActionButton(
      label: 'Save Changes',
      onTap: () => formKey.currentState?.submit(),
    ),
  );
}

class _EditProfileForm extends StatefulWidget {
  const _EditProfileForm({
    super.key,
    required this.scale,
    required this.maxBodyHeight,
  });

  final double scale;
  final double maxBodyHeight;

  @override
  State<_EditProfileForm> createState() => _EditProfileFormState();
}

class _EditProfileFormState extends State<_EditProfileForm> {
  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;
  late final FocusNode _nameFocusNode;
  late final FocusNode _phoneFocusNode;
  Uint8List? _photoBytes;

  String? _nameError;
  String? _phoneError;

  double get _scale => widget.scale;

  @override
  void initState() {
    super.initState();
    final ProfileData profile = ProfileController.instance.data;
    _nameController = TextEditingController(text: profile.name);
    _phoneController = TextEditingController(text: profile.phone);
    _nameFocusNode = FocusNode();
    _phoneFocusNode = FocusNode();
    _photoBytes = profile.photoBytes;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _nameFocusNode.dispose();
    _phoneFocusNode.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto() async {
    try {
      // Created on demand; a cancelled pick leaves the current photo intact.
      final ImagePicker picker = ImagePicker();
      final XFile? file = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
        maxWidth: 1200,
        maxHeight: 1200,
      );
      if (file == null) return;
      final Uint8List bytes = await file.readAsBytes();
      if (!mounted) return;
      setState(() => _photoBytes = bytes);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to open the gallery right now.'),
          behavior: SnackBarBehavior.floating,
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  void submit() {
    final String name = _nameController.text.trim();
    final String phone = _phoneController.text.trim();

    final String? nameError = name.isEmpty ? 'Name cannot be empty' : null;
    final String? phoneError = validateIndianPhone(
      phone,
      emptyMessage: 'Phone number cannot be empty',
    );

    setState(() {
      _nameError = nameError;
      _phoneError = phoneError;
    });

    if (nameError != null) {
      _nameFocusNode.requestFocus();
      return;
    }
    if (phoneError != null) {
      _phoneFocusNode.requestFocus();
      return;
    }

    FocusManager.instance.primaryFocus?.unfocus();
    ProfileController.instance.update(
      name: name,
      phone: normaliseIndianPhone(phone),
      photoBytes: _photoBytes,
    );
    Navigator.of(context).pop(true);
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
            Center(
              child: ProfilePhotoPicker(
                scale: _scale,
                photoBytes: _photoBytes,
                onTap: _pickPhoto,
              ),
            ),
            SizedBox(height: 36.0 * _scale),
            const AppSheetFieldLabel(label: 'Name'),
            AppSheetTextField(
              controller: _nameController,
              focusNode: _nameFocusNode,
              hint: 'Enter your name',
              leadingIcon: Icons.person_outline_rounded,
              keyboardType: TextInputType.name,
              textInputAction: TextInputAction.next,
              errorText: _nameError,
              onChanged: (_) {
                if (_nameError != null) setState(() => _nameError = null);
              },
              onSubmitted: (_) => _phoneFocusNode.requestFocus(),
            ),
            SizedBox(height: 26.0 * _scale),
            const AppSheetFieldLabel(label: 'Phone Number'),
            AppSheetTextField(
              controller: _phoneController,
              focusNode: _phoneFocusNode,
              hint: 'Enter 10-digit mobile number',
              leadingIcon: Icons.phone_iphone_rounded,
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.done,
              maxLength: 15,
              errorText: _phoneError,
              onChanged: (_) {
                if (_phoneError != null) setState(() => _phoneError = null);
              },
              onSubmitted: (_) => submit(),
            ),
          ],
        ),
      ),
    );
  }
}
