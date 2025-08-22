import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/camera_capture_widget.dart';
import './widgets/category_selector_widget.dart';
import './widgets/description_input_widget.dart';
import './widgets/location_selector_widget.dart';
import './widgets/priority_selector_widget.dart';

class ReportIssue extends StatefulWidget {
  const ReportIssue({super.key});

  @override
  State<ReportIssue> createState() => _ReportIssueState();
}

class _ReportIssueState extends State<ReportIssue> {
  final ScrollController _scrollController = ScrollController();

  // Form data
  List<XFile> _capturedPhotos = [];
  Map<String, dynamic>? _selectedLocation;
  Map<String, dynamic>? _selectedCategory;
  Map<String, dynamic>? _selectedPriority;
  String _description = '';

  // Form validation
  bool _isSubmitting = false;
  bool _isDraftSaved = false;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  bool get _isFormValid {
    return _capturedPhotos.isNotEmpty &&
        _selectedLocation != null &&
        _selectedCategory != null &&
        _selectedPriority != null &&
        _description.trim().isNotEmpty;
  }

  void _onPhotosChanged(List<XFile> photos) {
    setState(() {
      _capturedPhotos = photos;
    });
    _saveDraft();
  }

  void _onLocationChanged(Map<String, dynamic> location) {
    setState(() {
      _selectedLocation = location;
    });
    _saveDraft();
  }

  void _onCategoryChanged(Map<String, dynamic>? category) {
    setState(() {
      _selectedCategory = category;
    });
    _saveDraft();
  }

  void _onPriorityChanged(Map<String, dynamic>? priority) {
    setState(() {
      _selectedPriority = priority;
    });
    _saveDraft();
  }

  void _onDescriptionChanged(String description) {
    setState(() {
      _description = description;
    });
    _saveDraft();
  }

  void _saveDraft() {
    // Auto-save draft functionality
    setState(() {
      _isDraftSaved = true;
    });

    // Reset draft indicator after 2 seconds
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _isDraftSaved = false;
        });
      }
    });
  }

  Future<void> _submitReport() async {
    if (!_isFormValid) return;

    setState(() {
      _isSubmitting = true;
    });

    try {
      // Haptic feedback
      HapticFeedback.mediumImpact();

      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // Generate mock issue ID
      final issueId =
          'CIV-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}';

      // Show success dialog
      if (mounted) {
        _showSuccessDialog(issueId);
      }
    } catch (e) {
      // Show error message
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to submit report. Please try again.'),
            backgroundColor: AppTheme.lightTheme.colorScheme.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  void _showSuccessDialog(String issueId) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 20.w,
              height: 20.w,
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.colorScheme.primary
                    .withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: CustomIconWidget(
                iconName: 'check_circle',
                color: AppTheme.lightTheme.colorScheme.primary,
                size: 48,
              ),
            ),
            SizedBox(height: 3.h),
            Text(
              'Report Submitted!',
              style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                color: AppTheme.lightTheme.colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 2.h),
            Text(
              'Your issue has been reported successfully.',
              style: AppTheme.lightTheme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 1.h),
            Container(
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomIconWidget(
                    iconName: 'confirmation_number',
                    color: AppTheme.lightTheme.colorScheme.primary,
                    size: 20,
                  ),
                  SizedBox(width: 2.w),
                  Text(
                    'Issue ID: $issueId',
                    style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                      color: AppTheme.lightTheme.colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 3.h),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/community-feed',
                    (route) => false,
                  );
                },
                child: Text('View in Community Feed'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _cancelReport() {
    if (_capturedPhotos.isNotEmpty ||
        _selectedCategory != null ||
        _description.trim().isNotEmpty) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('Discard Report?'),
          content: Text(
              'You have unsaved changes. Are you sure you want to discard this report?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Keep Editing'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pop();
              },
              style: TextButton.styleFrom(
                foregroundColor: AppTheme.lightTheme.colorScheme.error,
              ),
              child: Text('Discard'),
            ),
          ],
        ),
      );
    } else {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.lightTheme.colorScheme.surface,
        elevation: 0,
        leading: IconButton(
          onPressed: _cancelReport,
          icon: CustomIconWidget(
            iconName: 'close',
            color: AppTheme.lightTheme.colorScheme.onSurface,
            size: 24,
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Report Issue',
              style: AppTheme.lightTheme.textTheme.titleLarge,
            ),
            if (_isDraftSaved)
              Text(
                'Draft saved',
                style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.primary,
                ),
              ),
          ],
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 4.w),
            child: ElevatedButton(
              onPressed: _isFormValid && !_isSubmitting ? _submitReport : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: _isFormValid
                    ? AppTheme.lightTheme.colorScheme.primary
                    : AppTheme.lightTheme.colorScheme.surfaceContainerHighest,
                foregroundColor: _isFormValid
                    ? Colors.white
                    : AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: _isSubmitting
                  ? SizedBox(
                      width: 5.w,
                      height: 5.w,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  : Text(
                      'Submit',
                      style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                        color: _isFormValid
                            ? Colors.white
                            : AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                      ),
                    ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        padding: EdgeInsets.all(4.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Progress indicator
            Container(
              padding: EdgeInsets.all(4.w),
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.colorScheme.primary
                    .withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  CustomIconWidget(
                    iconName: 'info',
                    color: AppTheme.lightTheme.colorScheme.primary,
                    size: 20,
                  ),
                  SizedBox(width: 3.w),
                  Expanded(
                    child: Text(
                      'Help make your community better by reporting local issues',
                      style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                        color: AppTheme.lightTheme.colorScheme.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 4.h),

            // Camera capture section
            CameraCaptureWidget(
              onPhotosChanged: _onPhotosChanged,
              capturedPhotos: _capturedPhotos,
            ),

            SizedBox(height: 4.h),

            // Location selector
            LocationSelectorWidget(
              onLocationChanged: _onLocationChanged,
              currentLocation: _selectedLocation,
            ),

            SizedBox(height: 4.h),

            // Category selector
            CategorySelectorWidget(
              onCategoryChanged: _onCategoryChanged,
              selectedCategory: _selectedCategory,
            ),

            SizedBox(height: 4.h),

            // Description input
            DescriptionInputWidget(
              onDescriptionChanged: _onDescriptionChanged,
              initialDescription: _description,
            ),

            SizedBox(height: 4.h),

            // Priority selector
            PrioritySelectorWidget(
              onPriorityChanged: _onPriorityChanged,
              selectedPriority: _selectedPriority,
            ),

            SizedBox(height: 8.h),
          ],
        ),
      ),
    );
  }
}
