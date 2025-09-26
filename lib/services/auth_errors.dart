enum AuthErrorCode {
  emailInUse,
  invalidEmail,
  weakPassword,
  wrongPassword,
  userNotFound,
  userDisabled,
  tooManyRequests,
  network,
  invalidCredential,
  unknown,
}

String authErrorMessage(AuthErrorCode code) {
  switch (code) {
    case AuthErrorCode.emailInUse:
      return 'This email is already registered.';
    case AuthErrorCode.invalidEmail:
      return 'Invalid email address.';
    case AuthErrorCode.weakPassword:
      return 'Password too weak (min 6 characters).';
    case AuthErrorCode.wrongPassword:
      return 'Incorrect password.';
    case AuthErrorCode.userNotFound:
      return 'No user found for that email.';
    case AuthErrorCode.userDisabled:
      return 'This account has been disabled.';
    case AuthErrorCode.tooManyRequests:
      return 'Too many attempts. Try later.';
    case AuthErrorCode.network:
      return 'Network error. Check connection.';
    case AuthErrorCode.invalidCredential:
      return 'Email or Password is incorrect.';
    case AuthErrorCode.unknown:
      return 'Unexpected authentication error.';
  }
}

class AuthServiceException implements Exception {
  final AuthErrorCode code;
  final String message;
  AuthServiceException(this.code, this.message);
  @override
  String toString() => 'AuthServiceException($code, $message)';
}
