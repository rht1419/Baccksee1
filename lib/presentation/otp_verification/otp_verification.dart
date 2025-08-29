import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/otp_input_field.dart';
import './widgets/phone_number_display.dart';
import './widgets/resend_timer.dart';
import './widgets/verification_header.dart';

class OtpVerification extends StatefulWidget {
  const OtpVerification({Key? key}) : super(key: key);

  @override
  State<OtpVerification> createState() => _OtpVerificationState();
}

class _OtpVerificationState extends State<OtpVerification> {
  final List<String> _otpDigits = List.filled(6, '');
  bool _isLoading = false;
  bool _hasError = false;
  String _errorMessage = '';
  int _failedAttempts = 0;
  bool _isLocked = false;
  Timer? _lockoutTimer;

  // Mock phone number - in real app this would come from previous screen
  final String _phoneNumber = '+91 98765 43210';

  @override
  void initState() {
    super.initState();
    _setupSmsAutoDetection();
  }

  @override
  void dispose() {
    _lockoutTimer?.cancel();
    super.dispose();
  }

  void _setupSmsAutoDetection() {
    // In a real implementation, this would use SMS Retriever API for Android
    // and SMS auto-fill for iOS. For now, we'll simulate the functionality
    // by listening for clipboard changes or implementing platform-specific code
  }

  void _onOtpChanged(int index, String value) {
    setState(() {
      _otpDigits[index] = value;
      _hasError = false;
      _errorMessage = '';
    });
  }

  String get _completeOtp => _otpDigits.join();

  bool get _isOtpComplete => _completeOtp.length == 6;

  Future<void> _verifyOtp() async {
    if (!_isOtpComplete || _isLoading || _isLocked) return;

    setState(() {
      _isLoading = true;
      _hasError = false;
      _errorMessage = '';
    });

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // Mock verification logic - in real app this would call actual API
      if (_completeOtp == '123456') {
        // Success - navigate to dashboard
        if (mounted) {
          Navigator.pushReplacementNamed(context, AppRoutes.dashboard);
        }
      } else {
        // Failed verification
        _handleVerificationFailure();
      }
    } catch (e) {
      _handleNetworkError();
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _handleVerificationFailure() {
    setState(() {
      _failedAttempts++;
      _hasError = true;

      if (_failedAttempts >= 3) {
        _isLocked = true;
        _errorMessage =
            'Too many failed attempts. Please try again in 5 minutes.';
        _startLockoutTimer();
      } else {
        _errorMessage =
            'Invalid OTP. Please try again. (${3 - _failedAttempts} attempts remaining)';
      }

      // Clear OTP fields
      _otpDigits.fillRange(0, 6, '');
    });

    // Trigger haptic feedback
    HapticFeedback.heavyImpact();
  }

  void _handleNetworkError() {
    setState(() {
      _hasError = true;
      _errorMessage =
          'Network error. Please check your connection and try again.';
    });
  }

  void _startLockoutTimer() {
    _lockoutTimer = Timer(const Duration(minutes: 5), () {
      if (mounted) {
        setState(() {
          _isLocked = false;
          _failedAttempts = 0;
          _hasError = false;
          _errorMessage = '';
        });
      }
    });
  }

  Future<void> _resendOtp() async {
    if (_isLocked) return;

    // Simulate resend API call
    await Future.delayed(const Duration(seconds: 1));

    // Reset state
    setState(() {
      _otpDigits.fillRange(0, 6, '');
      _hasError = false;
      _errorMessage = '';
      _failedAttempts = 0;
    });

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'OTP sent successfully to $_phoneNumber',
          style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
            color: AppTheme.lightTheme.colorScheme.onPrimary,
          ),
        ),
        backgroundColor: AppTheme.lightTheme.primaryColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: EdgeInsets.all(4.w),
      ),
    );
  }

  void _editPhoneNumber() {
    Navigator.pushReplacementNamed(context, '/user-registration');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: CustomIconWidget(
            iconName: 'arrow_back_ios',
            color: AppTheme.lightTheme.colorScheme.onSurface,
            size: 24,
          ),
        ),
        title: Text(
          'Verification',
          style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 6.w),
          child: Column(
            children: [
              SizedBox(height: 4.h),

              // Header with icon and title
              const VerificationHeader(),

              SizedBox(height: 4.h),

              // Phone number display
              PhoneNumberDisplay(
                phoneNumber: _phoneNumber,
                onEdit: _editPhoneNumber,
              ),

              SizedBox(height: 4.h),

              // OTP input fields
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(6, (index) {
                  return OtpInputField(
                    index: index,
                    value: _otpDigits[index],
                    hasError: _hasError,
                    onChanged: (value) => _onOtpChanged(index, value),
                  );
                }),
              ),

              if (_hasError) ...[
                SizedBox(height: 2.h),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
                  decoration: BoxDecoration(
                    color: AppTheme.lightTheme.colorScheme.error
                        .withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: AppTheme.lightTheme.colorScheme.error
                          .withOpacity(0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      CustomIconWidget(
                        iconName: 'error_outline',
                        color: AppTheme.lightTheme.colorScheme.error,
                        size: 20,
                      ),
                      SizedBox(width: 2.w),
                      Expanded(
                        child: Text(
                          _errorMessage,
                          style:
                              AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                            color: AppTheme.lightTheme.colorScheme.error,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],

              SizedBox(height: 4.h),

              // Verify button
              SizedBox(
                width: double.infinity,
                height: 6.h,
                child: ElevatedButton(
                  onPressed: (_isOtpComplete && !_isLoading && !_isLocked)
                      ? _verifyOtp
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: (_isOtpComplete && !_isLocked)
                        ? AppTheme.lightTheme.primaryColor
                        : AppTheme.lightTheme.colorScheme.outline,
                    foregroundColor: AppTheme.lightTheme.colorScheme.onPrimary,
                    elevation: (_isOtpComplete && !_isLocked) ? 2 : 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: _isLoading
                      ? SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              AppTheme.lightTheme.colorScheme.onPrimary,
                            ),
                          ),
                        )
                      : Text(
                          _isLocked ? 'Account Locked' : 'Verify OTP',
                          style: AppTheme.lightTheme.textTheme.titleMedium
                              ?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: (_isOtpComplete && !_isLocked)
                                ? AppTheme.lightTheme.colorScheme.onPrimary
                                : AppTheme
                                    .lightTheme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                ),
              ),

              SizedBox(height: 3.h),

              // Resend timer
              if (!_isLocked)
                ResendTimer(
                  onResend: _resendOtp,
                  initialSeconds: 60,
                ),

              SizedBox(height: 4.h),

              // Help text
              Container(
                padding: EdgeInsets.all(4.w),
                decoration: BoxDecoration(
                  color:
                      AppTheme.lightTheme.primaryColor.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color:
                      AppTheme.lightTheme.primaryColor.withOpacity(0.2),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        CustomIconWidget(
                          iconName: 'info_outline',
                          color: AppTheme.lightTheme.primaryColor,
                          size: 20,
                        ),
                        SizedBox(width: 2.w),
                        Expanded(
                          child: Text(
                            'Having trouble?',
                            style: AppTheme.lightTheme.textTheme.titleSmall
                                ?.copyWith(
                              color: AppTheme.lightTheme.primaryColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 1.h),
                    Text(
                      '• Check your SMS inbox for the verification code\n• Ensure you have good network connectivity\n• The code expires in 10 minutes\n• Use demo code: 123456 for testing',
                      style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 4.h),
            ],
          ),
        ),
      ),
    );
  }
}
