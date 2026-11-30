import 'dart:async';

import 'package:flutter/material.dart';

import '../profile_theme.dart';

const List<String> _indianStates = <String>[
  'Andhra Pradesh',
  'Arunachal Pradesh',
  'Assam',
  'Bihar',
  'Chhattisgarh',
  'Delhi',
  'Goa',
  'Gujarat',
  'Haryana',
  'Himachal Pradesh',
  'Jharkhand',
  'Karnataka',
  'Kerala',
  'Madhya Pradesh',
  'Maharashtra',
  'Manipur',
  'Meghalaya',
  'Mizoram',
  'Nagaland',
  'Odisha',
  'Punjab',
  'Rajasthan',
  'Sikkim',
  'Tamil Nadu',
  'Telangana',
  'Tripura',
  'Uttar Pradesh',
  'Uttarakhand',
  'West Bengal',
  'Andaman and Nicobar Islands',
  'Chandigarh',
  'Dadra and Nagar Haveli and Daman and Diu',
  'Jammu and Kashmir',
  'Ladakh',
  'Lakshadweep',
  'Puducherry',
];

class SellOnUdurModal extends StatelessWidget {
  const SellOnUdurModal({super.key, required this.scale});

  final double scale;

  static Future<void> show(BuildContext context, double scale) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      isDismissible: true,
      enableDrag: true,
      useSafeArea: false,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black54,
      builder: (BuildContext context) => SellOnUdurModal(scale: scale),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.52,
      minChildSize: 0.36,
      maxChildSize: 0.92,
      shouldCloseOnMinExtent: true,
      builder: (BuildContext context, ScrollController scrollController) {
        return Material(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24 * scale)),
          clipBehavior: Clip.antiAlias,
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                _header(context),
                Expanded(
                  child: _SellerForm(
                    scale: scale,
                    scrollController: scrollController,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _header(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(24 * scale, 8 * scale, 12 * scale, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Center(
            child: Container(
              width: 38 * scale,
              height: 4 * scale,
              decoration: BoxDecoration(
                color: const Color(0xFFDDE1E6),
                borderRadius: BorderRadius.circular(2 * scale),
              ),
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: IconButton(
              onPressed: () => Navigator.of(context).pop(),
              padding: EdgeInsets.zero,
              constraints: BoxConstraints.tightFor(
                width: 36 * scale,
                height: 36 * scale,
              ),
              icon: Icon(
                Icons.close_rounded,
                size: 21 * scale,
                color: ProfileTheme.textPrimary,
              ),
            ),
          ),
          Text(
            'Sell on UDUR',
            style: TextStyle(
              fontFamily: ProfileTheme.fontFamily,
              fontSize: 21 * scale,
              fontWeight: FontWeight.w900,
              height: 1.1,
              color: ProfileTheme.textPrimary,
            ),
          ),
          SizedBox(height: 4 * scale),
          Text(
            'Join UDUR and grow your business with us.',
            style: TextStyle(
              fontFamily: ProfileTheme.fontFamily,
              fontSize: 12.5 * scale,
              fontWeight: FontWeight.w600,
              height: 1.2,
              color: ProfileTheme.textSecondary,
            ),
          ),
          SizedBox(height: 14 * scale),
        ],
      ),
    );
  }
}

class _SellerForm extends StatefulWidget {
  const _SellerForm({required this.scale, required this.scrollController});

  final double scale;
  final ScrollController scrollController;

  @override
  State<_SellerForm> createState() => _SellerFormState();
}

class _SellerFormState extends State<_SellerForm> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();

  String? _businessType;
  String? _stateName;
  bool? _registered;
  bool? _hasGst;

  final Map<String, String?> _errors = <String, String?>{};
  Timer? _cooldown;

