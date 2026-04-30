import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

class OnboardingIndicator extends StatelessWidget {
  final bool isActive;
  const OnboardingIndicator({super.key, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 6),
      height: 10,
      width: isActive ? 10 : 10, // دائرية بالكامل
      decoration: BoxDecoration(
        color: isActive ? AppColors.indicatorActive : AppColors.indicatorInactive,
        shape: BoxShape.circle, // شكل دائري
        boxShadow: isActive ? [
          BoxShadow(
            color: AppColors.primaryColor.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          )
        ] : [],
      ),
    );
  }
}