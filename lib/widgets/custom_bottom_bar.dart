import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Custom Bottom Navigation Bar for civic engagement application
/// Implements adaptive navigation with Material Design 3 principles
class CustomBottomBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  final BottomBarVariant variant;
  final bool showLabels;
  final Color? backgroundColor;
  final Color? selectedItemColor;
  final Color? unselectedItemColor;

  const CustomBottomBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.variant = BottomBarVariant.standard,
    this.showLabels = true,
    this.backgroundColor,
    this.selectedItemColor,
    this.unselectedItemColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    switch (variant) {
      case BottomBarVariant.standard:
        return _buildStandardBottomBar(context, theme, colorScheme);
      case BottomBarVariant.floating:
        return _buildFloatingBottomBar(context, theme, colorScheme);
      case BottomBarVariant.minimal:
        return _buildMinimalBottomBar(context, theme, colorScheme);
    }
  }

  Widget _buildStandardBottomBar(
      BuildContext context, ThemeData theme, ColorScheme colorScheme) {
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor ?? colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withAlpha(26),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: (index) => _handleNavigation(context, index),
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.transparent,
          selectedItemColor: selectedItemColor ?? colorScheme.primary,
          unselectedItemColor:
              unselectedItemColor ?? colorScheme.onSurfaceVariant,
          elevation: 0,
          showSelectedLabels: showLabels,
          showUnselectedLabels: showLabels,
          selectedLabelStyle: GoogleFonts.roboto(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.5,
          ),
          unselectedLabelStyle: GoogleFonts.roboto(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            letterSpacing: 0.5,
          ),
          items: _getNavigationItems(colorScheme),
        ),
      ),
    );
  }

  Widget _buildFloatingBottomBar(
      BuildContext context, ThemeData theme, ColorScheme colorScheme) {
    return Container(
      margin: const EdgeInsets.all(16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Container(
          decoration: BoxDecoration(
            color: backgroundColor ?? colorScheme.surface,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: colorScheme.shadow.withAlpha(38),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: SafeArea(
            child: BottomNavigationBar(
              currentIndex: currentIndex,
              onTap: (index) => _handleNavigation(context, index),
              type: BottomNavigationBarType.fixed,
              backgroundColor: Colors.transparent,
              selectedItemColor: selectedItemColor ?? colorScheme.primary,
              unselectedItemColor:
                  unselectedItemColor ?? colorScheme.onSurfaceVariant,
              elevation: 0,
              showSelectedLabels: showLabels,
              showUnselectedLabels: showLabels,
              selectedLabelStyle: GoogleFonts.roboto(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.5,
              ),
              unselectedLabelStyle: GoogleFonts.roboto(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                letterSpacing: 0.5,
              ),
              items: _getNavigationItems(colorScheme),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMinimalBottomBar(
      BuildContext context, ThemeData theme, ColorScheme colorScheme) {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        color: backgroundColor ?? colorScheme.surface,
        border: Border(
          top: BorderSide(
            color: colorScheme.outline.withAlpha(51),
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children:
              _getNavigationItems(colorScheme).asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            final isSelected = currentIndex == index;

            return Expanded(
              child: InkWell(
                onTap: () => _handleNavigation(context, index),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      isSelected
                          ? item.activeIcon ?? item.icon
                          : item.icon,
                      if (showLabels) ...[
                        const SizedBox(height: 4),
                        Text(
                          item.label ?? '',
                          style: GoogleFonts.roboto(
                            fontSize: 10,
                            fontWeight:
                                isSelected ? FontWeight.w500 : FontWeight.w400,
                            color: isSelected
                                ? (selectedItemColor ?? colorScheme.primary)
                                : (unselectedItemColor ??
                                    colorScheme.onSurfaceVariant),
                            letterSpacing: 0.5,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  List<BottomNavigationBarItem> _getNavigationItems(ColorScheme colorScheme) {
    return [
      BottomNavigationBarItem(
        icon: const Icon(Icons.home_outlined),
        activeIcon: const Icon(Icons.home),
        label: 'Home',
        tooltip: 'Community Feed',
      ),
      BottomNavigationBarItem(
        icon: const Icon(Icons.add_circle_outline),
        activeIcon: const Icon(Icons.add_circle),
        label: 'Report',
        tooltip: 'Report Issue',
      ),
      BottomNavigationBarItem(
        icon: const Icon(Icons.list_alt_outlined),
        activeIcon: const Icon(Icons.list_alt),
        label: 'Issues',
        tooltip: 'My Issues',
      ),
      BottomNavigationBarItem(
        icon: const Icon(Icons.person_outline),
        activeIcon: const Icon(Icons.person),
        label: 'Profile',
        tooltip: 'User Profile',
      ),
    ];
  }

  void _handleNavigation(BuildContext context, int index) {
    // Call the provided onTap callback
    onTap(index);

    // Handle navigation based on index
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
        // Navigate to issues list (using community feed for now)
        Navigator.pushNamed(context, '/community-feed');
        break;
      case 3:
        Navigator.pushNamed(context, '/user-profile');
        break;
    }
  }
}

/// Enum defining different Bottom Bar variants for civic engagement contexts
enum BottomBarVariant {
  /// Standard bottom navigation bar with elevation
  standard,

  /// Floating bottom navigation bar with rounded corners
  floating,

  /// Minimal bottom navigation bar with simple border
  minimal,
}