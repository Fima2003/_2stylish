import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../services/auth_service.dart';

part 'set_up_state.dart';

class SetupCubit extends Cubit<SetupState> {
  final AuthService _auth = AuthService();
  SetupCubit() : super(const SetupState());

  void inputTextChanged(String v) =>
      emit(state.copyWith(inputText: v, error: null));

  Future<void> submit() async {
    if (!state.canSubmit) {
      emit(state.copyWith(error: 'Input text cannot be empty.'));
      return;
    }
    emit(state.copyWith(status: SetupStatus.submitting, error: null));
    try {
      await _auth.saveText(state.inputText);
      emit(state.copyWith(status: SetupStatus.success));
    } catch (e) {
      emit(state.copyWith(status: SetupStatus.failure, error: e.toString()));
    }
  }
}
