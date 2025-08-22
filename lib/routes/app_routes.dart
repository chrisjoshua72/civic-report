import 'package:flutter/material.dart';
import '../presentation/report_issue/report_issue.dart';
import '../presentation/splash_screen/splash_screen.dart';
import '../presentation/user_profile/user_profile.dart';
import '../presentation/login_screen/login_screen.dart';
import '../presentation/issue_detail/issue_detail.dart';
import '../presentation/community_feed/community_feed.dart';

class AppRoutes {
  // TODO: Add your routes here
  static const String initial = '/';
  static const String reportIssue = '/report-issue';
  static const String splash = '/splash-screen';
  static const String userProfile = '/user-profile';
  static const String login = '/login-screen';
  static const String issueDetail = '/issue-detail';
  static const String communityFeed = '/community-feed';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const SplashScreen(),
    reportIssue: (context) => const ReportIssue(),
    splash: (context) => const SplashScreen(),
    userProfile: (context) => const UserProfile(),
    login: (context) => const LoginScreen(),
    issueDetail: (context) => const IssueDetail(),
    communityFeed: (context) => const CommunityFeed(),
    // TODO: Add your other routes here
  };
}
