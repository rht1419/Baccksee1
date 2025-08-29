import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../theme/app_theme.dart';
import './widgets/biometric_auth_widget.dart';
import './widgets/brand_logo_widget.dart';
import './widgets/login_form_widget.dart';
import './widgets/signup_link_widget.dart';
import './widgets/social_login_widget.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isLoading = false;
  bool _isBiometricLoading = false;
  bool _isGoogleLoading = false;

  // Mock credentials for testing
  final List<Map<String, String>> _mockCredentials = [
    {
      'identifier': 'user@baccksee.com',
      'password': 'user123',
      'type': 'Regular User'
    },
    {
      'identifier': 'admin@baccksee.com',
      'password': 'admin123',
      'type': 'Admin User'
    },
    {
      'identifier': '+919876543210',
      'password': 'mobile123',
      'type': 'Mobile User'
    },
  ];

  @override
  void initState() {
    super.initState();
    _checkBiometricAvailability();
  }

  Future<void> _checkBiometricAvailability() async {
    // Check if biometric authentication is available
    // This would typically use local_auth package
    if (!kIsWeb) {
      // Simulate biometric availability check
      await Future.delayed(const Duration(milliseconds: 500));
    }
  }

  Future<void> _handleLogin(String identifier, String password) async {
    setState(() {
      _isLoading = true;
    });

    try {
      // Simulate network delay
      await Future.delayed(const Duration(seconds: 2));

      // Check mock credentials
      bool isValidCredential = _mockCredentials.any((cred) =>
          cred['identifier'] == identifier && cred['password'] == password);

      if (isValidCredential) {
        // Success - provide haptic feedback
        if (!kIsWeb) {
          HapticFeedback.lightImpact();
        }

        // Show success message
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Login successful! Welcome to baccksee'),
              backgroundColor: AppTheme.lightTheme.colorScheme.tertiary,
              behavior: SnackBarBehavior.floating,
            ),
          );

          // Navigate to dashboard
          Navigator.pushReplacementNamed(context, AppRoutes.dashboard);
        }
      } else {
        // Invalid credentials
        if (mounted) {
          _showErrorDialog(
              'Invalid Credentials',
              'The email/phone or password you entered is incorrect. Please try again or use the mock credentials:\n\n'
                  '• user@baccksee.com / user123\n'
                  '• admin@baccksee.com / admin123\n'
                  '• +919876543210 / mobile123');
        }
      }
    } catch (e) {
      // Network or other error
      if (mounted) {
        _showErrorDialog('Login Failed',
            'Unable to connect to server. Please check your internet connection and try again.');
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _handleBiometricAuth() async {
    setState(() {
      _isBiometricLoading = true;
    });

    try {
      // Simulate biometric authentication
      await Future.delayed(const Duration(seconds: 1));

      // Simulate successful biometric auth
      if (!kIsWeb) {
        HapticFeedback.lightImpact();
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Biometric authentication successful!'),
            backgroundColor: AppTheme.lightTheme.colorScheme.tertiary,
            behavior: SnackBarBehavior.floating,
          ),
        );

        Navigator.pushReplacementNamed(context, '/dashboard');
      }
    } catch (e) {
      if (mounted) {
        _showErrorDialog('Biometric Authentication Failed',
            'Unable to authenticate using biometrics. Please try again or use email/password.');
      }
    } finally {
      if (mounted) {
        setState(() {
          _isBiometricLoading = false;
        });
      }
    }
  }

  Future<void> _handleGoogleLogin() async {
    setState(() {
      _isGoogleLoading = true;
    });

    try {
      // Simulate Google OAuth
      await Future.delayed(const Duration(seconds: 2));

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Google login successful!'),
            backgroundColor: AppTheme.lightTheme.colorScheme.tertiary,
            behavior: SnackBarBehavior.floating,
          ),
        );

        Navigator.pushReplacementNamed(context, '/dashboard');
      }
    } catch (e) {
      if (mounted) {
        _showErrorDialog('Google Login Failed',
            'Unable to sign in with Google. Please try again or use email/password.');
      }
    } finally {
      if (mounted) {
        setState(() {
          _isGoogleLoading = false;
        });
      }
    }
  }

  void _handleSignupTap() {
    Navigator.pushNamed(context, '/user-registration');
  }

  void _showErrorDialog(String title, String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            title,
            style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
              color: AppTheme.lightTheme.colorScheme.error,
            ),
          ),
          content: Text(
            message,
            style: AppTheme.lightTheme.textTheme.bodyMedium,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'OK',
                style: TextStyle(
                  color: AppTheme.lightTheme.colorScheme.primary,
                ),
              ),
            ),
          ],
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      body: SafeArea(
        child: GestureDetector(
          onTap: () {
            // Dismiss keyboard when tapping outside
            FocusScope.of(context).unfocus();
          },
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 6.w),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: MediaQuery.of(context).size.height -
                    MediaQuery.of(context).padding.top -
                    MediaQuery.of(context).padding.bottom,
              ),
              child: IntrinsicHeight(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 4.h),

                    // Brand Logo
                    const BrandLogoWidget(),

                    SizedBox(height: 2.h),

                    // Welcome Text
                    Text(
                      'Welcome Back!',
                      style:
                          AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
                        color: AppTheme.lightTheme.colorScheme.onSurface,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    SizedBox(height: 1.h),

                    Text(
                      'Sign in to continue managing your returns',
                      style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                        color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    SizedBox(height: 4.h),

                    // Login Form
                    LoginFormWidget(
                      onLogin: _handleLogin,
                      isLoading: _isLoading,
                    ),

                    // Biometric Authentication
                    BiometricAuthWidget(
                      onBiometricAuth: _handleBiometricAuth,
                      isLoading: _isBiometricLoading,
                    ),

                    // Social Login
                    SocialLoginWidget(
                      onGoogleLogin: _handleGoogleLogin,
                      isLoading: _isGoogleLoading,
                    ),

                    // Spacer to push signup link to bottom
                    const Spacer(),

                    // Signup Link
                    SignupLinkWidget(
                      onSignupTap: _handleSignupTap,
                      isLoading:
                          _isLoading || _isBiometricLoading || _isGoogleLoading,
                    ),

                    SizedBox(height: 2.h),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
