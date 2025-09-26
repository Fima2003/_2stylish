part of 'set_up_cubit.dart';

enum SetupStatus { initial, submitting, success, failure }

class SetupState extends Equatable {
  final String inputText;
  final SetupStatus status;
  final String? error;

  const SetupState({
    this.inputText = '',
    this.status = SetupStatus.initial,
    this.error,
  });

  bool get canSubmit => inputText.isNotEmpty && status != SetupStatus.submitting;

  SetupState copyWith({
    String? inputText,
    String? editedText,
    SetupStatus? status,
    String? error,
  }) {
    return SetupState(
      inputText: inputText ?? this.inputText,
      status: status ?? this.status,
      error: error,
    );
  }

  @override
  List<Object?> get props => [inputText, status, error];
}
