part of 'auth_session_cubit.dart';

enum AuthSessionStatus { loading, unauthenticated, needsProfile, authenticated }

class AuthSessionState extends Equatable {
  final AuthSessionStatus status;
  final User? user;
  final String? text;
  const AuthSessionState._(this.status, this.user, this.text);
  const AuthSessionState.loading()
    : this._(AuthSessionStatus.loading, null, null);
  const AuthSessionState.unauthenticated()
    : this._(AuthSessionStatus.unauthenticated, null, null);
  const AuthSessionState.needsProfile(User u)
    : this._(AuthSessionStatus.needsProfile, u, null);
  const AuthSessionState.authenticated(User u, String text)
    : this._(AuthSessionStatus.authenticated, u, text);

  bool get isLoading => status == AuthSessionStatus.loading;
  @override
  List<Object?> get props => [status, user, text];
}
