import 'package:flutter/material.dart';

enum AddressType { home, work, other }

extension AddressTypeUi on AddressType {
  String get label => switch (this) {
        AddressType.home => 'Home',
        AddressType.work => 'Work',
        AddressType.other => 'Other',
      };

  IconData get icon => switch (this) {
        AddressType.home => Icons.home_outlined,
        AddressType.work => Icons.work_outline_rounded,
        AddressType.other => Icons.place_outlined,
      };
}

/// API-ready saved address. JSON keys match the planned remote payload so a
/// backend can replace the local repository without touching the UI.
class Address {
  Address({
    String? id,
    required this.fullName,
    required this.phone,
    required this.houseFlat,
    required this.buildingStreet,
    required this.areaLocality,
    this.landmark = '',
    required this.city,
    required this.state,
    required this.pinCode,
    this.type = AddressType.home,
    this.isPrimary = false,
  }) : id = id ?? 'addr-${DateTime.now().microsecondsSinceEpoch}';

  final String id;
  final String fullName;
  final String phone;
  final String houseFlat;
  final String buildingStreet;
  final String areaLocality;
  final String landmark;
  final String city;
  final String state;
  final String pinCode;
  final AddressType type;
  final bool isPrimary;

  String get displayAddress {
    final List<String> parts = <String>[
      houseFlat,
      buildingStreet,
      areaLocality,
      landmark,
      '$city, $state - $pinCode',
    ];
    return parts.where((String part) => part.trim().isNotEmpty).join(', ');
  }

  Address copyWith({
    String? fullName,
    String? phone,
    String? houseFlat,
    String? buildingStreet,
    String? areaLocality,
    String? landmark,
    String? city,
    String? state,
    String? pinCode,
    AddressType? type,
    bool? isPrimary,
  }) {
    return Address(
      id: id,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      houseFlat: houseFlat ?? this.houseFlat,
      buildingStreet: buildingStreet ?? this.buildingStreet,
      areaLocality: areaLocality ?? this.areaLocality,
      landmark: landmark ?? this.landmark,
      city: city ?? this.city,
      state: state ?? this.state,
      pinCode: pinCode ?? this.pinCode,
      type: type ?? this.type,
      isPrimary: isPrimary ?? this.isPrimary,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'fullName': fullName,
        'phone': phone,
        'houseFlat': houseFlat,
        'buildingStreet': buildingStreet,
        'areaLocality': areaLocality,
        'landmark': landmark,
        'city': city,
        'state': state,
        'pinCode': pinCode,
        'type': type.name,
        'isPrimary': isPrimary,
      };

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      id: json['id'] as String?,
      fullName: (json['fullName'] as String?) ?? '',
      phone: (json['phone'] as String?) ?? '',
      houseFlat: (json['houseFlat'] as String?) ?? '',
      buildingStreet: (json['buildingStreet'] as String?) ?? '',
      areaLocality: (json['areaLocality'] as String?) ?? '',
      landmark: (json['landmark'] as String?) ?? '',
      city: (json['city'] as String?) ?? '',
      state: (json['state'] as String?) ?? '',
      pinCode: (json['pinCode'] as String?) ?? '',
      type: AddressType.values.firstWhere(
        (AddressType value) => value.name == json['type'],
        orElse: () => AddressType.other,
      ),
      isPrimary: json['isPrimary'] == true,
    );
  }
}
