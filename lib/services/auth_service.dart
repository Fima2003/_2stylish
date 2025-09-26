import 'package:firebase_auth/firebase_auth.dart';
import 'package:dartz/dartz.dart';

import 'local_storage/firebase_auth_service.dart';
import 'local_storage/user_local_storage.dart';

class AuthService {
  AuthService._();
  static final AuthService _instance = AuthService._();
  factory AuthService() => _instance;

  final FirebaseAuthService _remote = FirebaseAuthService.instance;
  final AuthLocalStorage _local = AuthLocalStorage.instance;

  Future<void> init() async {
    await _local.init();
  }

  Stream<User?> userStream() => _remote.userStream();
  User? get currentUser => _remote.currentUser;
  String? get cachedUid => _local.cachedUid;
  String? get cachedText => _local.cachedText;

  Future<User?> signUp(String email, String password) async {
    final user = await _remote.signUp(email, password);
    if (user != null) {
      await _local.cacheUid(user.uid);
    }
    return user;
  }

  Future<Tuple2<User?, String?>> signIn(String email, String password) async {
    final tuple = await _remote.signIn(email, password);
    final user = tuple.value1;
    if (user != null) await _local.cacheUid(user.uid);
    return tuple;
  }

  Future<void> signOut() async {
    await _remote.signOut();
    await _local.clearUid();
    await _local.clearText();
  }

  Future<Map<String, dynamic>?> fetchProfile(String uid) =>
      _remote.fetchProfile(uid);

  Stream<Map<String, dynamic>?> profileStream(String uid) =>
      _remote.profileStream(uid);

  Future<void> saveText(String text) async {
    await _remote.saveText(text);
    await _local.cacheText(text);
  }
}
