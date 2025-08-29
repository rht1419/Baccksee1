import 'package:flutter/material.dart';

import '../presentation/dashboard/dashboard.dart';
import '../presentation/login_screen/login_screen.dart';
import '../presentation/onboarding_flow/onboarding_flow.dart';
import '../presentation/otp_verification/otp_verification.dart';
import '../presentation/return_history/return_history.dart';
import '../presentation/splash_screen/splash_screen.dart';
import '../presentation/user_registration/user_registration.dart';

class AppRoutes {
  static const String initialRoute = '/initialRoute';

  static const String splashScreen = '/splash_screen';

  static const String onboardingFlow = '/onboarding_flow';

  static const String loginScreen = '/login_screen';

  static const String otpVerification = '/otp_verification';

  static const String userRegistration = '/user_registration';

  static const String dashboard = '/dashboard';

  static const String returnHistory = '/return_history';

  static Map<String, WidgetBuilder> get routes => {
        initialRoute: (context) => const SplashScreen(),
        splashScreen: (context) => const SplashScreen(),
        onboardingFlow: (context) => const OnboardingFlow(),
        loginScreen: (context) => const LoginScreen(),
        otpVerification: (context) => const OtpVerification(),
        userRegistration: (context) => const UserRegistration(),
        dashboard: (context) => const Dashboard(),
        returnHistory: (context) => const ReturnHistory(),
      };
}
