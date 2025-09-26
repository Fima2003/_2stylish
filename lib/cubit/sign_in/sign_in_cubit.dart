import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../services/auth_errors.dart';
import '../../services/auth_service.dart';

part 'sign_in_state.dart';

class SignInCubit extends Cubit<SignInState> {
  AuthService? _auth;
  SignInCubit({AuthService? auth})
      : _auth = auth,
        super(const SignInState());

  void emailChanged(String v) {
    emit(state.copyWith(email: v.trim(), error: null));
  }

  void passwordChanged(String v) => emit(
    state.copyWith(password: v, dirty: true, passwordDirty: true, error: null),
  );
  void togglePassword() =>
      emit(state.copyWith(showPassword: !state.showPassword));
  void emailUnfocused() {
    if (!state.emailDirty) {
      emit(state.copyWith(emailDirty: true, dirty: true));
    }
  }

  void passwordUnfocused() {
    if (!state.passwordDirty) {
      emit(state.copyWith(passwordDirty: true, dirty: true));
    }
  }

  Future<void> submit() async {
    if (!state.canSubmit) {
      emit(state.copyWith(dirty: true, emailDirty: true, passwordDirty: true));
      return;
    }
    emit(state.copyWith(status: SignInStatus.submitting, error: null));
    try {
      final auth = _auth ??= AuthService();
      final userWithText = await auth.signIn(state.email, state.password);
      emit(
        state.copyWith(
          status: SignInStatus.success,
          user: userWithText.value1,
          hasText: userWithText.value2 != null,
        ),
      );
    } on AuthServiceException catch (e) {
      emit(state.copyWith(status: SignInStatus.failure, error: e.message));
    } catch (_) {
      emit(
        state.copyWith(
          status: SignInStatus.failure,
          error: authErrorMessage(AuthErrorCode.unknown),
        ),
      );
    }
  }
}
