import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class PrioritySelectorWidget extends StatefulWidget {
  final Function(Map<String, dynamic>?) onPriorityChanged;
  final Map<String, dynamic>? selectedPriority;

  const PrioritySelectorWidget({
    super.key,
    required this.onPriorityChanged,
    this.selectedPriority,
  });

  @override
  State<PrioritySelectorWidget> createState() => _PrioritySelectorWidgetState();
}

class _PrioritySelectorWidgetState extends State<PrioritySelectorWidget> {
  Map<String, dynamic>? _selectedPriority;

  final List<Map<String, dynamic>> _priorities = [
    {
      'id': 'low',
      'name': 'Low',
      'icon': 'keyboard_arrow_down',
      'color': Color(0xFF4CAF50),
      'description': 'Minor issue, can wait for regular maintenance',
    },
    {
      'id': 'medium',
      'name': 'Medium',
      'icon': 'remove',
      'color': Color(0xFFFF9800),
      'description': 'Moderate issue, should be addressed soon',
    },
    {
      'id': 'high',
      'name': 'High',
      'icon': 'keyboard_arrow_up',
      'color': Color(0xFFFF5722),
      'description': 'Important issue, needs prompt attention',
    },
    {
      'id': 'urgent',
      'name': 'Urgent',
      'icon': 'priority_high',
      'color': Color(0xFFF44336),
      'description': 'Critical issue, requires immediate action',
    },
  ];

  @override
  void initState() {
    super.initState();
    _selectedPriority =
        widget.selectedPriority ?? _priorities[1]; // Default to Medium
    widget.onPriorityChanged(_selectedPriority);
  }

  void _selectPriority(Map<String, dynamic> priority) {
    setState(() {
      _selectedPriority = priority;
    });
    widget.onPriorityChanged(priority);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomIconWidget(
                iconName: 'flag',
                color: AppTheme.lightTheme.colorScheme.primary,
                size: 24,
              ),
              SizedBox(width: 2.w),
              Text(
                'Priority Level',
                style: AppTheme.lightTheme.textTheme.titleMedium,
              ),
            ],
          ),

          SizedBox(height: 3.h),

          // Priority options
          Column(
            children: _priorities.map((priority) {
              final isSelected = _selectedPriority?['id'] == priority['id'];

              return GestureDetector(
                onTap: () => _selectPriority(priority),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: EdgeInsets.only(bottom: 2.h),
                  padding: EdgeInsets.all(4.w),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? (priority['color'] as Color).withValues(alpha: 0.1)
                        : AppTheme
                            .lightTheme.colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected
                          ? (priority['color'] as Color)
                          : AppTheme.lightTheme.colorScheme.outline
                              .withValues(alpha: 0.2),
                      width: isSelected ? 2 : 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      // Priority indicator
                      Container(
                        width: 12.w,
                        height: 12.w,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? (priority['color'] as Color)
                              : (priority['color'] as Color)
                                  .withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: CustomIconWidget(
                          iconName: priority['icon'],
                          color: isSelected
                              ? Colors.white
                              : (priority['color'] as Color),
                          size: 24,
                        ),
                      ),

                      SizedBox(width: 4.w),

                      // Priority details
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              priority['name'],
                              style: AppTheme.lightTheme.textTheme.titleMedium
                                  ?.copyWith(
                                color: isSelected
                                    ? (priority['color'] as Color)
                                    : AppTheme.lightTheme.colorScheme.onSurface,
                                fontWeight: isSelected
                                    ? FontWeight.w600
                                    : FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: 1.h),
                            Text(
                              priority['description'],
                              style: AppTheme.lightTheme.textTheme.bodySmall
                                  ?.copyWith(
                                color: AppTheme
                                    .lightTheme.colorScheme.onSurfaceVariant,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),

                      // Selection indicator
                      if (isSelected)
                        Container(
                          width: 6.w,
                          height: 6.w,
                          decoration: BoxDecoration(
                            color: priority['color'] as Color,
                            shape: BoxShape.circle,
                          ),
                          child: CustomIconWidget(
                            iconName: 'check',
                            color: Colors.white,
                            size: 16,
                          ),
                        )
                      else
                        Container(
                          width: 6.w,
                          height: 6.w,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: AppTheme.lightTheme.colorScheme.outline
                                  .withValues(alpha: 0.3),
                              width: 2,
                            ),
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
