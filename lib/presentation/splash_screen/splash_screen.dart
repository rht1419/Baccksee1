import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoAnimationController;
  late AnimationController _loadingAnimationController;
  late Animation<double> _logoScaleAnimation;
  late Animation<double> _logoFadeAnimation;
  late Animation<double> _loadingAnimation;

  bool _showRetryOption = false;
  bool _isInitializing = true;
  String _initializationStatus = 'Initializing...';

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _initializeApp();
  }

  void _setupAnimations() {
    // Logo animation controller
    _logoAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    // Loading animation controller
    _loadingAnimationController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat();

    // Logo scale animation
    _logoScaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoAnimationController,
      curve: Curves.elasticOut,
    ));

    // Logo fade animation
    _logoFadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoAnimationController,
      curve: const Interval(0.0, 0.6, curve: Curves.easeIn),
    ));

    // Loading animation
    _loadingAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _loadingAnimationController,
      curve: Curves.easeInOut,
    ));

    // Start logo animation
    _logoAnimationController.forward();
  }

  Future<void> _initializeApp() async {
    try {
      // Set system UI overlay style
      SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
          systemNavigationBarColor: AppTheme.primaryLight,
          systemNavigationBarIconBrightness: Brightness.light,
        ),
      );

      // Simulate initialization tasks
      await _performInitializationTasks();

      if (mounted) {
        await _navigateToNextScreen();
      }
    } catch (e) {
      // Instead of showing error, just continue to the next screen
      if (mounted) {
        await _navigateToNextScreen();
      }
    }
  }

  Future<void> _performInitializationTasks() async {
    // Check authentication status
    setState(() => _initializationStatus = 'Checking authentication...');
    await Future.delayed(const Duration(milliseconds: 800));

    // Load user preferences
    setState(() => _initializationStatus = 'Loading preferences...');
    await Future.delayed(const Duration(milliseconds: 600));

    // Fetch return reminders
    setState(() => _initializationStatus = 'Fetching reminders...');
    await Future.delayed(const Duration(milliseconds: 700));

    // Prepare cached data
    setState(() => _initializationStatus = 'Preparing data...');
    await Future.delayed(const Duration(milliseconds: 500));

    setState(() => _initializationStatus = 'Ready!');
    await Future.delayed(const Duration(milliseconds: 300));
  }

  Future<void> _navigateToNextScreen() async {
    // Simulate authentication check
    final bool isAuthenticated = await _checkAuthenticationStatus();
    final bool isFirstTime = await _checkFirstTimeUser();

    // Add delay for smooth transition
    await Future.delayed(const Duration(milliseconds: 500));

    if (!mounted) return;

    String nextRoute;
    if (isFirstTime) {
      nextRoute = AppRoutes.onboardingFlow;
    } else if (isAuthenticated) {
      nextRoute = AppRoutes.dashboard;
    } else {
      nextRoute = AppRoutes.loginScreen;
    }

    // Smooth fade transition
    Navigator.pushReplacementNamed(context, nextRoute);
  }

  Future<bool> _checkAuthenticationStatus() async {
    // Simulate authentication check
    await Future.delayed(const Duration(milliseconds: 200));
    return false; // Mock: user not authenticated
  }

  Future<bool> _checkFirstTimeUser() async {
    // Simulate first time user check
    await Future.delayed(const Duration(milliseconds: 100));
    return true; // Mock: first time user
  }

  void _retryInitialization() {
    setState(() {
      _showRetryOption = false;
      _isInitializing = true;
      _initializationStatus = 'Retrying...';
    });
    _initializeApp();
  }

  @override
  void dispose() {
    _logoAnimationController.dispose();
    _loadingAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppTheme.primaryLight,
              AppTheme.primaryVariantLight,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 2),

              // Logo Section
              AnimatedBuilder(
                animation: _logoAnimationController,
                builder: (context, child) {
                  return Transform.scale(
                    scale: _logoScaleAnimation.value,
                    child: Opacity(
                      opacity: _logoFadeAnimation.value,
                      child: Column(
                        children: [
                          // App Logo
                          Text(
                            'baccksee',
                            style: Theme.of(context)
                                .textTheme
                                .displayMedium
                                ?.copyWith(
                                  color: AppTheme.onPrimaryLight,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: -1.0,
                                ),
                          ),

                          // Logo underline
                          Container(
                            width: 45.w,
                            height: 0.4.h,
                            margin: EdgeInsets.only(top: 1.h),
                            decoration: BoxDecoration(
                              color: AppTheme.onPrimaryLight
                                  .withOpacity(0.6),
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),

              SizedBox(height: 8.h),

              // Loading Section
              if (_isInitializing) ...[
                // Loading Indicator
                SizedBox(
                  width: 8.w,
                  height: 8.w,
                  child: AnimatedBuilder(
                    animation: _loadingAnimation,
                    builder: (context, child) {
                      return CircularProgressIndicator(
                        value: null,
                        strokeWidth: 2.5,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppTheme.onPrimaryLight.withValues(alpha: 0.8),
                        ),
                      );
                    },
                  ),
                ),

                SizedBox(height: 3.h),

                // Status Text
                Text(
                  _initializationStatus,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppTheme.onPrimaryLight.withOpacity(0.9),
                        fontWeight: FontWeight.w400,
                      ),
                ),
              ],

              // Retry Section
              if (_showRetryOption) ...[
                CustomIconWidget(
                  iconName: 'error_outline',
                  color: AppTheme.onPrimaryLight,
                  size: 12.w,
                ),
                SizedBox(height: 2.h),
                Text(
                  'Connection failed',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppTheme.onPrimaryLight,
                        fontWeight: FontWeight.w500,
                      ),
                ),
                SizedBox(height: 1.h),
                Text(
                  'Please check your internet connection',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppTheme.onPrimaryLight.withOpacity(0.8),
                      ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 3.h),
                ElevatedButton(
                  onPressed: _retryInitialization,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.onPrimaryLight,
                    foregroundColor: AppTheme.primaryLight,
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 1.5.h,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    'Retry',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: AppTheme.primaryLight,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ),
              ],

              const Spacer(flex: 3),

              // Version Info
              Padding(
                padding: EdgeInsets.only(bottom: 3.h),
                child: Text(
                  'Version 1.0.0',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                                  color: AppTheme.onPrimaryLight.withOpacity(0.6),
                        fontSize: 10.sp,
                      ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
