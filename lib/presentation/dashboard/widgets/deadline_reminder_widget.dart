import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class DeadlineReminderWidget extends StatelessWidget {
  final List<Map<String, dynamic>> reminders;

  const DeadlineReminderWidget({
    Key? key,
    required this.reminders,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (reminders.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      height: 20.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 4.w),
        itemCount: reminders.length,
        itemBuilder: (context, index) {
          final reminder = reminders[index];
          final String platform = (reminder['platform'] as String?) ?? '';
          final String orderId = (reminder['orderId'] as String?) ?? '';
          final DateTime deadline =
              reminder['deadline'] as DateTime? ?? DateTime.now();
          final int daysLeft = deadline.difference(DateTime.now()).inDays;
          final bool isUrgent = daysLeft <= 2;

          return Container(
            width: 70.w,
            margin: EdgeInsets.only(right: 3.w),
            child: Card(
              elevation: 2,
              color: isUrgent
                  ? AppTheme.errorLight.withOpacity(0.05)
                  : AppTheme.lightTheme.colorScheme.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(
                  color: isUrgent ? AppTheme.errorLight : AppTheme.neutralLight,
                  width: 1,
                ),
              ),
              child: Padding(
                padding: EdgeInsets.all(4.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 8.w,
                          height: 8.w,
                          decoration: BoxDecoration(
                            color: _getPlatformColor(platform),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Center(
                            child: Text(
                              _getPlatformInitial(platform),
                              style: AppTheme.lightTheme.textTheme.labelSmall
                                  ?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 2.w),
                        Expanded(
                          child: Text(
                            platform,
                            style: AppTheme.lightTheme.textTheme.titleSmall
                                ?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        if (isUrgent)
                          CustomIconWidget(
                            iconName: 'warning',
                            color: AppTheme.errorLight,
                            size: 20,
                          ),
                      ],
                    ),
                    SizedBox(height: 1.h),
                    Text(
                      'Order #$orderId',
                      style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.textMediumEmphasisLight,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 2.h),
                    Row(
                      children: [
                        CustomIconWidget(
                          iconName: 'schedule',
                          color: isUrgent
                              ? AppTheme.errorLight
                              : AppTheme.warningLight,
                          size: 16,
                        ),
                        SizedBox(width: 1.w),
                        Text(
                          daysLeft > 0
                              ? '$daysLeft days left'
                              : 'Expires today',
                          style:
                              AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                            color: isUrgent
                                ? AppTheme.errorLight
                                : AppTheme.warningLight,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 1.h),
                    Text(
                      'Return deadline: ${_formatDate(deadline)}',
                      style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.textMediumEmphasisLight,
                      ),
                    ),
                    const Spacer(),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          // Schedule pickup for this reminder
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isUrgent
                              ? AppTheme.errorLight
                              : AppTheme.primaryLight,
                          padding: EdgeInsets.symmetric(vertical: 1.h),
                        ),
                        child: Text(
                          'Schedule Pickup',
                          style: AppTheme.lightTheme.textTheme.labelMedium
                              ?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Color _getPlatformColor(String platform) {
    switch (platform.toLowerCase()) {
      case 'amazon':
        return const Color(0xFFFF9900);
      case 'flipkart':
        return const Color(0xFF2874F0);
      case 'myntra':
        return const Color(0xFFFF3F6C);
      case 'ajio':
        return const Color(0xFF000000);
      default:
        return AppTheme.primaryLight;
    }
  }

  String _getPlatformInitial(String platform) {
    return platform.isNotEmpty ? platform[0].toUpperCase() : 'P';
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }
}
