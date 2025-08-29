import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/app_export.dart';
import '../../theme/app_theme.dart';
import './widgets/onboarding_bottom_widget.dart';
import './widgets/onboarding_page_widget.dart';

class OnboardingFlow extends StatefulWidget {
  const OnboardingFlow({super.key});

  @override
  State<OnboardingFlow> createState() => _OnboardingFlowState();
}

class _OnboardingFlowState extends State<OnboardingFlow> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> _onboardingData = [
    {
      "image":
          "https://images.pexels.com/photos/4393021/pexels-photo-4393021.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
      "title": "Never Lose Money on Returns Again",
      "description":
          "Avoid losing money on forgotten online shopping returns. We'll remind you before deadlines and handle the entire return process for you."
    },
    {
      "image":
          "https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?auto=format&fit=crop&w=1000&q=80",
      "title": "Verified Agents at Your Doorstep",
      "description":
          "Our trusted agents in turquoise uniforms will pick up your returns from your doorstep. All agents are verified and background-checked for your safety."
    },
    {
      "image":
          "https://images.pixabay.com/photo/2020/06/26/17/16/mobile-phone-5343945_1280.jpg",
      "title": "Real-Time Tracking & Updates",
      "description":
          "Track your return pickup in real-time with live location updates. Get instant notifications when your agent is on the way and when returns are completed."
    },
    {
      "image":
          "https://images.pexels.com/photos/5632402/pexels-photo-5632402.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
      "title": "Smart Reminders & Easy Scheduling",
      "description":
          "Get automated reminders before return deadlines. Schedule pickups with just a few taps and manage multiple returns from Amazon, Flipkart, and more."
    }
  ];

  void _nextPage() {
    if (_currentPage < _onboardingData.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      HapticFeedback.lightImpact();
    }
  }

  void _skipOnboarding() {
    _navigateToRegistration();
  }

  void _getStarted() {
    _navigateToRegistration();
  }

  void _navigateToRegistration() {
    Navigator.pushReplacementNamed(context, AppRoutes.userRegistration);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.colorScheme.surface,
      body: Column(
        children: [
          // Main content area
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
                HapticFeedback.selectionClick();
              },
              itemCount: _onboardingData.length,
              itemBuilder: (context, index) {
                final data = _onboardingData[index];
                return OnboardingPageWidget(
                  imagePath: data["image"]!,
                  title: data["title"]!,
                  description: data["description"]!,
                );
              },
            ),
          ),

          // Bottom navigation area
          OnboardingBottomWidget(
            currentPage: _currentPage,
            totalPages: _onboardingData.length,
            onNext: _nextPage,
            onSkip: _skipOnboarding,
            onGetStarted: _getStarted,
          ),
        ],
      ),
    );
  }
}
