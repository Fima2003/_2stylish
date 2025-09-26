part of 'sign_up_cubit.dart';

enum SignUpStatus { initial, submitting, success, failure }

class SignUpState extends Equatable {
  final String email;
  final String password;
  final String confirmPassword;
  final bool showPassword;
  final bool showConfirm;
  final bool dirty;
  final bool emailDirty;
  final bool passwordDirty;
  final bool confirmDirty;
  final SignUpStatus status;
  final String? error;
  final User? user;

  const SignUpState({
    this.email = '',
    this.password = '',
    this.confirmPassword = '',
    this.showPassword = false,
    this.showConfirm = false,
    this.dirty = false,
    this.emailDirty = false,
    this.passwordDirty = false,
    this.confirmDirty = false,
    this.status = SignUpStatus.initial,
    this.error,
    this.user,
  });

  static final RegExp _emailRegExp = RegExp(
    r'''^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$''',
    caseSensitive: false,
  );

  bool get emailValid => _emailRegExp.hasMatch(email);
  bool get passwordValid => RegExp(
    r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[#?!@$%^&*-]).{8,}$',
  ).hasMatch(password);
  bool get passwordsMatch =>
      password == confirmPassword && confirmPassword.isNotEmpty;
  bool get canSubmit =>
      emailValid &&
      passwordValid &&
      passwordsMatch &&
      status != SignUpStatus.submitting;
  String? get emailError => emailDirty && !emailValid
      ? 'Please enter a valid email address (e.g., user@example.com)'
      : null;
  String? get passwordError => passwordDirty && !passwordValid
      ? 'Password must be at least 8 characters in english, include an uppercase and a lowercase letter, a digit and a special character'
      : null;
  String? get confirmError => (!passwordsMatch && confirmPassword.isNotEmpty)
      ? 'Passwords do not match'
      : null;
  String? get validationMessage {
    if (!dirty) return null;
    return emailError ?? passwordError ?? confirmError;
  }

  SignUpState copyWith({
    String? email,
    String? password,
    String? confirmPassword,
    bool? showPassword,
    bool? showConfirm,
    bool? dirty,
    bool? emailDirty,
    bool? passwordDirty,
    bool? confirmDirty,
    SignUpStatus? status,
    String? error,
    User? user,
  }) => SignUpState(
    email: email ?? this.email,
    password: password ?? this.password,
    confirmPassword: confirmPassword ?? this.confirmPassword,
    showPassword: showPassword ?? this.showPassword,
    showConfirm: showConfirm ?? this.showConfirm,
    dirty: dirty ?? this.dirty,
    emailDirty: emailDirty ?? this.emailDirty,
    passwordDirty: passwordDirty ?? this.passwordDirty,
    confirmDirty: confirmDirty ?? this.confirmDirty,
    status: status ?? this.status,
    error: error,
    user: user ?? this.user,
  );

  @override
  List<Object?> get props => [
    email,
    password,
    confirmPassword,
    showPassword,
    showConfirm,
    dirty,
    emailDirty,
    passwordDirty,
    confirmDirty,
    status,
    error,
    user,
  ];
}
