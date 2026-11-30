/// Shared phone validation for the profile, edit and address forms.
///
/// Mirrors the login flow's normalisation rules without duplicating the login
/// modal's private helpers.
String normaliseIndianPhone(String value) {
  String phone = value.replaceAll(RegExp(r'[\s\-()]'), '');
  if (phone.startsWith('+91')) phone = phone.substring(3);
  if (phone.startsWith('91') && phone.length == 12) phone = phone.substring(2);
  if (phone.startsWith('0') && phone.length == 11) phone = phone.substring(1);
  return phone;
}

bool isValidIndianPhone(String value) =>
    RegExp(r'^[6-9]\d{9}$').hasMatch(normaliseIndianPhone(value));

String? validateIndianPhone(String value, {required String emptyMessage}) {
  if (value.trim().isEmpty) return emptyMessage;
  if (!isValidIndianPhone(value)) return 'Enter a valid 10-digit mobile number';
  return null;
}
