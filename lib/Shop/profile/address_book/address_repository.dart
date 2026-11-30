import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'address_model.dart';

/// Local persistence seam for saved addresses.
///
/// A remote implementation can replace this class later; the controller and
/// UI only depend on [load] / [save].
class AddressRepository {
  AddressRepository._();

  static final AddressRepository instance = AddressRepository._();

  static const String storageKey = 'udur_addresses_v1';

  Future<List<Address>> load() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final String? raw = prefs.getString(storageKey);
      if (raw == null || raw.isEmpty) return <Address>[];
      final Object? decoded = jsonDecode(raw);
      if (decoded is! List<dynamic>) return <Address>[];
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(Address.fromJson)
          .toList(growable: true);
    } catch (_) {
      return <Address>[];
    }
  }

  Future<void> save(List<Address> addresses) async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        storageKey,
        jsonEncode(
          addresses.map((Address address) => address.toJson()).toList(),
        ),
      );
    } catch (_) {
      // Best effort: the in-memory controller remains authoritative.
    }
  }
}
