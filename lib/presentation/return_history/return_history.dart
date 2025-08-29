import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../theme/app_theme.dart';
import './widgets/empty_return_state_widget.dart';
import './widgets/filter_chips_widget.dart';
import './widgets/return_card_widget.dart';
import './widgets/search_bar_widget.dart';
import './widgets/stats_header_widget.dart';

class ReturnHistory extends StatefulWidget {
  const ReturnHistory({Key? key}) : super(key: key);

  @override
  State<ReturnHistory> createState() => _ReturnHistoryState();
}

class _ReturnHistoryState extends State<ReturnHistory> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  bool _isRefreshing = false;
  bool _isLoading = false;
  String _searchQuery = '';
  String _selectedStatus = 'All';
  String _selectedPlatform = 'All';
  DateTimeRange? _selectedDateRange;

  // Mock data for return history
  List<Map<String, dynamic>> _allReturnHistory = [
    {
      "id": 1,
      "platform": "Amazon",
      "orderId": "AMZ123456789",
      "agentName": "Rajesh Kumar",
      "agentPhoto":
          "https://images.pexels.com/photos/2379004/pexels-photo-2379004.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
      "pickupDate": DateTime.now().subtract(const Duration(days: 2)),
      "status": "Completed",
      "packageThumbnail":
          "https://images.pexels.com/photos/1779487/pexels-photo-1779487.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
      "itemDescription": "Wireless Bluetooth Headphones",
      "refundAmount": 2999.0,
      "refundStatus": "Processed",
      "agentRating": 4.8,
      "trackingId": "TRK789123456",
      "returnReason": "Defective product"
    },
    {
      "id": 2,
      "platform": "Flipkart",
      "orderId": "FLP987654321",
      "agentName": "Priya Sharma",
      "agentPhoto":
          "https://images.pexels.com/photos/1239291/pexels-photo-1239291.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
      "pickupDate": DateTime.now().subtract(const Duration(days: 5)),
      "status": "Pending",
      "packageThumbnail":
          "https://images.pexels.com/photos/298863/pexels-photo-298863.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
      "itemDescription": "Cotton T-Shirt Size M",
      "refundAmount": 799.0,
      "refundStatus": "Processing",
      "agentRating": 4.5,
      "trackingId": "TRK456789123",
      "returnReason": "Wrong size"
    },
    {
      "id": 3,
      "platform": "Myntra",
      "orderId": "MYN456789123",
      "agentName": "Arjun Patel",
      "agentPhoto":
          "https://images.pexels.com/photos/1043471/pexels-photo-1043471.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
      "pickupDate": DateTime.now().subtract(const Duration(days: 10)),
      "status": "Cancelled",
      "packageThumbnail":
          "https://images.pexels.com/photos/19090/pexels-photo.jpg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
      "itemDescription": "Formal Shirt Blue",
      "refundAmount": 1499.0,
      "refundStatus": "Cancelled",
      "agentRating": 4.2,
      "trackingId": "TRK123456789",
      "returnReason": "Changed mind"
    },
    {
      "id": 4,
      "platform": "Amazon",
      "orderId": "AMZ111222333",
      "agentName": "Sneha Reddy",
      "agentPhoto":
          "https://images.pexels.com/photos/415829/pexels-photo-415829.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
      "pickupDate": DateTime.now().subtract(const Duration(days: 15)),
      "status": "Completed",
      "packageThumbnail":
          "https://images.pexels.com/photos/788946/pexels-photo-788946.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
      "itemDescription": "Mobile Phone Case Clear",
      "refundAmount": 299.0,
      "refundStatus": "Processed",
      "agentRating": 4.9,
      "trackingId": "TRK987654321",
      "returnReason": "Received wrong color"
    },
  ];

  List<Map<String, dynamic>> _filteredReturnHistory = [];

  @override
  void initState() {
    super.initState();
    _filteredReturnHistory = List.from(_allReturnHistory);
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      _loadMoreReturns();
    }
  }

  Future<void> _handleRefresh() async {
    HapticFeedback.lightImpact();
    setState(() {
      _isRefreshing = true;
    });

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isRefreshing = false;
      _filteredReturnHistory = List.from(_allReturnHistory);
    });
  }

  Future<void> _loadMoreReturns() async {
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
    });

    // Simulate loading more data
    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      _isLoading = false;
    });
  }

  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query;
      _applyFilters();
    });
  }

  void _onStatusFilterChanged(String status) {
    setState(() {
      _selectedStatus = status;
      _applyFilters();
    });
  }

  void _onPlatformFilterChanged(String platform) {
    setState(() {
      _selectedPlatform = platform;
      _applyFilters();
    });
  }

  void _onDateRangeChanged(DateTimeRange? dateRange) {
    setState(() {
      _selectedDateRange = dateRange;
      _applyFilters();
    });
  }

  void _applyFilters() {
    List<Map<String, dynamic>> filtered = List.from(_allReturnHistory);

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((item) {
        final orderId = (item['orderId'] as String).toLowerCase();
        final agentName = (item['agentName'] as String).toLowerCase();
        final itemDescription =
            (item['itemDescription'] as String).toLowerCase();
        final query = _searchQuery.toLowerCase();

        return orderId.contains(query) ||
            agentName.contains(query) ||
            itemDescription.contains(query);
      }).toList();
    }

    // Apply status filter
    if (_selectedStatus != 'All') {
      filtered =
          filtered.where((item) => item['status'] == _selectedStatus).toList();
    }

    // Apply platform filter
    if (_selectedPlatform != 'All') {
      filtered = filtered
          .where((item) => item['platform'] == _selectedPlatform)
          .toList();
    }

    // Apply date range filter
    if (_selectedDateRange != null) {
      filtered = filtered.where((item) {
        final pickupDate = item['pickupDate'] as DateTime;
        return pickupDate.isAfter(
                _selectedDateRange!.start.subtract(const Duration(days: 1))) &&
            pickupDate
                .isBefore(_selectedDateRange!.end.add(const Duration(days: 1)));
      }).toList();
    }

    setState(() {
      _filteredReturnHistory = filtered;
    });
  }

  void _clearFilters() {
    setState(() {
      _searchQuery = '';
      _selectedStatus = 'All';
      _selectedPlatform = 'All';
      _selectedDateRange = null;
      _searchController.clear();
      _filteredReturnHistory = List.from(_allReturnHistory);
    });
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

  void _onReturnCardTap(Map<String, dynamic> returnData) {
    HapticFeedback.selectionClick();
    _showSnackBar('Return details feature coming soon!');
  }

  void _onDownloadReceipt(Map<String, dynamic> returnData) {
    HapticFeedback.lightImpact();
    _showSnackBar('Download receipt feature coming soon!');
  }

  void _onRepeatBooking(Map<String, dynamic> returnData) {
    HapticFeedback.lightImpact();
    _showSnackBar('Repeat booking feature coming soon!');
  }

  void _onContactSupport(Map<String, dynamic> returnData) {
    HapticFeedback.lightImpact();
    _showSnackBar('Contact support feature coming soon!');
  }

  void _onShareReceipt(Map<String, dynamic> returnData) {
    HapticFeedback.lightImpact();
    _showSnackBar('Share receipt feature coming soon!');
  }

  void _onReportIssue(Map<String, dynamic> returnData) {
    HapticFeedback.lightImpact();
    _showSnackBar('Report issue feature coming soon!');
  }

  void _onSchedulePickup() {
    HapticFeedback.lightImpact();
    _showSnackBar('Schedule pickup feature coming soon!');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Return History',
          style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: AppTheme.lightTheme.colorScheme.surface,
        elevation: 0,
        actions: [
          if (_searchQuery.isNotEmpty ||
              _selectedStatus != 'All' ||
              _selectedPlatform != 'All' ||
              _selectedDateRange != null)
            TextButton(
              onPressed: _clearFilters,
              child: Text(
                'Clear',
                style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                  color: AppTheme.primaryLight,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          SizedBox(width: 2.w),
        ],
      ),
      body: Column(
        children: [
          // Quick Stats Header
          StatsHeaderWidget(
            monthlyReturnCount: _allReturnHistory.length,
            totalSavings: _allReturnHistory
                .where((item) => item['status'] == 'Completed')
                .fold<double>(
                    0.0, (sum, item) => sum + (item['refundAmount'] as double)),
            averageProcessingTime: '2.5 days',
          ),

          // Search Bar
          SearchBarWidget(
            controller: _searchController,
            onChanged: _onSearchChanged,
            hintText: 'Search orders, agents, or items...',
          ),

          // Filter Chips
          FilterChipsWidget(
            selectedStatus: _selectedStatus,
            selectedPlatform: _selectedPlatform,
            selectedDateRange: _selectedDateRange,
            onStatusChanged: _onStatusFilterChanged,
            onPlatformChanged: _onPlatformFilterChanged,
            onDateRangeChanged: _onDateRangeChanged,
          ),

          // Return History List
          Expanded(
            child: _filteredReturnHistory.isEmpty
                ? EmptyReturnStateWidget(
                    onSchedulePickup: _onSchedulePickup,
                    isFiltered: _searchQuery.isNotEmpty ||
                        _selectedStatus != 'All' ||
                        _selectedPlatform != 'All' ||
                        _selectedDateRange != null,
                  )
                : RefreshIndicator(
                    onRefresh: _handleRefresh,
                    color: AppTheme.primaryLight,
                    child: ListView.builder(
                      controller: _scrollController,
                      physics: const AlwaysScrollableScrollPhysics(),
                      itemCount:
                          _filteredReturnHistory.length + (_isLoading ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (index == _filteredReturnHistory.length) {
                          return Container(
                            padding: EdgeInsets.all(4.w),
                            child: Center(
                              child: CircularProgressIndicator(
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  AppTheme.primaryLight,
                                ),
                              ),
                            ),
                          );
                        }

                        final returnData = _filteredReturnHistory[index];
                        return ReturnCardWidget(
                          returnData: returnData,
                          onTap: () => _onReturnCardTap(returnData),
                          onDownloadReceipt: () =>
                              _onDownloadReceipt(returnData),
                          onRepeatBooking: () => _onRepeatBooking(returnData),
                          onContactSupport: () => _onContactSupport(returnData),
                          onShareReceipt: () => _onShareReceipt(returnData),
                          onReportIssue: () => _onReportIssue(returnData),
                        );
                      },
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
