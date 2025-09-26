import 'package:shared_preferences/shared_preferences.dart';

class AuthLocalStorage {
  AuthLocalStorage._();
  static final AuthLocalStorage instance = AuthLocalStorage._();

  static const String _uidKey = 'auth_uid';
  static const String _textKey = 'text';
  SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  String? get cachedUid => _prefs?.getString(_uidKey);
  String? get cachedText => _prefs?.getString(_textKey);

  Future<void> cacheUid(String uid) async {
    await _prefs?.setString(_uidKey, uid);
  }

  Future<void> clearUid() async {
    await _prefs?.remove(_uidKey);
  }

  Future<void> cacheText(String text) async {
    await _prefs?.setString(_textKey, text);
  }

  Future<void> clearText() async {
    await _prefs?.remove(_textKey);
  }
}
