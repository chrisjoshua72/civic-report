import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/community_badges_widget.dart';
import './widgets/my_issues_section_widget.dart';
import './widgets/profile_header_widget.dart';
import './widgets/settings_section_widget.dart';
import './widgets/statistics_cards_widget.dart';

class UserProfile extends StatefulWidget {
  const UserProfile({super.key});

  @override
  State<UserProfile> createState() => _UserProfileState();
}

class _UserProfileState extends State<UserProfile> {
  int _currentBottomIndex = 3;
  bool _isLoading = false;

  // Mock user profile data
  final Map<String, dynamic> _userProfile = {
    "id": 1,
    "name": "Sarah Johnson",
    "email": "sarah.johnson@email.com",
    "profilePhoto":
        "https://images.pexels.com/photos/774909/pexels-photo-774909.jpeg?auto=compress&cs=tinysrgb&w=400",
    "memberSince": "March 2023",
    "location": "Downtown District, Springfield",
    "bio":
        "Community advocate passionate about local infrastructure improvements",
  };

  // Mock statistics data
  final Map<String, dynamic> _statistics = {
    "issuesReported": 12,
    "upvotesReceived": 89,
    "commentsMade": 34,
    "civicImpactScore": 156,
  };

  // Mock reported issues data
  final List<Map<String, dynamic>> _reportedIssues = [
    {
      "id": 1,
      "title": "Pothole on Main Street",
      "description":
          "Large pothole causing traffic issues and potential vehicle damage near the intersection.",
      "status": "In Progress",
      "location": "Main Street & 5th Avenue",
      "upvotes": 23,
      "createdAt": "2025-08-15",
    },
    {
      "id": 2,
      "title": "Broken Streetlight",
      "description":
          "Street light has been out for over a week, creating safety concerns for pedestrians.",
      "status": "Resolved",
      "location": "Oak Street Park",
      "upvotes": 15,
      "createdAt": "2025-08-10",
    },
    {
      "id": 3,
      "title": "Overflowing Trash Bin",
      "description":
          "Public trash bin is consistently overflowing, attracting pests and creating unsanitary conditions.",
      "status": "Pending",
      "location": "Central Plaza",
      "upvotes": 8,
      "createdAt": "2025-08-18",
    },
  ];

  // Mock following issues data
  final List<Map<String, dynamic>> _followingIssues = [
    {
      "id": 4,
      "title": "Park Playground Equipment Repair",
      "description":
          "Several pieces of playground equipment need repair or replacement for child safety.",
      "status": "In Progress",
      "location": "Riverside Park",
      "upvotes": 45,
      "createdAt": "2025-08-12",
    },
    {
      "id": 5,
      "title": "Traffic Signal Malfunction",
      "description":
          "Traffic light stuck on red, causing significant delays during rush hour.",
      "status": "Resolved",
      "location": "Highway 101 & Elm Street",
      "upvotes": 67,
      "createdAt": "2025-08-08",
    },
  ];

  // Mock community badges data
  final List<Map<String, dynamic>> _badges = [
    {
      "id": 1,
      "name": "First Reporter",
      "description": "First to report an issue in your neighborhood",
      "icon": "flag",
      "type": "bronze",
      "earnedAt": "2025-03-15",
    },
    {
      "id": 2,
      "name": "Community Helper",
      "description": "Helped resolve 5+ community issues",
      "icon": "volunteer_activism",
      "type": "silver",
      "earnedAt": "2025-06-20",
    },
    {
      "id": 3,
      "name": "Verified Resident",
      "description": "Verified local resident with confirmed address",
      "icon": "verified",
      "type": "gold",
      "earnedAt": "2025-04-01",
    },
  ];

  // Mock settings data
  Map<String, dynamic> _settings = {
    "pushNotifications": true,
    "emailNotifications": false,
    "locationSharing": true,
    "theme": "light",
    "dataSharing": true,
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surfaceContainerLowest,
      body: SafeArea(
        child: _isLoading
            ? _buildLoadingState(context)
            : RefreshIndicator(
                onRefresh: _refreshProfile,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Column(
                    children: [
                      // Profile Header
                      ProfileHeaderWidget(
                        userProfile: _userProfile,
                        onProfilePhotoTap: _handleProfilePhotoTap,
                      ),
                      SizedBox(height: 3.h),

                      // Statistics Cards
                      StatisticsCardsWidget(
                        statistics: _statistics,
                      ),
                      SizedBox(height: 3.h),

                      // My Issues Section
                      MyIssuesSectionWidget(
                        reportedIssues: _reportedIssues,
                        followingIssues: _followingIssues,
                      ),
                      SizedBox(height: 3.h),

                      // Community Badges
                      CommunityBadgesWidget(
                        badges: _badges,
                      ),
                      SizedBox(height: 3.h),

                      // Settings Section
                      SettingsSectionWidget(
                        settings: _settings,
                        onSettingChanged: _handleSettingChanged,
                      ),
                      SizedBox(height: 10.h),
                    ],
                  ),
                ),
              ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(context),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/report-issue');
        },
        child: CustomIconWidget(
          iconName: 'add',
          color: colorScheme.onPrimary,
          size: 6.w,
        ),
      ),
    );
  }

  Widget _buildLoadingState(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            color: colorScheme.primary,
          ),
          SizedBox(height: 2.h),
          Text(
            'Loading your profile...',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigationBar(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: BottomNavigationBar(
          currentIndex: _currentBottomIndex,
          onTap: _handleBottomNavigation,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.transparent,
          selectedItemColor: colorScheme.primary,
          unselectedItemColor: colorScheme.onSurfaceVariant,
          elevation: 0,
          selectedLabelStyle: theme.textTheme.labelMedium?.copyWith(
            fontWeight: FontWeight.w500,
          ),
          unselectedLabelStyle: theme.textTheme.labelMedium,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.add_circle_outline),
              activeIcon: Icon(Icons.add_circle),
              label: 'Report',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.list_alt_outlined),
              activeIcon: Icon(Icons.list_alt),
              label: 'Issues',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _refreshProfile() async {
    setState(() {
      _isLoading = true;
    });

    // Simulate API call delay
    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      _isLoading = false;
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile updated successfully'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  void _handleProfilePhotoTap() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: EdgeInsets.all(4.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Change Profile Photo',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            SizedBox(height: 2.h),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'camera_alt',
                color: Theme.of(context).colorScheme.primary,
                size: 6.w,
              ),
              title: const Text('Take Photo'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                      content: Text('Camera functionality would open here')),
                );
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'photo_library',
                color: Theme.of(context).colorScheme.primary,
                size: 6.w,
              ),
              title: const Text('Choose from Gallery'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Gallery would open here')),
                );
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'delete',
                color: Theme.of(context).colorScheme.error,
                size: 6.w,
              ),
              title: Text(
                'Remove Photo',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.error,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Profile photo removed')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _handleSettingChanged(String key, dynamic value) {
    setState(() {
      _settings[key] = value;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
            '${key.replaceAll(RegExp(r'([A-Z])'), ' \$1').toLowerCase()} updated'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _handleBottomNavigation(int index) {
    setState(() {
      _currentBottomIndex = index;
    });

    switch (index) {
      case 0:
        Navigator.pushNamedAndRemoveUntil(
          context,
          '/community-feed',
          (route) => false,
        );
        break;
      case 1:
        Navigator.pushNamed(context, '/report-issue');
        break;
      case 2:
        Navigator.pushNamed(context, '/community-feed');
        break;
      case 3:
        // Already on profile page
        break;
    }
  }
}
