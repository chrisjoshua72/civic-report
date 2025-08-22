import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class IssueCardWidget extends StatelessWidget {
  final Map<String, dynamic> issue;
  final VoidCallback? onUpvote;
  final VoidCallback? onComment;
  final VoidCallback? onShare;
  final VoidCallback? onTap;

  const IssueCardWidget({
    super.key,
    required this.issue,
    this.onUpvote,
    this.onComment,
    this.onShare,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: EdgeInsets.all(4.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildUserHeader(colorScheme, textTheme),
              SizedBox(height: 2.h),
              _buildIssueContent(colorScheme, textTheme),
              if ((issue["images"] as List).isNotEmpty) ...[
                SizedBox(height: 2.h),
                _buildImageCarousel(),
              ],
              SizedBox(height: 2.h),
              _buildLocationInfo(colorScheme, textTheme),
              SizedBox(height: 2.h),
              _buildActionButtons(colorScheme, textTheme),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUserHeader(ColorScheme colorScheme, TextTheme textTheme) {
    return Row(
      children: [
        CircleAvatar(
          radius: 20,
          child: CustomImageWidget(
            imageUrl: issue["userAvatar"] as String,
            width: 40,
            height: 40,
            fit: BoxFit.cover,
          ),
        ),
        SizedBox(width: 3.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      issue["userName"] as String,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
                    decoration: BoxDecoration(
                      color: _getCategoryColor(issue["category"] as String)
                          .withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      issue["category"] as String,
                      style: textTheme.labelSmall?.copyWith(
                        color: _getCategoryColor(issue["category"] as String),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 0.5.h),
              Text(
                _formatTimestamp(issue["timestamp"] as DateTime),
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildIssueContent(ColorScheme colorScheme, TextTheme textTheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          issue["title"] as String,
          style: textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 1.h),
        Text(
          issue["description"] as String,
          style: textTheme.bodyMedium,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  Widget _buildImageCarousel() {
    final images = issue["images"] as List;

    return SizedBox(
      height: 25.h,
      child: PageView.builder(
        itemCount: images.length,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.only(right: images.length > 1 ? 2.w : 0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CustomImageWidget(
                imageUrl: images[index] as String,
                width: double.infinity,
                height: 25.h,
                fit: BoxFit.cover,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildLocationInfo(ColorScheme colorScheme, TextTheme textTheme) {
    return Row(
      children: [
        CustomIconWidget(
          iconName: 'location_on',
          color: colorScheme.primary,
          size: 16,
        ),
        SizedBox(width: 1.w),
        Expanded(
          child: Text(
            issue["location"] as String,
            style: textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
          decoration: BoxDecoration(
            color: _getStatusColor(issue["status"] as String)
                .withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            issue["status"] as String,
            style: textTheme.labelSmall?.copyWith(
              color: _getStatusColor(issue["status"] as String),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons(ColorScheme colorScheme, TextTheme textTheme) {
    return Row(
      children: [
        _buildActionButton(
          icon: 'favorite_border',
          label: '${issue["upvotes"]}',
          onTap: onUpvote,
          colorScheme: colorScheme,
          textTheme: textTheme,
        ),
        SizedBox(width: 6.w),
        _buildActionButton(
          icon: 'comment',
          label: '${issue["comments"]}',
          onTap: onComment,
          colorScheme: colorScheme,
          textTheme: textTheme,
        ),
        const Spacer(),
        _buildActionButton(
          icon: 'share',
          label: 'Share',
          onTap: onShare,
          colorScheme: colorScheme,
          textTheme: textTheme,
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required String icon,
    required String label,
    required VoidCallback? onTap,
    required ColorScheme colorScheme,
    required TextTheme textTheme,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 1.h),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomIconWidget(
              iconName: icon,
              color: colorScheme.onSurfaceVariant,
              size: 18,
            ),
            SizedBox(width: 1.w),
            Text(
              label,
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'roads':
        return const Color(0xFFFF9800);
      case 'sanitation':
        return const Color(0xFF4CAF50);
      case 'electricity':
        return const Color(0xFFFFC107);
      case 'water':
        return const Color(0xFF2196F3);
      case 'streetlights':
        return const Color(0xFF9C27B0);
      default:
        return const Color(0xFF757575);
    }
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return const Color(0xFFFF9800);
      case 'in progress':
        return const Color(0xFF2196F3);
      case 'resolved':
        return const Color(0xFF4CAF50);
      default:
        return const Color(0xFF757575);
    }
  }

  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return '${timestamp.month}/${timestamp.day}/${timestamp.year}';
    }
  }
}
