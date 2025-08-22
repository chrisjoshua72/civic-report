import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/category_filter_widget.dart';
import './widgets/empty_state_widget.dart';
import './widgets/feed_header_widget.dart';
import './widgets/issue_card_widget.dart';
import './widgets/loading_skeleton_widget.dart';

class CommunityFeed extends StatefulWidget {
  const CommunityFeed({super.key});

  @override
  State<CommunityFeed> createState() => _CommunityFeedState();
}

class _CommunityFeedState extends State<CommunityFeed>
    with TickerProviderStateMixin {
  int _currentBottomIndex = 0;
  String _selectedCategory = 'All';
  bool _isLoading = false;
  bool _isRefreshing = false;
  final ScrollController _scrollController = ScrollController();

  // Mock data for community issues
  final List<Map<String, dynamic>> _allIssues = [
    {
      "id": 1,
      "userName": "Sarah Johnson",
      "userAvatar":
          "https://images.unsplash.com/photo-1494790108755-2616b612b786?w=150&h=150&fit=crop&crop=face",
      "title": "Pothole on Main Street causing traffic issues",
      "description":
          "Large pothole has formed near the intersection of Main Street and Oak Avenue. It's causing vehicles to swerve and creating dangerous driving conditions, especially during rush hour.",
      "category": "Roads",
      "location": "Main Street & Oak Avenue, Downtown",
      "status": "Pending",
      "timestamp": DateTime.now().subtract(const Duration(hours: 2)),
      "upvotes": 24,
      "comments": 8,
      "images": [
        "https://images.unsplash.com/photo-1578662996442-48f60103fc96?w=400&h=300&fit=crop",
        "https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400&h=300&fit=crop"
      ],
    },
    {
      "id": 2,
      "userName": "Michael Rodriguez",
      "userAvatar":
          "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150&h=150&fit=crop&crop=face",
      "title": "Overflowing garbage bins in Central Park",
      "description":
          "The waste bins in Central Park have been overflowing for the past week. This is attracting pests and creating an unpleasant environment for families and joggers.",
      "category": "Sanitation",
      "location": "Central Park, Recreation Area",
      "status": "In Progress",
      "timestamp": DateTime.now().subtract(const Duration(hours: 5)),
      "upvotes": 18,
      "comments": 12,
      "images": [
        "https://images.unsplash.com/photo-1532996122724-e3c354a0b15b?w=400&h=300&fit=crop"
      ],
    },
    {
      "id": 3,
      "userName": "Emily Chen",
      "userAvatar":
          "https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=150&h=150&fit=crop&crop=face",
      "title": "Streetlight out on Elm Street",
      "description":
          "The streetlight at the corner of Elm Street and 2nd Avenue has been out for over a month. This area gets very dark at night and feels unsafe for pedestrians.",
      "category": "Streetlights",
      "location": "Elm Street & 2nd Avenue",
      "status": "Resolved",
      "timestamp": DateTime.now().subtract(const Duration(days: 1)),
      "upvotes": 31,
      "comments": 6,
      "images": [
        "https://images.unsplash.com/photo-1518709268805-4e9042af2176?w=400&h=300&fit=crop"
      ],
    },
    {
      "id": 4,
      "userName": "David Thompson",
      "userAvatar":
          "https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150&h=150&fit=crop&crop=face",
      "title": "Water main leak flooding sidewalk",
      "description":
          "There's a significant water leak from the main line that's flooding the sidewalk on Pine Street. The water has been running for days and is starting to damage nearby property foundations.",
      "category": "Water",
      "location": "Pine Street, Residential District",
      "status": "In Progress",
      "timestamp": DateTime.now().subtract(const Duration(hours: 8)),
      "upvotes": 42,
      "comments": 15,
      "images": [
        "https://images.unsplash.com/photo-1581833971358-2c8b550f87b3?w=400&h=300&fit=crop",
        "https://images.unsplash.com/photo-1574263867128-a3d5c1b1deae?w=400&h=300&fit=crop"
      ],
    },
    {
      "id": 5,
      "userName": "Lisa Martinez",
      "userAvatar":
          "https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=150&h=150&fit=crop&crop=face",
      "title": "Power outage affecting entire block",
      "description":
          "The entire 400 block of Maple Avenue has been without power since yesterday evening. Multiple households are affected and we haven't received any updates from the utility company.",
      "category": "Electricity",
      "location": "400 Block Maple Avenue",
      "status": "Pending",
      "timestamp": DateTime.now().subtract(const Duration(hours: 16)),
      "upvotes": 67,
      "comments": 23,
      "images": [
        "https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400&h=300&fit=crop"
      ],
    },
  ];

  final List<Map<String, dynamic>> _categories = [
    {"name": "All", "icon": "apps", "count": 5},
    {"name": "Roads", "icon": "road", "count": 1},
    {"name": "Sanitation", "icon": "delete", "count": 1},
    {"name": "Electricity", "icon": "electrical_services", "count": 1},
    {"name": "Water", "icon": "water_drop", "count": 1},
    {"name": "Streetlights", "icon": "lightbulb", "count": 1},
  ];

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _loadInitialData();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      _loadMoreData();
    }
  }

  Future<void> _loadInitialData() async {
    setState(() {
      _isLoading = true;
    });

    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      _isLoading = false;
    });
  }

  Future<void> _loadMoreData() async {
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
    });

    // Simulate loading more data
    await Future.delayed(const Duration(milliseconds: 500));

    setState(() {
      _isLoading = false;
    });
  }

  Future<void> _refreshFeed() async {
    setState(() {
      _isRefreshing = true;
    });

    // Simulate refresh
    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      _isRefreshing = false;
    });
  }

  List<Map<String, dynamic>> get _filteredIssues {
    if (_selectedCategory == 'All') {
      return _allIssues;
    }
    return _allIssues
        .where((issue) => (issue["category"] as String) == _selectedCategory)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: Column(
        children: [
          FeedHeaderWidget(
            location: "Downtown Springfield",
            notificationCount: 3,
            onNotificationTap: _showNotifications,
            onSearchTap: _openSearch,
            onLocationTap: _selectLocation,
          ),
          CategoryFilterWidget(
            categories: _categories,
            selectedCategory: _selectedCategory,
            onCategorySelected: _onCategorySelected,
          ),
          Expanded(
            child: _buildFeedContent(),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
      floatingActionButton: _buildFloatingActionButton(),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  Widget _buildFeedContent() {
    if (_isLoading && _filteredIssues.isEmpty) {
      return const LoadingSkeletonWidget();
    }

    if (_filteredIssues.isEmpty) {
      return EmptyStateWidget(
        onReportIssue: _navigateToReportIssue,
      );
    }

    return RefreshIndicator(
      onRefresh: _refreshFeed,
      child: ListView.builder(
        controller: _scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: _filteredIssues.length + (_isLoading ? 1 : 0),
        itemBuilder: (context, index) {
          if (index >= _filteredIssues.length) {
            return Container(
              padding: EdgeInsets.all(4.w),
              child: const Center(
                child: CircularProgressIndicator(),
              ),
            );
          }

          final issue = _filteredIssues[index];
          return IssueCardWidget(
            issue: issue,
            onUpvote: () => _handleUpvote(issue["id"] as int),
            onComment: () => _handleComment(issue["id"] as int),
            onShare: () => _handleShare(issue["id"] as int),
            onTap: () => _navigateToIssueDetail(issue["id"] as int),
          );
        },
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    final colorScheme = Theme.of(context).colorScheme;

    return BottomNavigationBar(
      currentIndex: _currentBottomIndex,
      onTap: _onBottomNavTap,
      type: BottomNavigationBarType.fixed,
      backgroundColor: colorScheme.surface,
      selectedItemColor: colorScheme.primary,
      unselectedItemColor: colorScheme.onSurfaceVariant,
      elevation: 8,
      items: [
        BottomNavigationBarItem(
          icon: CustomIconWidget(
            iconName: 'home_outlined',
            color: _currentBottomIndex == 0
                ? colorScheme.primary
                : colorScheme.onSurfaceVariant,
            size: 24,
          ),
          activeIcon: CustomIconWidget(
            iconName: 'home',
            color: colorScheme.primary,
            size: 24,
          ),
          label: 'Feed',
        ),
        BottomNavigationBarItem(
          icon: CustomIconWidget(
            iconName: 'add_circle_outline',
            color: _currentBottomIndex == 1
                ? colorScheme.primary
                : colorScheme.onSurfaceVariant,
            size: 24,
          ),
          activeIcon: CustomIconWidget(
            iconName: 'add_circle',
            color: colorScheme.primary,
            size: 24,
          ),
          label: 'Report',
        ),
        BottomNavigationBarItem(
          icon: CustomIconWidget(
            iconName: 'list_alt_outlined',
            color: _currentBottomIndex == 2
                ? colorScheme.primary
                : colorScheme.onSurfaceVariant,
            size: 24,
          ),
          activeIcon: CustomIconWidget(
            iconName: 'list_alt',
            color: colorScheme.primary,
            size: 24,
          ),
          label: 'My Issues',
        ),
        BottomNavigationBarItem(
          icon: CustomIconWidget(
            iconName: 'person_outline',
            color: _currentBottomIndex == 3
                ? colorScheme.primary
                : colorScheme.onSurfaceVariant,
            size: 24,
          ),
          activeIcon: CustomIconWidget(
            iconName: 'person',
            color: colorScheme.primary,
            size: 24,
          ),
          label: 'Profile',
        ),
      ],
    );
  }

  Widget _buildFloatingActionButton() {
    final colorScheme = Theme.of(context).colorScheme;

    return FloatingActionButton(
      onPressed: _navigateToReportIssue,
      backgroundColor: colorScheme.primary,
      foregroundColor: colorScheme.onPrimary,
      elevation: 6,
      child: CustomIconWidget(
        iconName: 'camera_alt',
        color: colorScheme.onPrimary,
        size: 24,
      ),
    );
  }

  void _onBottomNavTap(int index) {
    setState(() {
      _currentBottomIndex = index;
    });

    switch (index) {
      case 0:
        // Already on feed
        break;
      case 1:
        _navigateToReportIssue();
        break;
      case 2:
        // Navigate to user's issues (using community feed for now)
        break;
      case 3:
        Navigator.pushNamed(context, '/user-profile');
        break;
    }
  }

  void _onCategorySelected(String category) {
    setState(() {
      _selectedCategory = category;
    });
  }

  void _handleUpvote(int issueId) {
    // Find and update the issue
    final issueIndex = _allIssues.indexWhere((issue) => issue["id"] == issueId);
    if (issueIndex != -1) {
      setState(() {
        _allIssues[issueIndex]["upvotes"] =
            (_allIssues[issueIndex]["upvotes"] as int) + 1;
      });
    }

    // Show haptic feedback
    // HapticFeedback.lightImpact(); // Uncomment when haptic feedback is needed
  }

  void _handleComment(int issueId) {
    Navigator.pushNamed(context, '/issue-detail');
  }

  void _handleShare(int issueId) {
    // Implement share functionality
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Share functionality coming soon!'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _navigateToIssueDetail(int issueId) {
    Navigator.pushNamed(context, '/issue-detail');
  }

  void _navigateToReportIssue() {
    Navigator.pushNamed(context, '/report-issue');
  }

  void _showNotifications() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: EdgeInsets.all(4.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Notifications',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            SizedBox(height: 2.h),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'check_circle',
                color: Colors.green,
                size: 24,
              ),
              title: const Text('Issue #1234 resolved'),
              subtitle: const Text('Your pothole report has been fixed'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/issue-detail');
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'comment',
                color: Colors.blue,
                size: 24,
              ),
              title: const Text('New comment on your report'),
              subtitle: const Text('City official responded to issue #1235'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/issue-detail');
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'warning',
                color: Colors.orange,
                size: 24,
              ),
              title: const Text('Issue needs more information'),
              subtitle: const Text('Please provide additional details'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/issue-detail');
              },
            ),
          ],
        ),
      ),
    );
  }

  void _openSearch() {
    showSearch(
      context: context,
      delegate: IssueSearchDelegate(_allIssues),
    );
  }

  void _selectLocation() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: EdgeInsets.all(4.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Select Location',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            SizedBox(height: 2.h),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'location_on',
                color: Theme.of(context).colorScheme.primary,
                size: 24,
              ),
              title: const Text('Downtown Springfield'),
              subtitle: const Text('Current location'),
              trailing: CustomIconWidget(
                iconName: 'check',
                color: Theme.of(context).colorScheme.primary,
                size: 20,
              ),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'location_on',
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                size: 24,
              ),
              title: const Text('Riverside District'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'location_on',
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                size: 24,
              ),
              title: const Text('Industrial Area'),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}

