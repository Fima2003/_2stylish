import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../services/auth_errors.dart';
import '../../services/auth_service.dart';

part 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  AuthService? _auth;
  SignUpCubit({AuthService? auth})
      : _auth = auth,
        super(const SignUpState());

  void emailChanged(String v) =>
      emit(state.copyWith(email: v.trim(), error: null));
  void passwordChanged(String v) =>
      emit(state.copyWith(password: v, error: null));
  void confirmChanged(String v) =>
      emit(state.copyWith(confirmPassword: v, dirty: true, confirmDirty: true, error: null));
  void togglePassword() =>
      emit(state.copyWith(showPassword: !state.showPassword));
  void toggleConfirm() => emit(state.copyWith(showConfirm: !state.showConfirm));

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

  void confirmUnfocused() {
    if (!state.confirmDirty) {
      emit(state.copyWith(confirmDirty: true, dirty: true));
    }
  }

  Future<void> submit() async {
    if (!state.canSubmit) {
      emit(state.copyWith(dirty: true, emailDirty: true, passwordDirty: true, confirmDirty: true));
      return;
    }
    emit(state.copyWith(status: SignUpStatus.submitting, error: null));
    try {
      final auth = _auth ??= AuthService();
      final user = await auth.signUp(state.email, state.password);
      emit(state.copyWith(status: SignUpStatus.success, user: user));
    } on AuthServiceException catch (e) {
      emit(state.copyWith(status: SignUpStatus.failure, error: e.message));
    } catch (_) {
      emit(
        state.copyWith(
          status: SignUpStatus.failure,
          error: authErrorMessage(AuthErrorCode.unknown),
        ),
      );
    }
  }
}
