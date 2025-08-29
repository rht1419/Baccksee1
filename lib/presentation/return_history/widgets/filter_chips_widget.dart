import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class FilterChipsWidget extends StatelessWidget {
  final String selectedStatus;
  final String selectedPlatform;
  final DateTimeRange? selectedDateRange;
  final ValueChanged<String> onStatusChanged;
  final ValueChanged<String> onPlatformChanged;
  final ValueChanged<DateTimeRange?> onDateRangeChanged;

  const FilterChipsWidget({
    Key? key,
    required this.selectedStatus,
    required this.selectedPlatform,
    required this.selectedDateRange,
    required this.onStatusChanged,
    required this.onPlatformChanged,
    required this.onDateRangeChanged,
  }) : super(key: key);

  static const List<String> statusOptions = [
    'All',
    'Completed',
    'Pending',
    'Cancelled',
  ];

  static const List<String> platformOptions = [
    'All',
    'Amazon',
    'Flipkart',
    'Myntra',
    'Ajio',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Status filters
          Text(
            'Status',
            style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 1.h),
          SizedBox(
            height: 5.h,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: statusOptions.length,
              itemBuilder: (context, index) {
                final status = statusOptions[index];
                final isSelected = selectedStatus == status;

                return Container(
                  margin: EdgeInsets.only(right: 2.w),
                  child: FilterChip(
                    label: Text(status),
                    selected: isSelected,
                    onSelected: (bool selected) {
                      onStatusChanged(status);
                    },
                    backgroundColor: AppTheme.lightTheme.colorScheme.surface,
                    selectedColor: AppTheme.primaryLight.withOpacity(0.2),
                    checkmarkColor: AppTheme.primaryLight,
                    labelStyle:
                        AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                      color: isSelected
                          ? AppTheme.primaryLight
                          : AppTheme.textMediumEmphasisLight,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.w400,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide(
                        color: isSelected
                            ? AppTheme.primaryLight
                            : AppTheme.neutralLight,
                        width: 1,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          SizedBox(height: 2.h),

          // Platform filters
          Text(
            'Platform',
            style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 1.h),
          SizedBox(
            height: 5.h,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: platformOptions.length,
              itemBuilder: (context, index) {
                final platform = platformOptions[index];
                final isSelected = selectedPlatform == platform;

                return Container(
                  margin: EdgeInsets.only(right: 2.w),
                  child: FilterChip(
                    label: Text(platform),
                    selected: isSelected,
                    onSelected: (bool selected) {
                      onPlatformChanged(platform);
                    },
                    backgroundColor: AppTheme.lightTheme.colorScheme.surface,
                    selectedColor: AppTheme.primaryLight.withOpacity(0.2),
                    checkmarkColor: AppTheme.primaryLight,
                    labelStyle:
                        AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                      color: isSelected
                          ? AppTheme.primaryLight
                          : AppTheme.textMediumEmphasisLight,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.w400,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide(
                        color: isSelected
                            ? AppTheme.primaryLight
                            : AppTheme.neutralLight,
                        width: 1,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          SizedBox(height: 2.h),

          // Date range picker
          Row(
            children: [
              Text(
                'Date Range',
                style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(width: 2.w),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () async {
                    final DateTimeRange? picked = await showDateRangePicker(
                      context: context,
                      firstDate:
                          DateTime.now().subtract(const Duration(days: 365)),
                      lastDate: DateTime.now(),
                      currentDate: DateTime.now(),
                      initialDateRange: selectedDateRange,
                      builder: (context, child) {
                        return Theme(
                          data: Theme.of(context).copyWith(
                            colorScheme: Theme.of(context).colorScheme.copyWith(
                                  primary: AppTheme.primaryLight,
                                ),
                          ),
                          child: child!,
                        );
                      },
                    );

                    if (picked != null) {
                      onDateRangeChanged(picked);
                    }
                  },
                  icon: CustomIconWidget(
                    iconName: 'date_range',
                    color: selectedDateRange != null
                        ? AppTheme.primaryLight
                        : AppTheme.textMediumEmphasisLight,
                    size: 16,
                  ),
                  label: Text(
                    selectedDateRange != null
                        ? '${_formatDate(selectedDateRange!.start)} - ${_formatDate(selectedDateRange!.end)}'
                        : 'Select Date Range',
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: selectedDateRange != null
                        ? AppTheme.primaryLight
                        : AppTheme.textMediumEmphasisLight,
                    side: BorderSide(
                      color: selectedDateRange != null
                          ? AppTheme.primaryLight
                          : AppTheme.neutralLight,
                      width: 1,
                    ),
                    padding:
                        EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
                  ),
                ),
              ),
              if (selectedDateRange != null) ...[
                SizedBox(width: 2.w),
                IconButton(
                  onPressed: () => onDateRangeChanged(null),
                  icon: CustomIconWidget(
                    iconName: 'clear',
                    color: AppTheme.errorLight,
                    size: 20,
                  ),
                  style: IconButton.styleFrom(
                    backgroundColor: AppTheme.errorLight.withOpacity(0.1),
                    padding: EdgeInsets.all(1.w),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year.toString().substring(2)}';
  }
}
