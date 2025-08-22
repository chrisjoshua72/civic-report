import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class IssueMetadataCard extends StatelessWidget {
  final String category;
  final String priority;
  final DateTime timestamp;
  final String status;
  final String issueId;

  const IssueMetadataCard({
    super.key,
    required this.category,
    required this.priority,
    required this.timestamp,
    required this.status,
    required this.issueId,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color:
                AppTheme.lightTheme.colorScheme.shadow.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _buildCategoryBadge(),
              const Spacer(),
              _buildPriorityBadge(),
            ],
          ),
          SizedBox(height: 3.h),
          Row(
            children: [
              Expanded(
                child: _buildInfoItem(
                  icon: 'schedule',
                  label: 'Reported',
                  value: _formatTimestamp(timestamp),
                ),
              ),
              SizedBox(width: 4.w),
              Expanded(
                child: _buildInfoItem(
                  icon: 'tag',
                  label: 'Issue ID',
                  value: '#$issueId',
                ),
              ),
            ],
          ),
          SizedBox(height: 3.h),
          _buildStatusIndicator(),
        ],
      ),
    );
  }

  Widget _buildCategoryBadge() {
    final categoryData = _getCategoryData(category);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: categoryData['color'].withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: categoryData['color'].withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomIconWidget(
            iconName: categoryData['icon'],
            size: 16,
            color: categoryData['color'],
          ),
          SizedBox(width: 2.w),
          Text(
            category,
            style: AppTheme.lightTheme.textTheme.labelMedium?.copyWith(
              color: categoryData['color'],
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPriorityBadge() {
    final priorityData = _getPriorityData(priority);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: priorityData['color'],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomIconWidget(
            iconName: priorityData['icon'],
            size: 16,
            color: Colors.white,
          ),
          SizedBox(width: 2.w),
          Text(
            priority,
            style: AppTheme.lightTheme.textTheme.labelMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem({
    required String icon,
    required String label,
    required String value,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CustomIconWidget(
              iconName: icon,
              size: 16,
              color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
            ),
            SizedBox(width: 2.w),
            Text(
              label,
              style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
        SizedBox(height: 1.h),
        Text(
          value,
          style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildStatusIndicator() {
    final statusData = _getStatusData(status);
    return Container(
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: statusData['color'].withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: statusData['color'].withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 3.w,
            height: 3.w,
            decoration: BoxDecoration(
              color: statusData['color'],
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: 3.w),
          Text(
            'Status: ',
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
            ),
          ),
          Text(
            status,
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              color: statusData['color'],
              fontWeight: FontWeight.w600,
            ),
          ),
          const Spacer(),
          CustomIconWidget(
            iconName: statusData['icon'],
            size: 20,
            color: statusData['color'],
          ),
        ],
      ),
    );
  }

  Map<String, dynamic> _getCategoryData(String category) {
    switch (category.toLowerCase()) {
      case 'roads':
        return {
          'icon': 'road',
          'color': AppTheme.lightTheme.colorScheme.primary,
        };
      case 'utilities':
        return {
          'icon': 'electrical_services',
          'color': Colors.orange,
        };
      case 'parks':
        return {
          'icon': 'park',
          'color': Colors.green,
        };
      case 'safety':
        return {
          'icon': 'security',
          'color': Colors.red,
        };
      case 'sanitation':
        return {
          'icon': 'cleaning_services',
          'color': Colors.brown,
        };
      default:
        return {
          'icon': 'category',
          'color': AppTheme.lightTheme.colorScheme.onSurfaceVariant,
        };
    }
  }

  Map<String, dynamic> _getPriorityData(String priority) {
    switch (priority.toLowerCase()) {
      case 'high':
        return {
          'icon': 'priority_high',
          'color': Colors.red,
        };
      case 'medium':
        return {
          'icon': 'remove',
          'color': Colors.orange,
        };
      case 'low':
        return {
          'icon': 'keyboard_arrow_down',
          'color': Colors.green,
        };
      default:
        return {
          'icon': 'remove',
          'color': AppTheme.lightTheme.colorScheme.onSurfaceVariant,
        };
    }
  }

  Map<String, dynamic> _getStatusData(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return {
          'icon': 'pending',
          'color': Colors.orange,
        };
      case 'in progress':
        return {
          'icon': 'autorenew',
          'color': AppTheme.lightTheme.colorScheme.primary,
        };
      case 'resolved':
        return {
          'icon': 'check_circle',
          'color': Colors.green,
        };
      case 'rejected':
        return {
          'icon': 'cancel',
          'color': Colors.red,
        };
      default:
        return {
          'icon': 'help',
          'color': AppTheme.lightTheme.colorScheme.onSurfaceVariant,
        };
    }
  }

  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }
}
