import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/comments_section.dart';
import './widgets/engagement_section.dart';
import './widgets/issue_description_card.dart';
import './widgets/issue_image_carousel.dart';
import './widgets/issue_location_card.dart';
import './widgets/issue_metadata_card.dart';
import './widgets/reporter_info_card.dart';
import './widgets/status_timeline.dart';

class IssueDetail extends StatefulWidget {
  const IssueDetail({super.key});

  @override
  State<IssueDetail> createState() => _IssueDetailState();
}

class _IssueDetailState extends State<IssueDetail> {
  bool _isUpvoted = false;
  int _upvoteCount = 127;

  // Mock data for the issue
  final Map<String, dynamic> _issueData = {
    "id": "CIV-2024-001234",
    "title": "Large pothole causing traffic hazard on Main Street",
    "description":
        """There's a significant pothole on Main Street near the intersection with Oak Avenue that has been growing larger over the past few weeks. The hole is approximately 3 feet wide and 8 inches deep, causing vehicles to swerve dangerously into oncoming traffic to avoid it.

This creates a serious safety hazard, especially during rush hour when traffic is heavy. Several residents have reported minor vehicle damage from hitting the pothole, including tire damage and wheel alignment issues.

The pothole is located directly in the right lane of traffic, making it impossible to avoid during busy periods. Water collects in the hole during rain, making it even more dangerous as drivers can't judge its depth.

I've attached photos showing the current condition and size of the pothole. This needs immediate attention before someone gets seriously injured or there's a major accident.""",
    "category": "Roads",
    "priority": "High",
    "status": "In Progress",
    "timestamp": DateTime.now().subtract(const Duration(days: 3, hours: 2)),
    "location": {
      "address": "Main Street & Oak Avenue, Downtown Springfield, IL 62701",
      "latitude": 39.7817,
      "longitude": -89.6501,
    },
    "reporter": {
      "name": "Sarah Johnson",
      "avatar":
          "https://cdn.pixabay.com/photo/2015/03/04/22/35/avatar-659652_640.png",
      "reputation": 85,
      "totalReports": 23,
      "joinDate": DateTime.now().subtract(const Duration(days: 456)),
    },
    "images": [
      "https://images.pexels.com/photos/1051838/pexels-photo-1051838.jpeg?auto=compress&cs=tinysrgb&w=800",
      "https://images.pexels.com/photos/2116475/pexels-photo-2116475.jpeg?auto=compress&cs=tinysrgb&w=800",
      "https://images.pexels.com/photos/1051075/pexels-photo-1051075.jpeg?auto=compress&cs=tinysrgb&w=800",
    ],
  };

  final List<Map<String, dynamic>> _comments = [
    {
      "id": 1,
      "author": "Mike Rodriguez",
      "avatar":
          "https://cdn.pixabay.com/photo/2015/03/04/22/35/avatar-659652_640.png",
      "content":
          "I drive this route daily and can confirm this pothole is getting worse. Almost damaged my tire yesterday!",
      "timestamp": DateTime.now().subtract(const Duration(hours: 6)),
      "likes": 12,
      "isLiked": false,
      "isAuthority": false,
    },
    {
      "id": 2,
      "author": "Springfield Public Works",
      "avatar":
          "https://cdn.pixabay.com/photo/2015/03/04/22/35/avatar-659652_640.png",
      "content":
          "Thank you for reporting this issue. Our crew has been dispatched to assess the damage and we expect to begin repairs within 48 hours. We'll provide updates as work progresses.",
      "timestamp": DateTime.now().subtract(const Duration(hours: 4)),
      "likes": 28,
      "isLiked": true,
      "isAuthority": true,
    },
    {
      "id": 3,
      "author": "Jennifer Chen",
      "avatar":
          "https://cdn.pixabay.com/photo/2015/03/04/22/35/avatar-659652_640.png",
      "content":
          "Great to see the city responding quickly! This intersection has been problematic for months.",
      "timestamp": DateTime.now().subtract(const Duration(hours: 2)),
      "likes": 8,
      "isLiked": false,
      "isAuthority": false,
    },
    {
      "id": 4,
      "author": "David Thompson",
      "avatar":
          "https://cdn.pixabay.com/photo/2015/03/04/22/35/avatar-659652_640.png",
      "content":
          "Can we also look at the drainage in this area? Water seems to pool here after every rain.",
      "timestamp": DateTime.now().subtract(const Duration(minutes: 45)),
      "likes": 5,
      "isLiked": false,
      "isAuthority": false,
    },
  ];

