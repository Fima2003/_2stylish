import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../constants/app_styles.dart';
import '../../cubit/sign_up/sign_up_cubit.dart';
import '../../widgets/circular_progress_indicator.dart';
import '../../widgets/input_field.dart';

class SignupScreen extends StatefulWidget {
  SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController _emailCtrl = TextEditingController();
  final TextEditingController _passwordCtrl = TextEditingController();
  final TextEditingController _confirmCtrl = TextEditingController();
  final FocusNode _emailFocusNode = FocusNode();
  final FocusNode _passwordFocusNode = FocusNode();
  final FocusNode _confirmFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _emailFocusNode.addListener(() {
      if (!_emailFocusNode.hasFocus) {
        context.read<SignUpCubit>().emailUnfocused();
      }
    });
    _passwordFocusNode.addListener(() {
      if (!_passwordFocusNode.hasFocus) {
        context.read<SignUpCubit>().passwordUnfocused();
      }
    });
    _confirmFocusNode.addListener(() {
      if (!_confirmFocusNode.hasFocus) {
        context.read<SignUpCubit>().confirmUnfocused();
      }
    });
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmCtrl.dispose();
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    _confirmFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<SignUpCubit, SignUpState>(
          listener: (context, state) {
            if (state.status == SignUpStatus.failure && state.error != null) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.error!)));
            } else if (state.status == SignUpStatus.success &&
                state.user != null) {
              context.go('/set_up_account');
            }
          },
          builder: (context, state) {
            return ListView(
              physics: NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 29),
              children: [
                const SizedBox(height: 63),
                Text('Create an\naccount', style: AppTextStyles.h1),
                const SizedBox(height: 33),
                InputField(
                  beforeIcon: 'assets/icons/user.svg',
                  placeholder: "Email",
                  controller: _emailCtrl,
                  isEmail: true,
                  focusNode: _emailFocusNode,
                  onChanged: (v) => context.read<SignUpCubit>().emailChanged(v),
                  errorText: context.select((SignUpCubit c) => c.state.emailError),
                ),
                const SizedBox(height: 31),
                InputField(
                  beforeIcon: 'assets/icons/lock.svg',
                  placeholder: "Password",
                  controller: _passwordCtrl,
                  focusNode: _passwordFocusNode,
                  isPassword: true,
                  showPassword: state.showPassword,
                  onChangeVisibility: () =>
                      context.read<SignUpCubit>().togglePassword(),
                  onChanged: (v) => context.read<SignUpCubit>().passwordChanged(v),
                  errorText: context.select((SignUpCubit c) => c.state.passwordError),
                ),
                const SizedBox(height: 31),
                InputField(
                  beforeIcon: 'assets/icons/lock.svg',
                  placeholder: "Confirm Password",
                  controller: _confirmCtrl,
                  focusNode: _confirmFocusNode,
                  isPassword: true,
                  showPassword: state.showConfirm,
                  onChangeVisibility: () =>
                      context.read<SignUpCubit>().toggleConfirm(),
                  onChanged: (v) => context.read<SignUpCubit>().confirmChanged(v),
                  errorText: context.select((SignUpCubit c) => c.state.confirmError),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: state.canSubmit
                      ? () => context.read<SignUpCubit>().submit()
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.accent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    fixedSize: Size(279, 55),
                  ),
                  child: state.status == SignUpStatus.submitting
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator2(),
                        )
                      : Text('Create Account', style: AppTextStyles.button),
                ),
                SizedBox(height: 31),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'I Already Have an Account',
                      style: AppTextStyles.p.copyWith(
                        letterSpacing: 0,
                        color: AppColors.foundationGray,
                      ),
                    ),
                    TextButton(
                      onPressed: () => context.go('/signin'),
                      child: Text('Login', style: AppTextStyles.href),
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
