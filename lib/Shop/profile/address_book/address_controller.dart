import 'dart:async';

import 'package:flutter/foundation.dart';

import 'address_model.dart';
import 'address_repository.dart';

/// Single source of truth for saved addresses and the primary selection.
class AddressController extends ChangeNotifier {
  AddressController._();

  static final AddressController instance = AddressController._();

  List<Address> _addresses = <Address>[];

  List<Address> get addresses => List<Address>.unmodifiable(_addresses);

  Address? get primary {
    for (final Address address in _addresses) {
      if (address.isPrimary) return address;
    }
    return null;
  }

  bool get isEmpty => _addresses.isEmpty;

  Future<void> load() async {
    _addresses = await AddressRepository.instance.load();
    _ensurePrimary();
    notifyListeners();
  }

  Future<void> add(Address address) async {
    final bool makePrimary = _addresses.isEmpty || address.isPrimary;
    _addresses.add(
      makePrimary ? address.copyWith(isPrimary: true) : address,
    );
    if (makePrimary) _demoteAllExcept(address.id);
    notifyListeners();
    unawaited(_persist());
  }

  Future<void> update(Address address) async {
    final int index = _addresses.indexWhere(
      (Address item) => item.id == address.id,
    );
    if (index < 0) return;

    Address updated = address;
    if (_addresses.length == 1 || address.isPrimary) {
      updated = address.copyWith(isPrimary: true);
    }
    _addresses[index] = updated;
    if (updated.isPrimary) {
      _demoteAllExcept(updated.id);
    } else {
      _ensurePrimary();
    }
    notifyListeners();
    unawaited(_persist());
  }

  Future<void> remove(String id) async {
    final int index = _addresses.indexWhere(
      (Address item) => item.id == id,
    );
    if (index < 0) return;

    final bool wasPrimary = _addresses[index].isPrimary;
    _addresses.removeAt(index);
    if (wasPrimary && _addresses.isNotEmpty) {
      _addresses[0] = _addresses[0].copyWith(isPrimary: true);
      _demoteAllExcept(_addresses[0].id);
    }
    _ensurePrimary();
    notifyListeners();
    unawaited(_persist());
  }

  Future<void> setPrimary(String id) async {
    final int index = _addresses.indexWhere(
      (Address item) => item.id == id,
    );
    if (index < 0 || _addresses[index].isPrimary) return;

    _addresses[index] = _addresses[index].copyWith(isPrimary: true);
    _demoteAllExcept(id);
    notifyListeners();
    unawaited(_persist());
  }

  void _demoteAllExcept(String id) {
    for (int i = 0; i < _addresses.length; i++) {
      if (_addresses[i].id != id && _addresses[i].isPrimary) {
        _addresses[i] = _addresses[i].copyWith(isPrimary: false);
      }
    }
  }

  void _ensurePrimary() {
    if (_addresses.isEmpty) return;
    if (_addresses.any((Address address) => address.isPrimary)) return;
    _addresses[0] = _addresses[0].copyWith(isPrimary: true);
    unawaited(_persist());
  }

  Future<void> _persist() => AddressRepository.instance.save(_addresses);
}
