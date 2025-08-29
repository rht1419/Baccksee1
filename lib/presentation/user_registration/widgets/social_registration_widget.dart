import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class SocialRegistrationWidget extends StatelessWidget {
  final VoidCallback onGoogleSignUp;
  final VoidCallback onPhoneOTP;
  final bool isLoading;

  const SocialRegistrationWidget({
    Key? key,
    required this.onGoogleSignUp,
    required this.onPhoneOTP,
    required this.isLoading,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Divider with "OR"
        Row(
          children: [
            Expanded(
              child: Divider(
                color: AppTheme.lightTheme.colorScheme.outline,
                thickness: 1.0,
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: Text(
                'OR',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w500,
                    ),
              ),
            ),
            Expanded(
              child: Divider(
                color: AppTheme.lightTheme.colorScheme.outline,
                thickness: 1.0,
              ),
            ),
          ],
        ),

        SizedBox(height: 3.h),

        // Google Sign Up Button
        SizedBox(
          width: double.infinity,
          height: 6.h,
          child: OutlinedButton.icon(
            onPressed: isLoading ? null : onGoogleSignUp,
            icon: Container(
              width: 5.w,
              height: 5.w,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(
                      'https://developers.google.com/identity/images/g-logo.png'),
                  fit: BoxFit.contain,
                ),
              ),
            ),
            label: Text(
              'Continue with Google',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppTheme.lightTheme.colorScheme.onSurface,
                    fontWeight: FontWeight.w500,
                  ),
            ),
            style: OutlinedButton.styleFrom(
              side: BorderSide(
                color: AppTheme.lightTheme.colorScheme.outline,
                width: 1.0,
              ),
              backgroundColor: AppTheme.lightTheme.colorScheme.surface,
            ),
          ),
        ),

        SizedBox(height: 2.h),

        // Phone OTP Button
        SizedBox(
          width: double.infinity,
          height: 6.h,
          child: OutlinedButton.icon(
            onPressed: isLoading ? null : onPhoneOTP,
            icon: CustomIconWidget(
              iconName: 'sms',
              color: AppTheme.lightTheme.colorScheme.primary,
              size: 5.w,
            ),
            label: Text(
              'Sign up with OTP',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppTheme.lightTheme.colorScheme.primary,
                    fontWeight: FontWeight.w500,
                  ),
            ),
            style: OutlinedButton.styleFrom(
              side: BorderSide(
                color: AppTheme.lightTheme.colorScheme.primary,
                width: 1.5,
              ),
              backgroundColor: AppTheme.lightTheme.colorScheme.surface,
            ),
          ),
        ),
      ],
    );
  }
}
