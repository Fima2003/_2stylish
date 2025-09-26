import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';

import '../auth_errors.dart';

class FirebaseAuthService {
  FirebaseAuthService._();
  static final FirebaseAuthService instance = FirebaseAuthService._();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Stream<User?> userStream() => _auth.userChanges();
  User? get currentUser => _auth.currentUser;

  Future<User?> signUp(String email, String password) async {
    try {
      final cred = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      await _db.collection('users').doc(cred.user?.uid).set({
        'email': email,
        'createdAt': FieldValue.serverTimestamp(),
      });
      return cred.user;
    } on FirebaseAuthException catch (e) {
      throw _mapCode(e.code, e.message);
    }
  }

  Future<Tuple2<User?, String?>> signIn(String email, String password) async {
    try {
      final cred = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      final docRef = _db.collection('users').doc(cred.user?.uid);
      final userDoc = await docRef.get();
      if (!userDoc.exists) {
        await docRef.set({
          'email': email,
          'createdAt': FieldValue.serverTimestamp(),
        });
      }
      final text = (await docRef.get()).data()?['text'];
      return Tuple2(cred.user, text);
    } on FirebaseAuthException catch (e) {
      throw _mapCode(e.code, e.message);
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }

  Future<Map<String, dynamic>?> fetchProfile(String uid) async {
    final doc = await _db.collection('users').doc(uid).get();
    if (!doc.exists) return null;
    return doc.data();
  }

  Stream<Map<String, dynamic>?> profileStream(String uid) {
    return _db
        .collection('users')
        .doc(uid)
        .snapshots()
        .map((doc) => doc.data());
  }

  Future<void> saveText(String text) async {
    final user = _auth.currentUser;
    if (user == null) return;
    await _db.collection('users').doc(user.uid).set({
      'text': text,
    }, SetOptions(merge: true));
  }

  AuthServiceException _mapCode(String code, String? message) {
    AuthErrorCode mapped;
    switch (code) {
      case 'email-already-in-use':
        mapped = AuthErrorCode.emailInUse;
        break;
      case 'invalid-email':
        mapped = AuthErrorCode.invalidEmail;
        break;
      case 'weak-password':
        mapped = AuthErrorCode.weakPassword;
        break;
      case 'wrong-password':
        mapped = AuthErrorCode.wrongPassword;
        break;
      case 'user-not-found':
        mapped = AuthErrorCode.userNotFound;
        break;
      case 'user-disabled':
        mapped = AuthErrorCode.userDisabled;
        break;
      case 'too-many-requests':
        mapped = AuthErrorCode.tooManyRequests;
        break;
      case 'network-request-failed':
        mapped = AuthErrorCode.network;
        break;
      case 'invalid-credential':
        mapped = AuthErrorCode.invalidCredential;
        message = 'Email or Password is incorrect.';
        break;
      default:
        mapped = AuthErrorCode.unknown;
        break;
    }
    return AuthServiceException(mapped, message ?? authErrorMessage(mapped));
  }
}