  double get _scale => widget.scale;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _cityController.dispose();
    _cooldown?.cancel();
    super.dispose();
  }

  bool _validate() {
    _errors.clear();
    final String name = _nameController.text.trim();
    final String email = _emailController.text.trim();
    final String city = _cityController.text.trim();

    if (name.isEmpty) {
      _errors['name'] = 'Please enter your full name';
    }
    if (email.isEmpty) {
      _errors['email'] = 'Please enter your email address';
    } else if (!RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    ).hasMatch(email)) {
      _errors['email'] = 'Please enter a valid email address';
    }
    if (city.isEmpty) {
      _errors['city'] = 'Please enter your city';
    }
    if (_businessType == null) {
      _errors['businessType'] = 'Please select a business type';
    }
    if (_stateName == null) {
      _errors['state'] = 'Please select your state';
    }
    if (_registered == null) {
      _errors['registered'] = 'Please select an option';
    }
    if (_hasGst == null) {
      _errors['gst'] = 'Please select an option';
    }
    return _errors.isEmpty;
  }

  void _submit() {
    if (_cooldown != null && _cooldown!.isActive) return;
    if (!_validate()) {
      setState(() {});
      return;
    }

    FocusManager.instance.primaryFocus?.unfocus();
    _cooldown?.cancel();
    _cooldown = Timer(const Duration(milliseconds: 1200), () {});

    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            'Seller registration is not yet connected to a submission service. Your details were not sent.',
            style: TextStyle(
              fontFamily: ProfileTheme.fontFamily,
              fontWeight: FontWeight.w600,
            ),
          ),
          behavior: SnackBarBehavior.floating,
          backgroundColor: ProfileTheme.textPrimary,
          margin: EdgeInsets.fromLTRB(16 * _scale, 0, 16 * _scale, 16 * _scale),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
      );
  }

  Future<void> _openOptions(
    BuildContext fieldContext,
    String errorKey,
    List<String> options,
    ValueChanged<String?> onChanged,
  ) async {
    FocusManager.instance.primaryFocus?.unfocus();
    final RenderBox? box = fieldContext.findRenderObject() as RenderBox?;
    if (box == null || !box.attached) return;
    final Rect fieldRect = box.localToGlobal(Offset.zero) & box.size;
    final Rect anchor = Rect.fromLTWH(
      fieldRect.left,
      fieldRect.bottom + 4 * _scale,
      fieldRect.width,
      0,
    );

    final String? picked = await showMenu<String>(
      context: fieldContext,
      position: RelativeRect.fromRect(
        anchor,
        Offset.zero & MediaQuery.sizeOf(fieldContext),
      ),
      color: Colors.white,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12 * _scale),
      ),
      items: options
          .map(
            (String option) => PopupMenuItem<String>(
              value: option,
              height: 42 * _scale,
              child: Text(
                option,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontFamily: ProfileTheme.fontFamily,
                  fontSize: 13 * _scale,
                  fontWeight: FontWeight.w600,
                  color: ProfileTheme.textPrimary,
                ),
              ),
            ),
          )
          .toList(),
    );

    if (picked != null && mounted) {
      setState(() {
        _errors.remove(errorKey);
        onChanged(picked);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: widget.scrollController,
      physics: const ClampingScrollPhysics(),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: EdgeInsets.fromLTRB(24 * _scale, 0, 24 * _scale, 24 * _scale),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          _textField(
            label: 'Full Name',
            hint: 'Enter your full name',
            icon: Icons.person_outline_rounded,
            errorKey: 'name',
            controller: _nameController,
          ),
          SizedBox(height: 14 * _scale),
          _textField(
            label: 'Email Address',
            hint: 'Enter your email address',
            icon: Icons.mail_outline_rounded,
            errorKey: 'email',
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
          ),
          SizedBox(height: 14 * _scale),
          _textField(
            label: 'City',
            hint: 'Enter your city',
            icon: Icons.location_city_outlined,
            errorKey: 'city',
            controller: _cityController,
            textInputAction: TextInputAction.done,
          ),
          SizedBox(height: 14 * _scale),
          _dropdownField(
            label: 'Business Type',
            hint: 'Select business type',
            icon: Icons.storefront_outlined,
            errorKey: 'businessType',
            value: _businessType,
            options: const <String>['Shop', 'Services'],
            onChanged: (String? value) => _businessType = value,
          ),
          SizedBox(height: 14 * _scale),
          _dropdownField(
            label: 'State',
            hint: 'Select your state',
            icon: Icons.map_outlined,
            errorKey: 'state',
            value: _stateName,
            options: _indianStates,
            onChanged: (String? value) => _stateName = value,
          ),
          SizedBox(height: 14 * _scale),
          _segmentField(
            label: 'Is your business registered?',
            errorKey: 'registered',
            value: _registered,
            onChanged: (bool value) => _registered = value,
          ),
          SizedBox(height: 14 * _scale),
          _segmentField(
            label: 'Do you have a GST number?',
            errorKey: 'gst',
            value: _hasGst,
            onChanged: (bool value) => _hasGst = value,
          ),
          SizedBox(height: 22 * _scale),
          _submitButton(),
        ],
      ),
    );
  }

  Widget _textField({
    required String label,
    required String hint,
    required IconData icon,
    required String errorKey,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
    TextInputAction textInputAction = TextInputAction.next,
  }) {
    final String? error = _errors[errorKey];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        _label(label),
        SizedBox(height: 7 * _scale),
        _shell(
          icon: icon,
          error: error != null,
          child: TextField(
            controller: controller,
            keyboardType: keyboardType,
            textInputAction: textInputAction,
            maxLines: 1,
            textAlignVertical: TextAlignVertical.center,
            style: _inputStyle(),
            decoration: _decoration(hint),
          ),
        ),
        if (error != null) _errorText(error),
      ],
    );
  }

  Widget _dropdownField({
    required String label,
    required String hint,
    required IconData icon,
    required String errorKey,
    required String? value,
    required List<String> options,
    required ValueChanged<String?> onChanged,
  }) {
    final String? error = _errors[errorKey];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        _label(label),
        SizedBox(height: 7 * _scale),
        _shell(
          icon: icon,
          error: error != null,
          child: Builder(
            builder: (BuildContext fieldContext) {
              return SizedBox(
                height: 50 * _scale,
                child: InkWell(
                  onTap: () => _openOptions(fieldContext, errorKey, options, onChanged),
                  child: Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          value ?? hint,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: value == null ? _hintStyle() : _inputStyle(),
                        ),
                      ),
                      SizedBox(width: 6 * _scale),
                      Icon(
                        Icons.keyboard_arrow_down_rounded,
                        size: 20 * _scale,
                        color: ProfileTheme.textSecondary,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        if (error != null) _errorText(error),
      ],
    );
  }

  Widget _segmentField({
    required String label,
    required String errorKey,
    required bool? value,
    required ValueChanged<bool> onChanged,
  }) {
    final String? error = _errors[errorKey];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        _label(label),
        SizedBox(height: 8 * _scale),
        Row(
          children: <Widget>[
            for (final bool option in <bool>[true, false]) ...<Widget>[
              if (option == false) SizedBox(width: 10 * _scale),
              GestureDetector(
                onTap: () => setState(() {
                  _errors.remove(errorKey);
                  onChanged(option);
                }),
                child: Container(
                  width: 94 * _scale,
                  height: 40 * _scale,
                  decoration: BoxDecoration(
                    color: value == option
                        ? ProfileTheme.green
                        : const Color(0xFFF3F5F7),
                    borderRadius: BorderRadius.circular(10 * _scale),
                    border: Border.all(
                      color: value == option
                          ? ProfileTheme.green
                          : const Color(0xFFE2E6EA),
                    ),
                  ),
                  child: Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Container(
                          width: 14 * _scale,
                          height: 14 * _scale,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: value == option ? Colors.white : Colors.transparent,
                            border: Border.all(
                              color: value == option
                                  ? Colors.white
                                  : const Color(0xFFB9BFC5),
                              width: 1.5,
                            ),
                          ),
                          child: value == option
                              ? Icon(
                                  Icons.check,
                                  size: 10 * _scale,
                                  color: ProfileTheme.green,
                                )
                              : null,
                        ),
                        SizedBox(width: 6 * _scale),
                        Text(
                          option ? 'Yes' : 'No',
                          style: TextStyle(
                            fontFamily: ProfileTheme.fontFamily,
                            fontSize: 12.5 * _scale,
                            fontWeight: FontWeight.w700,
                            color: value == option
                                ? Colors.white
                                : ProfileTheme.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
        if (error != null) _errorText(error),
      ],
    );
  }

  Widget _label(String text) {
    return Text(
      text,
      style: TextStyle(
        fontFamily: ProfileTheme.fontFamily,
        fontSize: 12.5 * _scale,
        fontWeight: FontWeight.w800,
        height: 1.2,
        color: ProfileTheme.textPrimary,
      ),
    );
  }

  Widget _shell({
    required bool error,
    required IconData icon,
    required Widget child,
  }) {
    return Container(
      height: 50 * _scale,
      padding: EdgeInsets.only(left: 13 * _scale, right: 12 * _scale),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12 * _scale),
        border: Border.all(
          color: error ? const Color(0xFFD32F2F) : const Color(0xFFD7DBE0),
          width: error ? 1.4 : 1.1,
        ),
      ),
      child: Row(
        children: <Widget>[
          Icon(icon, size: 19 * _scale, color: ProfileTheme.textSecondary),
          SizedBox(width: 8 * _scale),
          Expanded(child: child),
        ],
      ),
    );
  }

  TextStyle _inputStyle() {
    return TextStyle(
      fontFamily: ProfileTheme.fontFamily,
      fontSize: 13 * _scale,
      fontWeight: FontWeight.w600,
      height: 1.2,
      color: ProfileTheme.textPrimary,
    );
  }

  TextStyle _hintStyle() {
    return TextStyle(
      fontFamily: ProfileTheme.fontFamily,
      fontSize: 13 * _scale,
      fontWeight: FontWeight.w500,
      color: ProfileTheme.textSecondary,
    );
  }

  InputDecoration _decoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: _hintStyle(),
      border: InputBorder.none,
      isDense: true,
      contentPadding: EdgeInsets.symmetric(vertical: 12 * _scale),
    );
  }

  Widget _errorText(String value) {
    return Padding(
      padding: EdgeInsets.only(left: 3 * _scale, top: 6 * _scale),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(
            Icons.error_outline_rounded,
            size: 13 * _scale,
            color: const Color(0xFFD32F2F),
          ),
          SizedBox(width: 4 * _scale),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontFamily: ProfileTheme.fontFamily,
                fontSize: 11 * _scale,
                fontWeight: FontWeight.w600,
                color: const Color(0xFFD32F2F),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _submitButton() {
    return SizedBox(
      width: double.infinity,
      height: 50 * _scale,
      child: Material(
        color: ProfileTheme.textPrimary,
        borderRadius: BorderRadius.circular(12 * _scale),
        child: InkWell(
          onTap: _submit,
          borderRadius: BorderRadius.circular(12 * _scale),
          child: Center(
            child: Text(
              'Submit',
              style: TextStyle(
                fontFamily: ProfileTheme.fontFamily,
                fontSize: 14.5 * _scale,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