class IssueSearchDelegate extends SearchDelegate<String> {
  final List<Map<String, dynamic>> issues;

  IssueSearchDelegate(this.issues);

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        icon: CustomIconWidget(
          iconName: 'clear',
          color: Theme.of(context).colorScheme.onSurfaceVariant,
          size: 24,
        ),
        onPressed: () {
          query = '';
        },
      ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: CustomIconWidget(
        iconName: 'arrow_back',
        color: Theme.of(context).colorScheme.onSurfaceVariant,
        size: 24,
      ),
      onPressed: () {
        close(context, '');
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return _buildSearchResults(context);
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return _buildSearchResults(context);
  }

  Widget _buildSearchResults(BuildContext context) {
    final filteredIssues = issues.where((issue) {
      final title = (issue["title"] as String).toLowerCase();
      final description = (issue["description"] as String).toLowerCase();
      final category = (issue["category"] as String).toLowerCase();
      final location = (issue["location"] as String).toLowerCase();
      final searchQuery = query.toLowerCase();

      return title.contains(searchQuery) ||
          description.contains(searchQuery) ||
          category.contains(searchQuery) ||
          location.contains(searchQuery);
    }).toList();

    if (filteredIssues.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomIconWidget(
              iconName: 'search_off',
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              size: 48,
            ),
            SizedBox(height: 2.h),
            Text(
              'No issues found',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            SizedBox(height: 1.h),
            Text(
              'Try searching with different keywords',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: filteredIssues.length,
      itemBuilder: (context, index) {
        final issue = filteredIssues[index];
        return IssueCardWidget(
          issue: issue,
          onTap: () {
            close(context, '');
            Navigator.pushNamed(context, '/issue-detail');
          },
        );
      },
    );
  }
}
