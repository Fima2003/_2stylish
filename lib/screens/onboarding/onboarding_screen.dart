import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../cubit/onboarding/onboarding_cubit.dart';
import '../../constants/app_styles.dart';
import '../../widgets/circular_progress_indicator.dart';
import 'widgets/onboarding_indicator.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final PageController _pageController = PageController();
  int? _queuedTarget;
  bool _isAnimatingPage = false;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnBoardingCubit>();
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.white,
        systemNavigationBarColor: Colors.white,
      ),
      child: BlocListener<OnBoardingCubit, OnBoardingState>(
        listenWhen: (prev, curr) => prev.status != curr.status,
        listener: (context, state) {
          if (state.status == OnBoardingStatus.success) {
            context.go('/signin');
          }
        },
        child: Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(
            child: BlocBuilder<OnBoardingCubit, OnBoardingState>(
              buildWhen: (p, c) =>
                  p.currentIndex != c.currentIndex || p.status != c.status,
              builder: (context, state) {
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 17.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          RichText(
                            text: TextSpan(
                              text: '${state.currentIndex + 1}',
                              style: AppTextStyles.h3.copyWith(
                                color: AppColors.black,
                              ),
                              children: [
                                TextSpan(
                                  text: '/${cubit.total}',
                                  style: AppTextStyles.h3.copyWith(
                                    color: const Color(0xFFA0A0A1),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          TextButton(
                            onPressed: () =>
                                context.read<OnBoardingCubit>().skip(),
                            style: TextButton.styleFrom(
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              overlayColor: AppColors.black.withValues(
                                alpha: 0.2,
                              ),
                            ),
                            child: Text(
                              'Skip',
                              style: AppTextStyles.hrefBig.copyWith(
                                color: AppColors.black,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 110),
                    Expanded(
                      child: PageView.builder(
                        itemCount: cubit.total,
                        controller: _pageController,
                        physics: const BouncingScrollPhysics(),
                        onPageChanged: (index) async {
                          context.read<OnBoardingCubit>().updateIndex(index);
                        },
                        itemBuilder: (context, index) {
                          return Center(
                            child: SvgPicture.asset(
                              context.read<OnBoardingCubit>().imageAt(index),
                              width: MediaQuery.of(context).size.width * 0.7,
                              fit: BoxFit.contain,
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 15),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 17.0),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 280),
                        switchInCurve: Curves.easeIn,
                        switchOutCurve: Curves.easeOut,
                        transitionBuilder: (child, animation) {
                          return FadeTransition(
                            opacity: animation,
                            child: child,
                          );
                        },
                        child: Column(
                          key: ValueKey(state.currentIndex),
                          spacing: 10,
                          children: [
                            Text(
                              context.read<OnBoardingCubit>().titleAt(
                                state.currentIndex,
                              ),
                              textAlign: TextAlign.center,
                              style: AppTextStyles.h2.copyWith(
                                color: AppColors.black,
                              ),
                            ),
                            Text(
                              context.read<OnBoardingCubit>().descriptionAt(
                                state.currentIndex,
                              ),
                              textAlign: TextAlign.center,
                              style: AppTextStyles.pSemiBold.copyWith(
                                color: AppColors.gray,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Spacer(),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(15, 0, 15, 22),
                      child: Row(
                        children: [
                          if (state.currentIndex > 0)
                            TextButton(
                              onPressed: () =>
                                  _queueNavigation(state.currentIndex - 1),
                              child: Text(
                                'Prev',
                                style: AppTextStyles.hrefBig.copyWith(
                                  color: const Color(0xFFC4C4C4),
                                ),
                              ),
                              style: TextButton.styleFrom(
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                overlayColor: Color(
                                  0xFFC4C4C4,
                                ).withValues(alpha: 0.2),
                              ),
                            )
                          else
                            const SizedBox(width: 60),
                          Expanded(
                            child: Center(
                              child: OnboardingIndicator(
                                count: cubit.total,
                                currentIndex: state.currentIndex,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: state.status == OnBoardingStatus.loading
                                ? null
                                : () {
                                    final bool isLast =
                                        state.currentIndex == cubit.total - 1;
                                    if (isLast) {
                                      context
                                          .read<OnBoardingCubit>()
                                          .complete();
                                    } else {
                                      _queueNavigation(state.currentIndex + 1);
                                    }
                                  },
                            style: TextButton.styleFrom(
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              overlayColor: AppColors.accent.withValues(
                                alpha: 0.2,
                              ),
                            ),
                            child: state.status == OnBoardingStatus.loading
                                ? const SizedBox(
                                    width: 18,
                                    height: 18,
                                    child: CircularProgressIndicator2(),
                                  )
                                : Text(
                                    state.currentIndex == cubit.total - 1
                                        ? 'Get Started'
                                        : 'Next',
                                    style: AppTextStyles.hrefBig,
                                  ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  void _queueNavigation(int target) {
    final cubit = context.read<OnBoardingCubit>();
    final total = cubit.total;
    if (target < 0 || target >= total) return;

    final current = cubit.state.currentIndex;
    if (_queuedTarget == null || !_isAnimatingPage) {
      _queuedTarget = target;
    } else {
      final direction = target > current ? 1 : -1;
      final desired = (_queuedTarget ?? current) + direction;
      final clamped = desired.clamp(0, total - 1);
      _queuedTarget = clamped;
    }

    if (!_isAnimatingPage) {
      _processQueuedNavigation();
    }
  }

  Future<void> _processQueuedNavigation() async {
    final cubit = context.read<OnBoardingCubit>();
    while (true) {
      final int? target = _queuedTarget;
      final current = cubit.state.currentIndex;
      if (target == null || target == current) break;
      _isAnimatingPage = true;
      int step = target > current ? current + 1 : current - 1;
      await _pageController.animateToPage(
        step,
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeInOut,
      );
      cubit.updateIndex(step);
    }
    _isAnimatingPage = false;
  }
}
