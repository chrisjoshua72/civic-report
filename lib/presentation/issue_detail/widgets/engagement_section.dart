import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class EngagementSection extends StatefulWidget {
  final int upvoteCount;
  final bool isUpvoted;
  final VoidCallback onUpvote;
  final VoidCallback onShare;

  const EngagementSection({
    super.key,
    required this.upvoteCount,
    required this.isUpvoted,
    required this.onUpvote,
    required this.onShare,
  });

  @override
  State<EngagementSection> createState() => _EngagementSectionState();
}

class _EngagementSectionState extends State<EngagementSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.2,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.elasticOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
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
              CustomIconWidget(
                iconName: 'thumb_up',
                size: 20,
                color: AppTheme.lightTheme.colorScheme.primary,
              ),
              SizedBox(width: 2.w),
              Text(
                'Community Support',
                style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 3.h),
          Row(
            children: [
              Expanded(
                child: _buildUpvoteButton(),
              ),
              SizedBox(width: 3.w),
              Expanded(
                child: _buildShareButton(),
              ),
            ],
          ),
          SizedBox(height: 3.h),
          _buildEngagementStats(),
        ],
      ),
    );
  }

  Widget _buildUpvoteButton() {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        _animationController.forward().then((_) {
          _animationController.reverse();
        });
        widget.onUpvote();
      },
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: widget.isUpvoted ? _scaleAnimation.value : 1.0,
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 2.h),
              decoration: BoxDecoration(
                color: widget.isUpvoted
                    ? AppTheme.lightTheme.colorScheme.primary
                    : AppTheme.lightTheme.colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: widget.isUpvoted
                      ? AppTheme.lightTheme.colorScheme.primary
                      : AppTheme.lightTheme.colorScheme.outline
                          .withValues(alpha: 0.2),
                  width: 1,
                ),
              ),
              child: Column(
                children: [
                  CustomIconWidget(
                    iconName: widget.isUpvoted ? 'favorite' : 'favorite_border',
                    size: 24,
                    color: widget.isUpvoted
                        ? Colors.white
                        : AppTheme.lightTheme.colorScheme.primary,
                  ),
                  SizedBox(height: 1.h),
                  Text(
                    widget.upvoteCount.toString(),
                    style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: widget.isUpvoted
                          ? Colors.white
                          : AppTheme.lightTheme.colorScheme.primary,
                    ),
                  ),
                  Text(
                    'Upvotes',
                    style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                      color: widget.isUpvoted
                          ? Colors.white.withValues(alpha: 0.8)
                          : AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildShareButton() {
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        widget.onShare();
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 2.h),
        decoration: BoxDecoration(
          color: AppTheme.lightTheme.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color:
                AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
        child: Column(
          children: [
            CustomIconWidget(
              iconName: 'share',
              size: 24,
              color: AppTheme.lightTheme.colorScheme.primary,
            ),
            SizedBox(height: 1.h),
            Text(
              'Share',
              style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: AppTheme.lightTheme.colorScheme.primary,
              ),
            ),
            Text(
              'Issue',
              style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEngagementStats() {
    return Container(
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildStatItem(
              icon: 'visibility',
              label: 'Views',
              value: '1.2K',
              color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
            ),
          ),
          Container(
            width: 1,
            height: 4.h,
            color:
                AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.2),
          ),
          Expanded(
            child: _buildStatItem(
              icon: 'comment',
              label: 'Comments',
              value: '23',
              color: AppTheme.lightTheme.colorScheme.primary,
            ),
          ),
          Container(
            width: 1,
            height: 4.h,
            color:
                AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.2),
          ),
          Expanded(
            child: _buildStatItem(
              icon: 'trending_up',
              label: 'Priority',
              value: _getPriorityLevel(),
              color: _getPriorityColor(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem({
    required String icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Column(
      children: [
        CustomIconWidget(
          iconName: icon,
          size: 16,
          color: color,
        ),
        SizedBox(height: 0.5.h),
        Text(
          value,
          style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
        Text(
          label,
          style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
            color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  String _getPriorityLevel() {
    if (widget.upvoteCount >= 100) return 'High';
    if (widget.upvoteCount >= 50) return 'Med';
    return 'Low';
  }

  Color _getPriorityColor() {
    if (widget.upvoteCount >= 100) return Colors.red;
    if (widget.upvoteCount >= 50) return Colors.orange;
    return Colors.green;
  }
}
