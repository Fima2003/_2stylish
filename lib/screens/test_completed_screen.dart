import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../cubit/auth/auth_session_cubit.dart';
import '../constants/app_styles.dart';

class TestCompleted extends StatelessWidget {
  const TestCompleted({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthSessionCubit, AuthSessionState>(
      builder: (context, state) {
        return Scaffold(
          body: Stack(
            children: [
              Positioned.fill(
                child: Image.asset('assets/home/Home.jpg', fit: BoxFit.cover),
              ),
              Positioned(
                bottom: 0,
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  height: 375,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      stops: [0.0, 0.24],
                      colors: [
                        Color.fromRGBO(0, 0, 0, 0.0),
                        Color.fromRGBO(0, 0, 0, 0.63),
                      ],
                    ),
                  ),
                ),
              ),
              SafeArea(
                child: Stack(
                  children: [
                    Positioned(
                      top: 80,
                      left: 21,
                      right: 14,
                      child: SizedBox(
                        width: double.infinity,
                        child: Column(
                          spacing: 10,
                          children: [
                            Text(
                              'Test completed',
                              style: AppTextStyles.h2.copyWith(
                                height: 24 / AppTextStyles.h2.fontSize!,
                              ),
                            ),
                            Column(
                              children: [
                                Text(
                                  'You are signed in as:',
                                  style: AppTextStyles.pSemiBold,
                                  textAlign: TextAlign.center,
                                ),
                                Text(
                                  state.user?.email ?? '',
                                  style: AppTextStyles.pSemiBold,
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                Text(
                                  'Your text is:',
                                  style: AppTextStyles.pSemiBold,
                                  textAlign: TextAlign.center,
                                ),
                                Text(
                                  state.text ?? '',
                                  style: AppTextStyles.pSemiBold,
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 45,
                      left: 51,
                      right: 45,
                      child: ElevatedButton(
                        onPressed: () {
                          context.read<AuthSessionCubit>().signOut();
                          context.go('/signin');
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.accent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                          fixedSize: Size(279, 55),
                        ),
                        child: Center(
                          child: Text(
                            'Log Out',
                            style: AppTextStyles.button.copyWith(fontSize: 23),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
