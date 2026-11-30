import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Default contact used by the existing Profile Screen before login/editing.
const String kDefaultProfilePhone = '7878331246';

/// Local, API-ready profile model. Photos are stored as base64 so the existing
/// SharedPreferences architecture can persist them across restarts without
/// adding another storage dependency.
class ProfileData {
  const ProfileData({
    this.name = 'Your account',
    this.phone = kDefaultProfilePhone,
    this.photoBase64,
  });

  final String name;
  final String phone;
  final String? photoBase64;

  Uint8List? get photoBytes {
    final String? value = photoBase64;
    if (value == null || value.isEmpty) return null;
    try {
      return base64Decode(value);
    } catch (_) {
      return null;
    }
  }

  ProfileData copyWith({
    String? name,
    String? phone,
    String? photoBase64,
    bool clearPhoto = false,
  }) {
    return ProfileData(
      name: name ?? this.name,
      phone: phone ?? this.phone,
      photoBase64: clearPhoto ? null : (photoBase64 ?? this.photoBase64),
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'name': name,
        'phone': phone,
        if (photoBase64 != null) 'photoBase64': photoBase64,
      };

  factory ProfileData.fromJson(Map<String, dynamic> json) {
    return ProfileData(
      name: json['name'] is String && (json['name'] as String).isNotEmpty
          ? json['name'] as String
          : 'Your account',
      phone: json['phone'] is String && (json['phone'] as String).isNotEmpty
          ? json['phone'] as String
          : kDefaultProfilePhone,
      photoBase64: json['photoBase64'] is String
          ? json['photoBase64'] as String
          : null,
    );
  }
}

/// Single source of truth for the editable profile fields.
///
/// Uses the same singleton + SharedPreferences pattern as
/// [AppThemeController] and never stores credentials.
class ProfileController extends ChangeNotifier {
  ProfileController._();

  static final ProfileController instance = ProfileController._();

  static const String storageKey = 'udur_profile_v1';

  ProfileData _data = const ProfileData();

  ProfileData get data => _data;

  Future<void> load() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final String? raw = prefs.getString(storageKey);
      if (raw == null || raw.isEmpty) return;
      final Object? decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) return;
      _data = ProfileData.fromJson(decoded);
      notifyListeners();
    } catch (_) {
      // Corrupt or unavailable local storage must not break the screen.
    }
  }

  Future<void> update({
    String? name,
    String? phone,
    Uint8List? photoBytes,
    bool clearPhoto = false,
  }) async {
    final String? encodedPhoto = photoBytes == null
        ? null
        : base64Encode(photoBytes);
    _data = _data.copyWith(
      name: name,
      phone: phone,
      photoBase64: encodedPhoto,
      clearPhoto: clearPhoto,
    );
    notifyListeners();
    unawaited(_persist());
  }

  Future<void> setPhone(String phone) => update(phone: phone);

  Future<void> _persist() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString(storageKey, jsonEncode(_data.toJson()));
    } catch (_) {
      // Persistence is best-effort; in-memory state stays authoritative.
    }
  }
}
