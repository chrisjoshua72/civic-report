import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class CategorySelectorWidget extends StatefulWidget {
  final Function(Map<String, dynamic>?) onCategoryChanged;
  final Map<String, dynamic>? selectedCategory;

  const CategorySelectorWidget({
    super.key,
    required this.onCategoryChanged,
    this.selectedCategory,
  });

  @override
  State<CategorySelectorWidget> createState() => _CategorySelectorWidgetState();
}

class _CategorySelectorWidgetState extends State<CategorySelectorWidget> {
  Map<String, dynamic>? _selectedCategory;

  final List<Map<String, dynamic>> _categories = [
    {
      'id': 'roads',
      'name': 'Roads & Traffic',
      'icon': 'directions_car',
      'color': Color(0xFFFF5722),
      'description': 'Potholes, traffic lights, road damage',
    },
    {
      'id': 'utilities',
      'name': 'Utilities',
      'icon': 'electrical_services',
      'color': Color(0xFF2196F3),
      'description': 'Water, electricity, gas issues',
    },
    {
      'id': 'parks',
      'name': 'Parks & Recreation',
      'icon': 'park',
      'color': Color(0xFF4CAF50),
      'description': 'Parks, playgrounds, green spaces',
    },
    {
      'id': 'safety',
      'name': 'Public Safety',
      'icon': 'security',
      'color': Color(0xFFF44336),
      'description': 'Street lighting, security concerns',
    },
    {
      'id': 'sanitation',
      'name': 'Sanitation',
      'icon': 'delete',
      'color': Color(0xFF795548),
      'description': 'Garbage collection, cleanliness',
    },
    {
      'id': 'infrastructure',
      'name': 'Infrastructure',
      'icon': 'construction',
      'color': Color(0xFF607D8B),
      'description': 'Buildings, sidewalks, public facilities',
    },
    {
      'id': 'environment',
      'name': 'Environment',
      'icon': 'eco',
      'color': Color(0xFF8BC34A),
      'description': 'Pollution, environmental concerns',
    },
    {
      'id': 'other',
      'name': 'Other',
      'icon': 'more_horiz',
      'color': Color(0xFF9E9E9E),
      'description': 'Issues not covered above',
    },
  ];

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.selectedCategory;
  }

  void _selectCategory(Map<String, dynamic> category) {
    setState(() {
      _selectedCategory = category;
    });
    widget.onCategoryChanged(category);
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
                iconName: 'category',
                color: AppTheme.lightTheme.colorScheme.primary,
                size: 24,
              ),
              SizedBox(width: 2.w),
              Text(
                'Category',
                style: AppTheme.lightTheme.textTheme.titleMedium,
              ),
              Text(
                ' *',
                style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.error,
                ),
              ),
            ],
          ),

          SizedBox(height: 3.h),

          // Category grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 3.w,
              mainAxisSpacing: 2.h,
              childAspectRatio: 2.5,
            ),
            itemCount: _categories.length,
            itemBuilder: (context, index) {
              final category = _categories[index];
              final isSelected = _selectedCategory?['id'] == category['id'];

              return GestureDetector(
                onTap: () => _selectCategory(category),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: EdgeInsets.all(3.w),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? (category['color'] as Color).withValues(alpha: 0.1)
                        : AppTheme
                            .lightTheme.colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected
                          ? (category['color'] as Color)
                          : AppTheme.lightTheme.colorScheme.outline
                              .withValues(alpha: 0.2),
                      width: isSelected ? 2 : 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 10.w,
                        height: 10.w,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? (category['color'] as Color)
                              : (category['color'] as Color)
                                  .withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: CustomIconWidget(
                          iconName: category['icon'],
                          color: isSelected
                              ? Colors.white
                              : (category['color'] as Color),
                          size: 20,
                        ),
                      ),
                      SizedBox(width: 3.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              category['name'],
                              style: AppTheme.lightTheme.textTheme.titleSmall
                                  ?.copyWith(
                                color: isSelected
                                    ? (category['color'] as Color)
                                    : AppTheme.lightTheme.colorScheme.onSurface,
                                fontWeight: isSelected
                                    ? FontWeight.w600
                                    : FontWeight.w500,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),

          // Selected category description
          if (_selectedCategory != null) ...[
            SizedBox(height: 3.h),
            Container(
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(
                color: (_selectedCategory!['color'] as Color)
                    .withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: (_selectedCategory!['color'] as Color)
                      .withValues(alpha: 0.3),
                ),
              ),
              child: Row(
                children: [
                  CustomIconWidget(
                    iconName: 'info',
                    color: _selectedCategory!['color'] as Color,
                    size: 20,
                  ),
                  SizedBox(width: 3.w),
                  Expanded(
                    child: Text(
                      _selectedCategory!['description'],
                      style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                        color: AppTheme.lightTheme.colorScheme.onSurface,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
