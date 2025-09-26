import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../services/auth_service.dart';

part 'auth_session_state.dart';

class AuthSessionCubit extends Cubit<AuthSessionState> {
  final AuthService _auth = AuthService();
  StreamSubscription<User?>? _sub;
  StreamSubscription<Map<String, dynamic>?>? _profileSub;
  AuthSessionCubit() : super(const AuthSessionState.loading()) {
    _listen();
  }

  void _listen() {
    _sub = _auth.userStream().listen((user) async {
      if (user == null) {
        await _profileSub?.cancel();
        emit(const AuthSessionState.unauthenticated());
        return;
      }
      await _profileSub?.cancel();
      _profileSub = _auth.profileStream(user.uid).listen((profile) {
        final text = profile == null ? null : profile['text'] as String?;
        if (text == null || text.trim().isEmpty) {
          emit(AuthSessionState.needsProfile(user));
        } else {
          emit(AuthSessionState.authenticated(user, text));
        }
      });
    });
  }

  Future<void> signOut() => _auth.signOut();

  @override
  Future<void> close() async {
    await _sub?.cancel();
    await _profileSub?.cancel();
    return super.close();
  }
}
