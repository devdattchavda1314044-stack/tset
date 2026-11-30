import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../widgets/app_bottom_sheet/app_bottom_sheet.dart';
import '../../widgets/app_bottom_sheet/app_sheet_fields.dart';
import '../profile_validators.dart';
import 'address_controller.dart';
import 'address_model.dart';

/// Shared Add/Edit Address sheet (Filter Modal presentation).
Future<void> showAddressFormModal(
  BuildContext context, {
  Address? address,
}) async {
  final GlobalKey<_AddressFormState> formKey = GlobalKey<_AddressFormState>();

  await showAppBottomSheet<bool>(
    context: context,
    title: address == null ? 'Add New Address' : 'Edit Address',
    bodyBuilder: (BuildContext context, double scale, double maxBodyHeight) {
      return _AddressForm(
        key: formKey,
        scale: scale,
        maxBodyHeight: maxBodyHeight,
        address: address,
      );
    },
    footer: AppSheetActionButton(
      label: 'Save Address',
      onTap: () => formKey.currentState?.submit(),
    ),
  );
}

class _AddressForm extends StatefulWidget {
  const _AddressForm({
    super.key,
    required this.scale,
    required this.maxBodyHeight,
    this.address,
  });

  final double scale;
  final double maxBodyHeight;
  final Address? address;

  @override
  State<_AddressForm> createState() => _AddressFormState();
}

class _AddressFormState extends State<_AddressForm> {
  late final TextEditingController _name;
  late final TextEditingController _phone;
  late final TextEditingController _house;
  late final TextEditingController _street;
  late final TextEditingController _area;
  late final TextEditingController _landmark;
  late final TextEditingController _city;
  late final TextEditingController _state;
  late final TextEditingController _pin;

  late AddressType _type;
  late bool _isPrimary;

  final Map<String, String?> _errors = <String, String?>{};

  double get _scale => widget.scale;

