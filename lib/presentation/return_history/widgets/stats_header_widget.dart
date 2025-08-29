import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class StatsHeaderWidget extends StatelessWidget {
  final int monthlyReturnCount;
  final double totalSavings;
  final String averageProcessingTime;

  const StatsHeaderWidget({
    Key? key,
    required this.monthlyReturnCount,
    required this.totalSavings,
    required this.averageProcessingTime,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.primaryLight.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppTheme.primaryLight.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          // Monthly returns
          Expanded(
            child: _buildStatItem(
              icon: 'assignment_returned',
              value: monthlyReturnCount.toString(),
              label: 'This Month',
              color: AppTheme.primaryLight,
            ),
          ),

          Container(
            width: 1,
            height: 8.h,
            color: AppTheme.dividerLight,
            margin: EdgeInsets.symmetric(horizontal: 4.w),
          ),

          // Total savings
          Expanded(
            child: _buildStatItem(
              icon: 'savings',
              value: '₹${totalSavings.toStringAsFixed(0)}',
              label: 'Total Saved',
              color: AppTheme.successLight,
            ),
          ),

          Container(
            width: 1,
            height: 8.h,
            color: AppTheme.dividerLight,
            margin: EdgeInsets.symmetric(horizontal: 4.w),
          ),

          // Average processing time
          Expanded(
            child: _buildStatItem(
              icon: 'schedule',
              value: averageProcessingTime,
              label: 'Avg. Time',
              color: AppTheme.warningLight,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem({
    required String icon,
    required String value,
    required String label,
    required Color color,
  }) {
    return Column(
      children: [
        Container(
          width: 12.w,
          height: 12.w,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: CustomIconWidget(
              iconName: icon,
              color: color,
              size: 6.w,
            ),
          ),
        ),
        SizedBox(height: 1.h),
        Text(
          value,
          style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
            color: AppTheme.textHighEmphasisLight,
          ),
          textAlign: TextAlign.center,
        ),
        Text(
          label,
          style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
            color: AppTheme.textMediumEmphasisLight,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
