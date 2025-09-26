part of 'onboarding_cubit.dart';

enum OnBoardingStatus { initial, loading, success, failure }

class OnBoardingState extends Equatable {
  final OnBoardingStatus status;
  final int currentIndex;
  final String title;
  final String description;
  final String imagePath;
  final int? skipIndex;

  const OnBoardingState({
    this.status = OnBoardingStatus.initial,
    this.currentIndex = 0,
    this.title = '',
    this.description = '',
    this.imagePath = '',
    this.skipIndex,
  });

  OnBoardingState copyWith({
    OnBoardingStatus? status,
    int? currentIndex,
    String? title,
    String? description,
    String? imagePath,
    int? skipIndex,
    bool clearSkipIndex = false,
  }) => OnBoardingState(
    status: status ?? this.status,
    currentIndex: currentIndex ?? this.currentIndex,
    title: title ?? this.title,
    description: description ?? this.description,
    imagePath: imagePath ?? this.imagePath,
    skipIndex: clearSkipIndex ? null : (skipIndex ?? this.skipIndex),
  );

  @override
  List<Object?> get props => [
    status,
    currentIndex,
    title,
    description,
    imagePath,
    skipIndex,
  ];
}
