import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/activity_feed_widget.dart';
import './widgets/deadline_reminder_widget.dart';
import './widgets/empty_state_widget.dart';
import './widgets/greeting_header_widget.dart';
import './widgets/pickup_card_widget.dart';
import './widgets/quick_actions_bottom_sheet.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({Key? key}) : super(key: key);

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> with TickerProviderStateMixin {
  int _currentTabIndex = 0;
  bool _isRefreshing = false;
  late TabController _tabController;

  // Mock data for dashboard
  final List<Map<String, dynamic>> upcomingPickups = [
    {
      "id": 1,
      "platform": "Amazon",
      "orderId": "AMZ123456789",
      "agentName": "Rajesh Kumar",
      "agentPhoto":
          "https://images.pexels.com/photos/2379004/pexels-photo-2379004.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
      "pickupTime": "2:00 PM - 4:00 PM",
      "status": "Scheduled",
      "packageDetails": "Electronics - Mobile Phone Case, Weight: 0.2kg",
      "isUrgent": false,
    },
    {
      "id": 2,
      "platform": "Flipkart",
      "orderId": "FLP987654321",
      "agentName": "Priya Sharma",
      "agentPhoto":
          "https://images.pexels.com/photos/1239291/pexels-photo-1239291.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
      "pickupTime": "10:00 AM - 12:00 PM",
      "status": "In Progress",
      "packageDetails": "Clothing - Cotton T-shirt, Weight: 0.3kg",
      "isUrgent": true,
    },
  ];

  final List<Map<String, dynamic>> deadlineReminders = [
    {
      "id": 1,
      "platform": "Myntra",
      "orderId": "MYN456789123",
      "deadline": DateTime.now().add(const Duration(days: 1)),
    },
    {
      "id": 2,
      "platform": "Ajio",
      "orderId": "AJI789123456",
      "deadline": DateTime.now().add(const Duration(days: 3)),
    },
  ];

  final List<Map<String, dynamic>> recentActivities = [
    {
      "id": 1,
      "type": "completed",
      "title": "Return Completed",
      "description": "Amazon order #AMZ111222333 successfully returned",
      "timestamp": DateTime.now().subtract(const Duration(hours: 2)),
      "status": "Completed",
      "credits": "50",
    },
    {
      "id": 2,
      "type": "pickup",
      "title": "Pickup Scheduled",
      "description": "Flipkart return pickup scheduled for tomorrow",
      "timestamp": DateTime.now().subtract(const Duration(hours: 5)),
      "status": "Scheduled",
    },
    {
      "id": 3,
      "type": "credit",
      "title": "Credits Earned",
      "description": "Referral bonus credited to your wallet",
      "timestamp": DateTime.now().subtract(const Duration(days: 1)),
      "status": "Completed",
      "credits": "100",
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _handleRefresh() async {
    setState(() {
      _isRefreshing = true;
    });

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isRefreshing = false;
    });
  }

  void _showQuickActions() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => QuickActionsBottomSheet(
        onEmergencyPickup: () {
          Navigator.pop(context);
          _showSnackBar('Emergency pickup feature coming soon!');
        },
        onBulkScheduling: () {
          Navigator.pop(context);
          _showSnackBar('Bulk scheduling feature coming soon!');
        },
        onSupportChat: () {
          Navigator.pop(context);
          _showSnackBar('Support chat feature coming soon!');
        },
      ),
    );
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      body: Column(
        children: [
          GreetingHeaderWidget(
            userName: 'Arjun Patel',
            notificationCount: 3,
            onNotificationTap: () {
              _showSnackBar('Notifications feature coming soon!');
            },
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildHomeTab(),
                _buildHistoryTab(),
                _buildProfileTab(),
                _buildSupportTab(),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppTheme.lightTheme.colorScheme.surface,
          boxShadow: [
            BoxShadow(
              color: AppTheme.shadowLight,
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: TabBar(
          controller: _tabController,
          onTap: (index) {
            setState(() {
              _currentTabIndex = index;
            });
            // Navigate to return history when History tab is tapped
            if (index == 1) {
              Navigator.pushNamed(context, AppRoutes.returnHistory);
            }
          },
          tabs: [
            Tab(
              icon: CustomIconWidget(
                iconName: 'home',
                color: _currentTabIndex == 0
                    ? AppTheme.primaryLight
                    : AppTheme.textMediumEmphasisLight,
                size: 24,
              ),
              text: 'Home',
            ),
            Tab(
              icon: CustomIconWidget(
                iconName: 'history',
                color: _currentTabIndex == 1
                    ? AppTheme.primaryLight
                    : AppTheme.textMediumEmphasisLight,
                size: 24,
              ),
              text: 'History',
            ),
            Tab(
              icon: CustomIconWidget(
                iconName: 'person',
                color: _currentTabIndex == 2
                    ? AppTheme.primaryLight
                    : AppTheme.textMediumEmphasisLight,
                size: 24,
              ),
              text: 'Profile',
            ),
            Tab(
              icon: CustomIconWidget(
                iconName: 'support',
                color: _currentTabIndex == 3
                    ? AppTheme.primaryLight
                    : AppTheme.textMediumEmphasisLight,
                size: 24,
              ),
              text: 'Support',
            ),
          ],
        ),
      ),
      floatingActionButton: _currentTabIndex == 0
          ? FloatingActionButton.extended(
              onPressed: () {
                _showSnackBar('Schedule pickup feature coming soon!');
              },
              icon: CustomIconWidget(
                iconName: 'add',
                color: AppTheme.onPrimaryLight,
                size: 24,
              ),
              label: Text(
                'Schedule Pickup',
                style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                  color: AppTheme.onPrimaryLight,
                  fontWeight: FontWeight.w600,
                ),
              ),
              backgroundColor: AppTheme.primaryLight,
            )
          : null,
    );
  }

  Widget _buildHomeTab() {
    return RefreshIndicator(
      onRefresh: _handleRefresh,
      color: AppTheme.primaryLight,
      child: CustomScrollView(
        slivers: [
          if (upcomingPickups.isEmpty)
            SliverFillRemaining(
              child: EmptyStateWidget(
                onSchedulePickup: () {
                  _showSnackBar('Schedule pickup feature coming soon!');
                },
              ),
            )
          else ...[
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 2.h),
                  if (deadlineReminders.isNotEmpty) ...[
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4.w),
                      child: Text(
                        'Return Deadlines',
                        style:
                            AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    SizedBox(height: 1.h),
                    DeadlineReminderWidget(reminders: deadlineReminders),
                    SizedBox(height: 3.h),
                  ],
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Upcoming Pickups',
                          style: AppTheme.lightTheme.textTheme.titleLarge
                              ?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        TextButton(
                          onPressed: _showQuickActions,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Quick Actions',
                                style: AppTheme.lightTheme.textTheme.titleSmall
                                    ?.copyWith(
                                  color: AppTheme.primaryLight,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SizedBox(width: 1.w),
                              CustomIconWidget(
                                iconName: 'more_horiz',
                                color: AppTheme.primaryLight,
                                size: 16,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final pickup = upcomingPickups[index];
                  return PickupCardWidget(
                    pickupData: pickup,
                    onTap: () {
                      _showSnackBar('Pickup details feature coming soon!');
                    },
                    onReschedule: () {
                      _showSnackBar('Reschedule feature coming soon!');
                    },
                    onCancel: () {
                      _showSnackBar('Cancel pickup feature coming soon!');
                    },
                    onContactAgent: () {
                      _showSnackBar('Contact agent feature coming soon!');
                    },
                  );
                },
                childCount: upcomingPickups.length,
              ),
            ),
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 3.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4.w),
                    child: Text(
                      'Recent Activity',
                      style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  SizedBox(height: 1.h),
                  ActivityFeedWidget(activities: recentActivities),
                  SizedBox(height: 10.h),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildHistoryTab() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomIconWidget(
            iconName: 'history',
            color: AppTheme.textMediumEmphasisLight,
            size: 48,
          ),
          SizedBox(height: 2.h),
          Text(
            'History',
            style: AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
              color: AppTheme.textMediumEmphasisLight,
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            'Your pickup history will appear here',
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.textMediumEmphasisLight,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileTab() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomIconWidget(
            iconName: 'person',
            color: AppTheme.textMediumEmphasisLight,
            size: 48,
          ),
          SizedBox(height: 2.h),
          Text(
            'Profile',
            style: AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
              color: AppTheme.textMediumEmphasisLight,
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            'Manage your account settings',
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.textMediumEmphasisLight,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSupportTab() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomIconWidget(
            iconName: 'support',
            color: AppTheme.textMediumEmphasisLight,
            size: 48,
          ),
          SizedBox(height: 2.h),
          Text(
            'Support',
            style: AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
              color: AppTheme.textMediumEmphasisLight,
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            'Get help and support',
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.textMediumEmphasisLight,
            ),
          ),
        ],
      ),
    );
  }
}
