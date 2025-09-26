import 'package:flutter_test/flutter_test.dart';
import 'package:_2stylish/cubit/sign_in/sign_in_cubit.dart';

void main() {
  group('SignInCubit validation', () {
    test('email error only after blur', () {
      final cubit = SignInCubit();
      cubit.emailChanged('invalid');
      expect(
        cubit.state.emailError,
        isNull,
        reason: 'No error while typing (before blur)',
      );

      cubit.emailUnfocused();
      expect(cubit.state.emailError, isNotNull);
    });

    test('password error is immediate', () {
      final cubit = SignInCubit();
      cubit.passwordChanged('short');
      expect(cubit.state.passwordError, isNotNull);
    });

    test('email validation fails', () {
      final cubit = SignInCubit();
      cubit.emailChanged('bad@example');
      cubit.emailUnfocused();
      expect(cubit.state.emailError, isNotNull);
    });

    test('password too short. validation fails', () {
      final cubit = SignInCubit();
      cubit.passwordChanged('short');
      expect(cubit.state.passwordError, isNotNull);
    });

    test('password missing uppercase. validation fails', () {
      final cubit = SignInCubit();
      cubit.passwordChanged('password1');
      expect(cubit.state.passwordError, isNotNull);
    });

    test('password missing number. validation fails', () {
      final cubit = SignInCubit();
      cubit.passwordChanged('Password');
      expect(cubit.state.passwordError, isNotNull);
    });

    test('password missing special char. validation fails', () {
      final cubit = SignInCubit();
      cubit.passwordChanged('Password1');
      expect(cubit.state.passwordError, isNotNull);
    });

    test('password missing uppercase. validation fails', () {
      final cubit = SignInCubit();
      cubit.passwordChanged('password1!');
      expect(cubit.state.passwordError, isNotNull);
    });

    test('canSubmit true only when both valid', () {
      final cubit = SignInCubit();
      cubit.emailChanged('user@example.com');
      expect(cubit.state.canSubmit, isFalse);
      cubit.passwordChanged('Password1!');
      expect(cubit.state.canSubmit, isTrue);
    });
  });
}
