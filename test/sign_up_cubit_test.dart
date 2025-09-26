import 'package:flutter_test/flutter_test.dart';
import 'package:_2stylish/cubit/sign_up/sign_up_cubit.dart';

void main() {
  group('SignUpCubit validation', () {
    test('email and password errors are on blur', () {
      final cubit = SignUpCubit();
      cubit.emailChanged('bad');
      cubit.passwordChanged('short');

      expect(cubit.state.emailError, isNull);
      expect(cubit.state.passwordError, isNull);

      cubit.emailUnfocused();
      cubit.passwordUnfocused();

      expect(cubit.state.emailError, isNotNull);
      expect(cubit.state.passwordError, isNotNull);
    });

    test('confirm match error is immediate', () {
      final cubit = SignUpCubit();
      cubit.passwordChanged('Password1');
      cubit.confirmChanged('Password2');
      expect(cubit.state.confirmError, isNotNull);

      cubit.confirmChanged('Password1');
      expect(cubit.state.confirmError, isNull);
    });

    test('canSubmit true only when all valid', () {
      final cubit = SignUpCubit();
      cubit.emailChanged('user@example.com');
      cubit.passwordChanged('Password1!');
      cubit.confirmChanged('Password1!');
      expect(cubit.state.canSubmit, isTrue);
    });
  });
}
