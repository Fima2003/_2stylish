import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../constants/app_styles.dart';
import '../../cubit/set_up/set_up_cubit.dart';
import '../../widgets/circular_progress_indicator.dart';
import '../../widgets/input_field.dart';

class SetUpAccountScreen extends   StatefulWidget {
  const SetUpAccountScreen({super.key});

  @override
  State<SetUpAccountScreen> createState() => _SetUpAccountScreenState();
}

class _SetUpAccountScreenState extends State<SetUpAccountScreen> {
  final _textCtrl = TextEditingController();

  @override
  void initState() {
    _textCtrl.addListener(() {
      BlocProvider.of<SetupCubit>(context).inputTextChanged(_textCtrl.text);
    });
    super.initState();
  }

  @override
  void dispose() {
    _textCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SetupCubit, SetupState>(
      listener: (context, state) {
        if (state.status == SetupStatus.failure && state.error != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.error!)));
        } else if (state.status == SetupStatus.success) {
          if (mounted) context.go('/test_completed');
        }
      },
      builder: (context, state) => Scaffold(
        body: SafeArea(
          child: ListView(
            physics: NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 32),
            children: [
              SizedBox(height: 63),
              Text('Set up\naccount', style: AppTextStyles.h1),
              const SizedBox(height: 36),
              InputField(
                beforeIcon: 'assets/icons/user.svg',
                placeholder: 'Enter any text',
                controller: _textCtrl,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: state.status == SetupStatus.submitting
                    ? null
                    : () async => BlocProvider.of<SetupCubit>(context).submit(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.accent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                  fixedSize: Size(279, 55),
                ),
                child: state.status == SetupStatus.submitting
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator2(),
                      )
                    : Text('Finish', style: AppTextStyles.button),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
