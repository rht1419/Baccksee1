import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class ReturnCardWidget extends StatefulWidget {
  final Map<String, dynamic> returnData;
  final VoidCallback onTap;
  final VoidCallback onDownloadReceipt;
  final VoidCallback onRepeatBooking;
  final VoidCallback onContactSupport;
  final VoidCallback onShareReceipt;
  final VoidCallback onReportIssue;

  const ReturnCardWidget({
    Key? key,
    required this.returnData,
    required this.onTap,
    required this.onDownloadReceipt,
    required this.onRepeatBooking,
    required this.onContactSupport,
    required this.onShareReceipt,
    required this.onReportIssue,
  }) : super(key: key);

  @override
  State<ReturnCardWidget> createState() => _ReturnCardWidgetState();
}

class _ReturnCardWidgetState extends State<ReturnCardWidget> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final String platform = (widget.returnData['platform'] as String?) ?? '';
    final String orderId = (widget.returnData['orderId'] as String?) ?? '';
    final String agentName = (widget.returnData['agentName'] as String?) ?? '';
    final String agentPhoto =
        (widget.returnData['agentPhoto'] as String?) ?? '';
    final DateTime pickupDate = widget.returnData['pickupDate'] as DateTime;
    final String status = (widget.returnData['status'] as String?) ?? '';
    final String packageThumbnail =
        (widget.returnData['packageThumbnail'] as String?) ?? '';
    final String itemDescription =
        (widget.returnData['itemDescription'] as String?) ?? '';
    final double refundAmount =
        (widget.returnData['refundAmount'] as double?) ?? 0.0;
    final String refundStatus =
        (widget.returnData['refundStatus'] as String?) ?? '';
    final double agentRating =
        (widget.returnData['agentRating'] as double?) ?? 0.0;
    final String trackingId =
        (widget.returnData['trackingId'] as String?) ?? '';
    final String returnReason =
        (widget.returnData['returnReason'] as String?) ?? '';

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: InkWell(
          onTap: widget.onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: EdgeInsets.all(4.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Main card content
                Row(
                  children: [
                    // Package thumbnail
                    Container(
                      width: 16.w,
                      height: 16.w,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: CustomImageWidget(
                          imageUrl: packageThumbnail,
                          width: 16.w,
                          height: 16.w,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(width: 3.w),

                    // Order details
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 6.w,
                                height: 6.w,
                                decoration: BoxDecoration(
                                  color: _getPlatformColor(platform),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Center(
                                  child: Text(
                                    _getPlatformInitial(platform),
                                    style: AppTheme
                                        .lightTheme.textTheme.labelSmall
                                        ?.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 8.sp,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 2.w),
                              Text(
                                platform,
                                style: AppTheme.lightTheme.textTheme.titleSmall
                                    ?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 0.5.h),
                          Text(
                            'Order #$orderId',
                            style: AppTheme.lightTheme.textTheme.bodySmall
                                ?.copyWith(
                              color: AppTheme.textMediumEmphasisLight,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 0.5.h),
                          Text(
                            itemDescription,
                            style: AppTheme.lightTheme.textTheme.bodyMedium
                                ?.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),

                    // Status and amount
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 2.w, vertical: 0.5.h),
                          decoration: BoxDecoration(
                            color:
                                _getStatusColor(status).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            status,
                            style: AppTheme.lightTheme.textTheme.labelSmall
                                ?.copyWith(
                              color: _getStatusColor(status),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        SizedBox(height: 1.h),
                        Text(
                          '₹${refundAmount.toStringAsFixed(0)}',
                          style: AppTheme.lightTheme.textTheme.titleMedium
                              ?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: status == 'Completed'
                                ? AppTheme.successLight
                                : AppTheme.textMediumEmphasisLight,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                SizedBox(height: 2.h),

                // Pickup date and agent info
                Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'calendar_today',
                      color: AppTheme.textMediumEmphasisLight,
                      size: 16,
                    ),
                    SizedBox(width: 1.w),
                    Text(
                      _formatDate(pickupDate),
                      style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.textMediumEmphasisLight,
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Container(
                      width: 6.w,
                      height: 6.w,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppTheme.primaryLight,
                          width: 1,
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(11),
                        child: CustomImageWidget(
                          imageUrl: agentPhoto,
                          width: 6.w,
                          height: 6.w,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(width: 2.w),
                    Expanded(
                      child: Text(
                        agentName,
                        style:
                            AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _isExpanded = !_isExpanded;
                        });
                      },
                      child: Container(
                        padding: EdgeInsets.all(1.w),
                        child: CustomIconWidget(
                          iconName: _isExpanded
                              ? 'keyboard_arrow_up'
                              : 'keyboard_arrow_down',
                          color: AppTheme.textMediumEmphasisLight,
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),

                // Action buttons
                SizedBox(height: 2.h),
                Row(
                  children: [
                    _buildSwipeActionButton(
                      icon: 'visibility',
                      label: 'Details',
                      onTap: widget.onTap,
                    ),
                    SizedBox(width: 2.w),
                    _buildSwipeActionButton(
                      icon: 'download',
                      label: 'Receipt',
                      onTap: widget.onDownloadReceipt,
                    ),
                    SizedBox(width: 2.w),
                    _buildSwipeActionButton(
                      icon: 'repeat',
                      label: 'Repeat',
                      onTap: widget.onRepeatBooking,
                    ),
                  ],
                ),

                // Expandable section
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  height: _isExpanded ? null : 0,
                  child: _isExpanded
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 2.h),
                            Container(
                              width: double.infinity,
                              height: 1,
                              color: AppTheme.dividerLight,
                            ),
                            SizedBox(height: 2.h),

                            // Tracking timeline
                            _buildExpandedInfo('Tracking ID', trackingId),
                            SizedBox(height: 1.h),
                            _buildExpandedInfo('Return Reason', returnReason),
                            SizedBox(height: 1.h),
                            _buildExpandedInfo('Refund Status', refundStatus),
                            SizedBox(height: 1.h),

                            // Agent rating
                            Row(
                              children: [
                                Text(
                                  'Agent Rating: ',
                                  style: AppTheme.lightTheme.textTheme.bodySmall
                                      ?.copyWith(
                                    color: AppTheme.textMediumEmphasisLight,
                                  ),
                                ),
                                Row(
                                  children: List.generate(5, (index) {
                                    return CustomIconWidget(
                                      iconName: index < agentRating.floor()
                                          ? 'star'
                                          : 'star_border',
                                      color: AppTheme.warningLight,
                                      size: 16,
                                    );
                                  }),
                                ),
                                SizedBox(width: 2.w),
                                Text(
                                  agentRating.toStringAsFixed(1),
                                  style: AppTheme.lightTheme.textTheme.bodySmall
                                      ?.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 2.h),

                            // Additional actions
                            Row(
                              children: [
                                Expanded(
                                  child: OutlinedButton.icon(
                                    onPressed: widget.onShareReceipt,
                                    icon: CustomIconWidget(
                                      iconName: 'share',
                                      color: AppTheme.primaryLight,
                                      size: 16,
                                    ),
                                    label: Text('Share Receipt'),
                                    style: OutlinedButton.styleFrom(
                                      padding:
                                          EdgeInsets.symmetric(vertical: 1.h),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 2.w),
                                Expanded(
                                  child: OutlinedButton.icon(
                                    onPressed: widget.onContactSupport,
                                    icon: CustomIconWidget(
                                      iconName: 'support_agent',
                                      color: AppTheme.primaryLight,
                                      size: 16,
                                    ),
                                    label: Text('Support'),
                                    style: OutlinedButton.styleFrom(
                                      padding:
                                          EdgeInsets.symmetric(vertical: 1.h),
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            if (status != 'Completed') ...[
                              SizedBox(height: 1.h),
                              SizedBox(
                                width: double.infinity,
                                child: TextButton.icon(
                                  onPressed: widget.onReportIssue,
                                  icon: CustomIconWidget(
                                    iconName: 'report_problem',
                                    color: AppTheme.errorLight,
                                    size: 16,
                                  ),
                                  label: Text('Report Issue'),
                                  style: TextButton.styleFrom(
                                    foregroundColor: AppTheme.errorLight,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        )
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSwipeActionButton({
    required String icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: OutlinedButton.icon(
        onPressed: onTap,
        icon: CustomIconWidget(
          iconName: icon,
          color: AppTheme.primaryLight,
          size: 16,
        ),
        label: Text(
          label,
          style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        style: OutlinedButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: 1.h),
          side: BorderSide(color: AppTheme.primaryLight.withOpacity(0.3)),
        ),
      ),
    );
  }

  Widget _buildExpandedInfo(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 25.w,
          child: Text(
            '$label: ',
            style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
              color: AppTheme.textMediumEmphasisLight,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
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

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'completed':
        return AppTheme.successLight;
      case 'pending':
        return AppTheme.warningLight;
      case 'cancelled':
        return AppTheme.errorLight;
      default:
        return AppTheme.textMediumEmphasisLight;
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
