import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static const _onboardingKey = 'onboarding_done';
  static const _currentUserKey = 'current_user';
  static const _loginKey = 'logged_in';

  static Future<SharedPreferences> _prefs() async {
    return await SharedPreferences.getInstance();
  }

  // ---------- ONBOARDING ----------
  static Future<bool> isOnboardingDone() async {
    final p = await _prefs();
    return p.getBool(_onboardingKey) ?? false;
  }

  static Future<void> setOnboardingDone() async {
    final p = await _prefs();
    await p.setBool(_onboardingKey, true);
  }

  // ---------- SIGNUP ----------
  static Future<bool> signup(String email, String password) async {
    final p = await _prefs();
    if (p.getString('password_$email') != null) {
      return false; // user exists
    }
    await p.setString('password_$email', password);
    return true;
  }

  // ---------- LOGIN ----------
  static Future<bool> login(String email, String password) async {
    final p = await _prefs();
    final savedPassword = p.getString('password_$email');

    if (savedPassword != null && savedPassword == password) {
      await p.setBool(_loginKey, true);
      await p.setString(_currentUserKey, email);
      return true;
    }
    return false;
  }

  static Future<void> logout() async {
    final p = await _prefs();
    await p.remove(_currentUserKey);
    await p.setBool(_loginKey, false);
  }

  static Future<String?> getCurrentUser() async {
    final p = await _prefs();
    return p.getString(_currentUserKey);
  }

  static Future<bool> isLoggedIn() async {
    final p = await _prefs();
    return p.getBool(_loginKey) ?? false;
  }

  // ---------- FORGOT PASSWORD ----------
  static Future<bool> isEmailRegistered(String email) async {
    final p = await _prefs();
    return p.getString('password_$email') != null;
  }

  static Future<void> resetPassword(
      String email, String newPassword) async {
    final p = await _prefs();
    await p.setString('password_$email', newPassword);
  }

  // ---------- ADDRESS (PER USER) ----------
  static Future<void> saveAddressesForUser(
      String email, List<String> addresses) async {
    final p = await _prefs();
    await p.setString(
        'addresses_$email', jsonEncode(addresses));
  }

  static Future<List<String>> getAddressesForUser(
      String email) async {
    final p = await _prefs();
    final data = p.getString('addresses_$email');
    if (data == null) return [];
    return List<String>.from(jsonDecode(data));
  }
}