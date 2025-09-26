import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../constants/app_styles.dart';
import '../../cubit/sign_in/sign_in_cubit.dart';
import '../../widgets/circular_progress_indicator.dart';
import '../../widgets/input_field.dart';

class SigninScreen extends StatefulWidget {
  SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  final TextEditingController _emailCtrl = TextEditingController();
  final TextEditingController _passwordCtrl = TextEditingController();
  final FocusNode _emailFocusNode = FocusNode();
  final FocusNode _passwordFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _emailFocusNode.addListener(() {
      if (!_emailFocusNode.hasFocus) {
        context.read<SignInCubit>().emailUnfocused();
      }
    });
    _passwordFocusNode.addListener(() {
      if (!_passwordFocusNode.hasFocus) {
        context.read<SignInCubit>().passwordUnfocused();
      }
    });
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<SignInCubit, SignInState>(
          listener: (context, state) {
            if (state.status == SignInStatus.failure && state.error != null) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.error!)));
            } else if (state.status == SignInStatus.success &&
                state.user != null) {
              if (state.hasText) {
                context.go('/test_completed');
              } else {
                context.go('/set_up_account');
              }
            }
          },
          builder: (context, state) {
            return ListView(
              physics: NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 32),
              children: [
                SizedBox(height: 63),
                Text('Welcome\nBack!', style: AppTextStyles.h1),
                SizedBox(height: 36),
                InputField(
                  beforeIcon: 'assets/icons/user.svg',
                  placeholder: "Email",
                  controller: _emailCtrl,
                  focusNode: _emailFocusNode,
                  isEmail: true,
                  onChanged: (v) => context.read<SignInCubit>().emailChanged(v),
                  errorText: context.select((SignInCubit c) => c.state.emailError),
                ),
                SizedBox(height: 31),
                InputField(
                  beforeIcon: 'assets/icons/lock.svg',
                  placeholder: "Password",
                  controller: _passwordCtrl,
                  focusNode: _passwordFocusNode,
                  isPassword: true,
                  showPassword: state.showPassword,
                  onChangeVisibility: () =>
                      context.read<SignInCubit>().togglePassword(),
                  onChanged: (v) => context.read<SignInCubit>().passwordChanged(v),
                  errorText: context.select((SignInCubit c) => c.state.passwordError),
                ),
                const SizedBox(height: 31),
                ElevatedButton(
                  onPressed: state.canSubmit
                      ? () => context.read<SignInCubit>().submit()
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.accent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    fixedSize: Size(279, 55),
                  ),
                  child: state.status == SignInStatus.submitting
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator2(),
                        )
                      : Text('Login', style: AppTextStyles.button),
                ),
                SizedBox(height: 31),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Create An Account',
                      style: AppTextStyles.p.copyWith(
                        letterSpacing: 0,
                        color: AppColors.foundationGray,
                      ),
                    ),
                    TextButton(
                      onPressed: () => context.go('/signup'),
                      child: Text('Sign Up', style: AppTextStyles.href),
                      style: TextButton.styleFrom(
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        overlayColor: AppColors.accent.withValues(alpha: 0.2),
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
