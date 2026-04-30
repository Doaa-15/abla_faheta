import 'package:abla_faheta/core/constants/app_colors.dart';
import 'package:abla_faheta/core/feature/onboarding/widgets/onboarding_buttons.dart';
import 'package:abla_faheta/core/feature/onboarding/widgets/onboarding_indicator.dart';
import 'package:flutter/material.dart';

import '../../../models/onboarding_model.dart';


class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          if (_currentPage != OnboardingModel.data.length - 1)
            TextButton(
              onPressed: () => _pageController.jumpToPage(OnboardingModel.data.length - 1),
              child: const Text("تخطي", style: TextStyle(color: AppColors.subtitleColor, fontSize: 16)),
            ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 3,
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemCount: OnboardingModel.data.length,
                itemBuilder: (context, index) => _buildPageContent(index),
              ),
            ),
            _buildBottomSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildPageContent(int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        children: [
          const Spacer(),
          Image.asset(OnboardingModel.data[index].image, height: 280),
          const Spacer(),
          Text(
            OnboardingModel.data[index].title,
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.primaryColor),
          ),
          const SizedBox(height: 16),
          Text(
            OnboardingModel.data[index].subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16, color: AppColors.subtitleColor, height: 1.5),
          ),
          const Spacer(),
        ],
      ),
    );
  }

  Widget _buildBottomSection() {
    return Padding(
      padding: const EdgeInsets.all(30),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(OnboardingModel.data.length, (index) => OnboardingIndicator(isActive: _currentPage == index)),
          ),
          const SizedBox(height: 40),
          OnboardingButton(
            text: _currentPage == OnboardingModel.data.length - 1 ? "ابدأ الآن" : "التالي",
            onPressed: () {
              if (_currentPage < OnboardingModel.data.length - 1) {
                _pageController.nextPage(duration: const Duration(milliseconds: 400), curve: Curves.easeInOut);
              }
            },
          ),
        ],
      ),
    );
  }
}