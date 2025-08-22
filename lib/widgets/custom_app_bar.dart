import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Custom AppBar widget for civic engagement application
/// Implements contextual navigation with location awareness and search functionality
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final AppBarVariant variant;
  final String? location;
  final bool showSearch;
  final bool showNotifications;
  final VoidCallback? onSearchPressed;
  final VoidCallback? onNotificationPressed;
  final List<Widget>? actions;
  final Widget? leading;
  final bool automaticallyImplyLeading;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double? elevation;

  const CustomAppBar({
    super.key,
    required this.title,
    this.variant = AppBarVariant.standard,
    this.location,
    this.showSearch = false,
    this.showNotifications = false,
    this.onSearchPressed,
    this.onNotificationPressed,
    this.actions,
    this.leading,
    this.automaticallyImplyLeading = true,
    this.backgroundColor,
    this.foregroundColor,
    this.elevation,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    switch (variant) {
      case AppBarVariant.standard:
        return _buildStandardAppBar(context, theme, colorScheme);
      case AppBarVariant.contextual:
        return _buildContextualAppBar(context, theme, colorScheme);
      case AppBarVariant.search:
        return _buildSearchAppBar(context, theme, colorScheme);
      case AppBarVariant.transparent:
        return _buildTransparentAppBar(context, theme, colorScheme);
    }
  }

  Widget _buildStandardAppBar(
      BuildContext context, ThemeData theme, ColorScheme colorScheme) {
    return AppBar(
      title: Text(
        title,
        style: GoogleFonts.roboto(
          fontSize: 20,
          fontWeight: FontWeight.w500,
          color: foregroundColor ?? colorScheme.onSurface,
        ),
      ),
      backgroundColor: backgroundColor ?? colorScheme.surface,
      foregroundColor: foregroundColor ?? colorScheme.onSurface,
      elevation: elevation ?? 0,
      surfaceTintColor: Colors.transparent,
      leading: leading,
      automaticallyImplyLeading: automaticallyImplyLeading,
      actions: _buildActions(context, colorScheme),
      centerTitle: false,
    );
  }

  Widget _buildContextualAppBar(
      BuildContext context, ThemeData theme, ColorScheme colorScheme) {
    return AppBar(
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: GoogleFonts.roboto(
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: foregroundColor ?? colorScheme.onSurface,
            ),
          ),
          if (location != null) ...[
            const SizedBox(height: 2),
            Row(
              children: [
                Icon(
                  Icons.location_on_outlined,
                  size: 14,
                  color: colorScheme.primary,
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    location!,
                    style: GoogleFonts.roboto(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: colorScheme.onSurfaceVariant,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
      backgroundColor: backgroundColor ?? colorScheme.surface,
      foregroundColor: foregroundColor ?? colorScheme.onSurface,
      elevation: elevation ?? 0,
      surfaceTintColor: Colors.transparent,
      leading: leading,
      automaticallyImplyLeading: automaticallyImplyLeading,
      actions: _buildActions(context, colorScheme),
      centerTitle: false,
      toolbarHeight: location != null ? 72 : 56,
    );
  }

  Widget _buildSearchAppBar(
      BuildContext context, ThemeData theme, ColorScheme colorScheme) {
    return AppBar(
      title: Container(
        height: 40,
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(20),
        ),
        child: TextField(
          decoration: InputDecoration(
            hintText: 'Search issues, locations...',
            hintStyle: GoogleFonts.roboto(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: colorScheme.onSurfaceVariant,
            ),
            prefixIcon: Icon(
              Icons.search,
              color: colorScheme.onSurfaceVariant,
              size: 20,
            ),
            border: InputBorder.none,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          ),
          style: GoogleFonts.roboto(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: colorScheme.onSurface,
          ),
        ),
      ),
      backgroundColor: backgroundColor ?? colorScheme.surface,
      foregroundColor: foregroundColor ?? colorScheme.onSurface,
      elevation: elevation ?? 0,
      surfaceTintColor: Colors.transparent,
      leading: leading,
      automaticallyImplyLeading: automaticallyImplyLeading,
      actions: _buildActions(context, colorScheme),
    );
  }

  Widget _buildTransparentAppBar(
      BuildContext context, ThemeData theme, ColorScheme colorScheme) {
    return AppBar(
      title: Text(
        title,
        style: GoogleFonts.roboto(
          fontSize: 20,
          fontWeight: FontWeight.w500,
          color: foregroundColor ?? Colors.white,
        ),
      ),
      backgroundColor: Colors.transparent,
      foregroundColor: foregroundColor ?? Colors.white,
      elevation: 0,
      leading: leading,
      automaticallyImplyLeading: automaticallyImplyLeading,
      actions: _buildActions(context, colorScheme),
      centerTitle: false,
    );
  }

  List<Widget>? _buildActions(BuildContext context, ColorScheme colorScheme) {
    final List<Widget> actionWidgets = [];

    if (showSearch) {
      actionWidgets.add(
        IconButton(
          onPressed: onSearchPressed ??
              () {
                // Default search navigation
                Navigator.pushNamed(context, '/community-feed');
              },
          icon: const Icon(Icons.search),
          tooltip: 'Search',
        ),
      );
    }

    if (showNotifications) {
      actionWidgets.add(
        IconButton(
          onPressed: onNotificationPressed ??
              () {
                // Show notifications bottom sheet or navigate
                _showNotificationsBottomSheet(context);
              },
          icon: Stack(
            children: [
              const Icon(Icons.notifications_outlined),
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: colorScheme.error,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 12,
                    minHeight: 12,
                  ),
                  child: Text(
                    '3',
                    style: GoogleFonts.roboto(
                      color: colorScheme.onError,
                      fontSize: 8,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
          tooltip: 'Notifications',
        ),
      );
    }

    if (actions != null) {
      actionWidgets.addAll(actions!);
    }

    return actionWidgets.isEmpty ? null : actionWidgets;
  }

  void _showNotificationsBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Notifications',
              style: GoogleFonts.roboto(
                fontSize: 20,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.check_circle, color: Colors.green),
              title: Text('Issue #1234 resolved'),
              subtitle: Text('Your pothole report has been fixed'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/issue-detail');
              },
            ),
            ListTile(
              leading: const Icon(Icons.comment, color: Colors.blue),
              title: Text('New comment on your report'),
              subtitle: Text('City official responded to issue #1235'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/issue-detail');
              },
            ),
            ListTile(
              leading: const Icon(Icons.warning, color: Colors.orange),
              title: Text('Issue needs more information'),
              subtitle: Text('Please provide additional details'),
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

  @override
  Size get preferredSize {
    if (variant == AppBarVariant.contextual && location != null) {
      return const Size.fromHeight(72);
    }
    return const Size.fromHeight(56);
  }
}

/// Enum defining different AppBar variants for civic engagement contexts
enum AppBarVariant {
  /// Standard app bar with title and actions
  standard,

  /// Contextual app bar with location information
  contextual,

  /// Search-focused app bar with integrated search field
  search,

  /// Transparent app bar for overlay scenarios
  transparent,
}
