import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../services/onboarding_service.dart';

part 'onboarding_state.dart';

class OnBoardingCubit extends Cubit<OnBoardingState> {
  final OnBoardingService dataSource = OnBoardingService();

  static const _images = [
    'assets/onboarding/1.svg',
    'assets/onboarding/2.svg',
    'assets/onboarding/3.svg',
  ];
  static const _titles = ['Choose Products', 'Make Payment', 'Get Your Order'];
  static const _descriptions = [
    'Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.',
    'Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.',
    'Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.',
  ];

  OnBoardingCubit()
    : super(
        const OnBoardingState().copyWith(
          currentIndex: 0,
          title: _titles[0],
          description: _descriptions[0],
          imagePath: _images[0],
        ),
      );

  int get total => _images.length;

  String imageAt(int index) => _images[index];
  String titleAt(int index) => _titles[index];
  String descriptionAt(int index) => _descriptions[index];

  void updateIndex(int index) {
    if (index < 0 || index >= total) return;
    emit(
      state.copyWith(
        currentIndex: index,
        title: _titles[index],
        description: _descriptions[index],
        imagePath: _images[index],
      ),
    );
  }

  Future<void> skip() async {
    if (state.status == OnBoardingStatus.loading) return;
    emit(state.copyWith(skipIndex: state.currentIndex));
    await complete();
  }

  Future<void> complete() async {
    if (state.status == OnBoardingStatus.loading ||
        state.status == OnBoardingStatus.success)
      return;
    emit(state.copyWith(status: OnBoardingStatus.loading));
    try {
      await dataSource.setOnBoardingCompleted(true);
      emit(state.copyWith(status: OnBoardingStatus.success));
    } catch (_) {
      emit(state.copyWith(status: OnBoardingStatus.failure));
    }
  }
}