  @override
  void initState() {
    super.initState();
    final Address? existing = widget.address;
    _name = TextEditingController(text: existing?.fullName ?? '');
    _phone = TextEditingController(text: existing?.phone ?? '');
    _house = TextEditingController(text: existing?.houseFlat ?? '');
    _street = TextEditingController(text: existing?.buildingStreet ?? '');
    _area = TextEditingController(text: existing?.areaLocality ?? '');
    _landmark = TextEditingController(text: existing?.landmark ?? '');
    _city = TextEditingController(text: existing?.city ?? '');
    _state = TextEditingController(text: existing?.state ?? '');
    _pin = TextEditingController(text: existing?.pinCode ?? '');
    _type = existing?.type ?? AddressType.home;
    _isPrimary = existing?.isPrimary ?? false;
  }

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _house.dispose();
    _street.dispose();
    _area.dispose();
    _landmark.dispose();
    _city.dispose();
    _state.dispose();
    _pin.dispose();
    super.dispose();
  }

  void _clearError(String key) {
    if (_errors[key] != null) setState(() => _errors[key] = null);
  }

  String? _required(String key, String value) =>
      value.trim().isEmpty ? 'This field is required' : null;

  void submit() {
    final String name = _name.text.trim();
    final String phone = _phone.text.trim();
    final String house = _house.text.trim();
    final String street = _street.text.trim();
    final String area = _area.text.trim();
    final String city = _city.text.trim();
    final String state = _state.text.trim();
    final String pin = _pin.text.trim();

    final String? pinError = pin.isEmpty
        ? 'PIN Code is required'
        : (RegExp(r'^[1-9]\d{5}$').hasMatch(pin)
            ? null
            : 'Enter a valid 6-digit PIN Code');

    setState(() {
      _errors['name'] = _required('name', name);
      _errors['phone'] = validateIndianPhone(
        phone,
        emptyMessage: 'Phone number is required',
      );
      _errors['house'] = _required('house', house);
      _errors['street'] = _required('street', street);
      _errors['area'] = _required('area', area);
      _errors['city'] = _required('city', city);
      _errors['state'] = _required('state', state);
      _errors['pin'] = pinError;
    });

    if (_errors.values.any((String? error) => error != null)) return;

    final Address address = Address(
      id: widget.address?.id,
      fullName: name,
      phone: normaliseIndianPhone(phone),
      houseFlat: house,
      buildingStreet: street,
      areaLocality: area,
      landmark: _landmark.text.trim(),
      city: city,
      state: state,
      pinCode: pin,
      type: _type,
      isPrimary: _isPrimary,
    );

    if (widget.address == null) {
      AddressController.instance.add(address);
    } else {
      AddressController.instance.update(address);
    }
    Navigator.of(context).pop(true);
  }

  Widget _field({
    required String key,
    required String label,
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatters,
    int? maxLength,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 18.0 * _scale),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          AppSheetFieldLabel(label: label),
          AppSheetTextField(
            controller: controller,
            hint: hint,
            leadingIcon: icon,
            keyboardType: keyboardType,
            inputFormatters: inputFormatters,
            maxLength: maxLength,
            errorText: _errors[key],
            onChanged: (_) => _clearError(key),
          ),
        ],
      ),
    );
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
            _field(
              key: 'name',
              label: 'Full Name',
              controller: _name,
              hint: 'Recipient name',
              icon: Icons.person_outline_rounded,
              keyboardType: TextInputType.name,
            ),
            _field(
              key: 'phone',
              label: 'Phone Number',
              controller: _phone,
              hint: '10-digit mobile number',
              icon: Icons.phone_iphone_rounded,
              keyboardType: TextInputType.phone,
              maxLength: 15,
            ),
            _field(
              key: 'house',
              label: 'House / Flat Number',
              controller: _house,
              hint: 'Flat or house number',
              icon: Icons.house_outlined,
            ),
            _field(
              key: 'street',
              label: 'Building / Street',
              controller: _street,
              hint: 'Building name or street',
              icon: Icons.apartment_outlined,
            ),
            _field(
              key: 'area',
              label: 'Area / Locality',
              controller: _area,
              hint: 'Area or locality',
              icon: Icons.map_outlined,
            ),
            _field(
              key: 'landmark',
              label: 'Landmark (optional)',
              controller: _landmark,
              hint: 'Nearby landmark',
              icon: Icons.place_outlined,
            ),
            _field(
              key: 'city',
              label: 'City',
              controller: _city,
              hint: 'City',
              icon: Icons.location_city_outlined,
            ),
            _field(
              key: 'state',
              label: 'State',
              controller: _state,
              hint: 'State',
              icon: Icons.account_tree_outlined,
            ),
            _field(
              key: 'pin',
              label: 'PIN Code',
              controller: _pin,
              hint: '6-digit PIN Code',
              icon: Icons.markunread_mailbox_outlined,
              keyboardType: TextInputType.number,
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.digitsOnly,
              ],
              maxLength: 6,
            ),
            AppSheetFieldLabel(label: 'Address Type'),
            Row(
              children: <Widget>[
                for (final AddressType type in AddressType.values) ...<Widget>[
                  Expanded(
                    child: AppSheetChoiceChip(
                      label: type.label,
                      selected: _type == type,
                      onTap: () => setState(() => _type = type),
                    ),
                  ),
                  if (type != AddressType.values.last)
                    SizedBox(width: 12.0 * _scale),
                ],
              ],
            ),
            SizedBox(height: 20.0 * _scale),
            GestureDetector(
              onTap: () => setState(() => _isPrimary = !_isPrimary),
              behavior: HitTestBehavior.opaque,
              child: Row(
                children: <Widget>[
                  Icon(
                    _isPrimary
                        ? Icons.check_circle_rounded
                        : Icons.radio_button_unchecked_rounded,
                    size: 36.0 * _scale,
                    color: _isPrimary
                        ? const Color(0xFF328616)
                        : const Color(0xFF9CA1A6),
                  ),
                  SizedBox(width: 12.0 * _scale),
                  Text(
                    'Set as Primary Address',
                    style: TextStyle(
                      fontFamily: AppBottomSheetStyle.fontFamily,
                      fontSize: 29.0 * _scale,
                      fontWeight: FontWeight.w500,
                      color: AppBottomSheetStyle.titleColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