  final List<Map<String, dynamic>> _statusHistory = [
    {
      "status": "Reported",
      "timestamp": DateTime.now().subtract(const Duration(days: 3, hours: 2)),
      "description":
          "Issue reported by community member with photo documentation.",
      "updatedBy": "Sarah Johnson",
      "updaterAvatar":
          "https://cdn.pixabay.com/photo/2015/03/04/22/35/avatar-659652_640.png",
      "isAuthority": false,
    },
    {
      "status": "Acknowledged",
      "timestamp": DateTime.now().subtract(const Duration(days: 2, hours: 8)),
      "description":
          "Issue acknowledged by Springfield Public Works. Assigned to road maintenance team for assessment.",
      "updatedBy": "Springfield Public Works",
      "updaterAvatar":
          "https://cdn.pixabay.com/photo/2015/03/04/22/35/avatar-659652_640.png",
      "isAuthority": true,
    },
    {
      "status": "Under Review",
      "timestamp": DateTime.now().subtract(const Duration(days: 1, hours: 12)),
      "description":
          "Site inspection completed. Damage assessment shows priority repair needed due to safety concerns.",
      "updatedBy": "Road Maintenance Team",
      "updaterAvatar":
          "https://cdn.pixabay.com/photo/2015/03/04/22/35/avatar-659652_640.png",
      "isAuthority": true,
    },
    {
      "status": "In Progress",
      "timestamp": DateTime.now().subtract(const Duration(hours: 4)),
      "description":
          "Repair crew dispatched. Materials ordered and work scheduled to begin within 48 hours.",
      "updatedBy": "Springfield Public Works",
      "updaterAvatar":
          "https://cdn.pixabay.com/photo/2015/03/04/22/35/avatar-659652_640.png",
      "isAuthority": true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero image carousel
            IssueImageCarousel(
              imageUrls: (_issueData['images'] as List<String>?) ?? [],
            ),

            // Issue metadata
            IssueMetadataCard(
              category: _issueData['category'] as String,
              priority: _issueData['priority'] as String,
              timestamp: _issueData['timestamp'] as DateTime,
              status: _issueData['status'] as String,
              issueId: _issueData['id'] as String,
            ),

            // Issue description
            IssueDescriptionCard(
              title: _issueData['title'] as String,
              description: _issueData['description'] as String,
            ),

            // Location information
            IssueLocationCard(
              address: (_issueData['location']
                  as Map<String, dynamic>)['address'] as String,
              latitude: (_issueData['location']
                  as Map<String, dynamic>)['latitude'] as double,
              longitude: (_issueData['location']
                  as Map<String, dynamic>)['longitude'] as double,
            ),

            // Reporter information
            ReporterInfoCard(
              reporterName: (_issueData['reporter']
                  as Map<String, dynamic>)['name'] as String,
              reporterAvatar: (_issueData['reporter']
                  as Map<String, dynamic>)['avatar'] as String,
              reputationScore: (_issueData['reporter']
                  as Map<String, dynamic>)['reputation'] as int,
              totalReports: (_issueData['reporter']
                  as Map<String, dynamic>)['totalReports'] as int,
              joinDate: (_issueData['reporter']
                  as Map<String, dynamic>)['joinDate'] as DateTime,
            ),

            // Engagement section
            EngagementSection(
              upvoteCount: _upvoteCount,
              isUpvoted: _isUpvoted,
              onUpvote: _handleUpvote,
              onShare: _handleShare,
            ),

            // Status timeline
            StatusTimeline(
              statusHistory: _statusHistory,
            ),

            // Comments section
            CommentsSection(
              comments: _comments,
              onAddComment: _handleAddComment,
            ),

            // Bottom padding for better scrolling experience
            SizedBox(height: 4.h),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: AppTheme.lightTheme.colorScheme.surface,
      foregroundColor: AppTheme.lightTheme.colorScheme.onSurface,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      leading: IconButton(
        onPressed: () => Navigator.of(context).pop(),
        icon: CustomIconWidget(
          iconName: 'arrow_back',
          size: 24,
          color: AppTheme.lightTheme.colorScheme.onSurface,
        ),
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Issue Details',
            style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            '#${_issueData['id']}',
            style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          onPressed: _handleShare,
          icon: CustomIconWidget(
            iconName: 'share',
            size: 24,
            color: AppTheme.lightTheme.colorScheme.onSurface,
          ),
          tooltip: 'Share Issue',
        ),
        PopupMenuButton<String>(
          onSelected: _handleMenuAction,
          icon: CustomIconWidget(
            iconName: 'more_vert',
            size: 24,
            color: AppTheme.lightTheme.colorScheme.onSurface,
          ),
          itemBuilder: (context) => [
            PopupMenuItem(
              value: 'bookmark',
              child: Row(
                children: [
                  CustomIconWidget(
                    iconName: 'bookmark_border',
                    size: 20,
                    color: AppTheme.lightTheme.colorScheme.onSurface,
                  ),
                  SizedBox(width: 3.w),
                  Text('Bookmark'),
                ],
              ),
            ),
            PopupMenuItem(
              value: 'report',
              child: Row(
                children: [
                  CustomIconWidget(
                    iconName: 'flag',
                    size: 20,
                    color: Colors.red,
                  ),
                  SizedBox(width: 3.w),
                  Text('Report Issue'),
                ],
              ),
            ),
            PopupMenuItem(
              value: 'copy_link',
              child: Row(
                children: [
                  CustomIconWidget(
                    iconName: 'link',
                    size: 20,
                    color: AppTheme.lightTheme.colorScheme.onSurface,
                  ),
                  SizedBox(width: 3.w),
                  Text('Copy Link'),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  void _handleUpvote() {
    HapticFeedback.lightImpact();
    setState(() {
      if (_isUpvoted) {
        _upvoteCount--;
        _isUpvoted = false;
      } else {
        _upvoteCount++;
        _isUpvoted = true;
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isUpvoted ? 'Issue upvoted!' : 'Upvote removed'),
        backgroundColor: _isUpvoted
            ? AppTheme.lightTheme.colorScheme.primary
            : AppTheme.lightTheme.colorScheme.onSurfaceVariant,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _handleShare() {
    HapticFeedback.selectionClick();

    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: EdgeInsets.all(4.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: EdgeInsets.symmetric(vertical: 1.h),
              width: 10.w,
              height: 0.5.h,
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.colorScheme.onSurfaceVariant
                    .withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Text(
              'Share Issue',
              style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 3.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildShareOption(
                  icon: 'message',
                  label: 'Message',
                  onTap: () => _shareVia('message'),
                ),
                _buildShareOption(
                  icon: 'email',
                  label: 'Email',
                  onTap: () => _shareVia('email'),
                ),
                _buildShareOption(
                  icon: 'link',
                  label: 'Copy Link',
                  onTap: () => _shareVia('copy'),
                ),
                _buildShareOption(
                  icon: 'more_horiz',
                  label: 'More',
                  onTap: () => _shareVia('more'),
                ),
              ],
            ),
            SizedBox(height: 4.h),
          ],
        ),
      ),
    );
  }

  Widget _buildShareOption({
    required String icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 15.w,
            height: 15.w,
            decoration: BoxDecoration(
              color: AppTheme.lightTheme.colorScheme.primary
                  .withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: CustomIconWidget(
              iconName: icon,
              size: 24,
              color: AppTheme.lightTheme.colorScheme.primary,
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            label,
            style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  void _shareVia(String method) {
    Navigator.pop(context);

    String message;
    switch (method) {
      case 'message':
        message = 'Shared via message';
        break;
      case 'email':
        message = 'Shared via email';
        break;
      case 'copy':
        message = 'Link copied to clipboard';
        Clipboard.setData(ClipboardData(
            text: 'https://civicreport.app/issue/${_issueData['id']}'));
        break;
      case 'more':
        message = 'Opening share options...';
        break;
      default:
        message = 'Issue shared';
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppTheme.lightTheme.colorScheme.secondary,
      ),
    );
  }

  void _handleAddComment(String comment) {
    setState(() {
      _comments.insert(0, {
        "id": _comments.length + 1,
        "author": "You",
        "avatar":
            "https://cdn.pixabay.com/photo/2015/03/04/22/35/avatar-659652_640.png",
        "content": comment,
        "timestamp": DateTime.now(),
        "likes": 0,
        "isLiked": false,
        "isAuthority": false,
      });
    });
  }

  void _handleMenuAction(String action) {
    String message;
    Color backgroundColor = AppTheme.lightTheme.colorScheme.primary;

    switch (action) {
      case 'bookmark':
        message = 'Issue bookmarked';
        break;
      case 'report':
        message = 'Issue reported for review';
        backgroundColor = Colors.red;
        break;
      case 'copy_link':
        message = 'Link copied to clipboard';
        Clipboard.setData(ClipboardData(
            text: 'https://civicreport.app/issue/${_issueData['id']}'));
        backgroundColor = AppTheme.lightTheme.colorScheme.secondary;
        break;
      default:
        message = 'Action completed';
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: backgroundColor,
      ),
    );
  }
}
