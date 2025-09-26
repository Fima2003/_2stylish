part of 'sign_in_cubit.dart';

enum SignInStatus { initial, submitting, success, failure }

class SignInState extends Equatable {
  final String email;
  final String password;
  final bool showPassword;
  final bool dirty;
  final bool emailDirty;
  final bool passwordDirty;
  final SignInStatus status;
  final bool hasText;
  final String? error;
  final User? user;

  const SignInState({
    this.email = '',
    this.password = '',
    this.showPassword = false,
    this.dirty = false,
    this.emailDirty = false,
    this.passwordDirty = false,
    this.status = SignInStatus.initial,
    this.hasText = false,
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
  bool get canSubmit =>
      emailValid && passwordValid && status != SignInStatus.submitting;
  String? get emailError => emailDirty && !emailValid
      ? 'Please enter a valid email address (e.g., user@example.com)'
      : null;
  String? get passwordError => passwordDirty && !passwordValid
      ? 'Password must be at least 8 characters in english, include an uppercase and a lowercase letter, a digit and a special character'
      : null;
  String? get validationMessage {
    if (!dirty) return null;
    return emailError ?? passwordError;
  }

  SignInState copyWith({
    String? email,
    String? password,
    bool? showPassword,
    bool? dirty,
    bool? emailDirty,
    bool? passwordDirty,
    SignInStatus? status,
    bool? hasText,
    String? error,
    User? user,
  }) => SignInState(
    email: email ?? this.email,
    password: password ?? this.password,
    showPassword: showPassword ?? this.showPassword,
    dirty: dirty ?? this.dirty,
    emailDirty: emailDirty ?? this.emailDirty,
    passwordDirty: passwordDirty ?? this.passwordDirty,
    status: status ?? this.status,
    hasText: hasText ?? this.hasText,
    error: error,
    user: user ?? this.user,
  );

  @override
  List<Object?> get props => [
    email,
    password,
    showPassword,
    dirty,
    emailDirty,
    passwordDirty,
    status,
    hasText,
    error,
    user,
  ];
}
