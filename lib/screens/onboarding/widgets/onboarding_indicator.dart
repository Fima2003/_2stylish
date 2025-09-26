import 'package:flutter/material.dart';
import '../../../constants/app_styles.dart';

class OnboardingIndicator extends StatelessWidget {
  final int count;
  final int currentIndex;
  final double dotSize;
  final double spacing;
  final Duration duration;

  const OnboardingIndicator({
    super.key,
    required this.count,
    required this.currentIndex,
    this.dotSize = 8,
    this.spacing = 12,
    this.duration = const Duration(milliseconds: 350),
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (i) {
        final bool active = i == currentIndex;
        return AnimatedContainer(
          duration: duration,
          curve: Curves.easeInOut,
          width: active ? dotSize * 2.4 : dotSize,
          height: dotSize,
          margin: EdgeInsets.only(right: i == count - 1 ? 0 : spacing),
          decoration: BoxDecoration(
            color: active
                ? AppColors.indicator
                : AppColors.indicator.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(dotSize),
          ),
        );
      }),
    );
  }
}
