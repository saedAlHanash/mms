import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:mms/features/members/data/response/member_response.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:mms/features/auth/data/response/login_response.dart';
import 'package:mms/core/strings/enum_manager.dart';

class AppSharedPreference {
  static const _token = '1';
  static const _tokenVC = '_tokenVC';
  static const _phoneNumber = '2';
  static const _fireToken = '3';
  static const _lang = '4';
  static const _screenType = '5';
  static const _user = '6';
  static const _notifications = '7';
  static const _party = '8';
  static const _readNotifications = 'readNotifications';
  static const _themeMode = 'themeMode';

  static late SharedPreferences _prefs;

  static Future<void> init(SharedPreferences preferences) async {
    _prefs = preferences;
  }

  static void cashToken(String? token) {
    if (token == null) return;
    _prefs.setString(_token, token);
  }

  static void cashTokenVC(String? token) {
    if (token == null) return;
    _prefs.setString(_tokenVC, token);
  }

  static String get getTokenVC => _prefs.getString(_tokenVC) ?? '';

  static String get getToken => _prefs.getString(_token) ?? '';

  static Future<void> cashUser(LoginResponse user) async {
    final json = user.toJson();
    await _prefs.setString(_user, jsonEncode(json));
  }

  static LoginResponse get getUser => LoginResponse.fromJson(jsonDecode(_prefs.getString(_user) ?? '{}'));

  static Future<void> cashParty(Party user) async {
    final json = user.toJson();
    await _prefs.setString(_party, jsonEncode(json));
  }

  static Party get getParty => Party.fromJson(jsonDecode(_prefs.getString(_party) ?? '{}'));

  static void cashFireToken(String token) {
    _prefs.setString(_fireToken, token);
  }

  static String get getFireToken => _prefs.getString(_fireToken) ?? '';

  static Future<void> cashPhone(String? phone) async {
    if (phone == null) return;
    await _prefs.setString(_phoneNumber, phone);
  }

  static String get getPhone {
    return _prefs.getString(_phoneNumber) ?? '';
  }

  static Future<void> removePhone() async {
    await _prefs.remove(_phoneNumber);
  }

  static Future<void> cashStartPage(StartPage type) async {
    await _prefs.setInt(_screenType, type.index);
  }

  static StartPage get getStartPage => StartPage.values[_prefs.getInt(_screenType) ?? 0];

  /// Light, dark or follow the system ([ThemeMode.index]). Follows the system by default.
  static Future<void> cashThemeMode(ThemeMode mode) async => await _prefs.setInt(_themeMode, mode.index);

  static ThemeMode get getThemeMode => ThemeMode.values[_prefs.getInt(_themeMode) ?? ThemeMode.system.index];

  static Future<void> clear() async => await _prefs.clear();

  static Future<void> logout() async => await _prefs.clear();

  /// Ids of the notifications the user has already seen.
  static Set<String> get getReadNotifications => (_prefs.getStringList(_readNotifications) ?? []).toSet();

  static Future<void> cashReadNotifications(Set<String> ids) async {
    await _prefs.setStringList(_readNotifications, ids.toList());
  }

  static Future<void> cashLocal(String langCode) async {
    await _prefs.setString(_lang, langCode);
  }

  static String get getLocal => _prefs.getString(_lang) ?? 'en';

  static void cashNotificationState(bool n) {
    _prefs.setBool(_notifications, n);
  }

  static bool get getNotificationState => _prefs.getBool(_notifications) ?? true;
}
