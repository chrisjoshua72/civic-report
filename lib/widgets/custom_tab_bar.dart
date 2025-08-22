import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Custom Tab Bar widget for civic engagement application
/// Implements Material Design 3 tab navigation with civic-specific styling
class CustomTabBar extends StatelessWidget implements PreferredSizeWidget {
  final List<CustomTab> tabs;
  final TabController? controller;
  final Function(int)? onTap;
  final TabBarVariant variant;
  final bool isScrollable;
  final Color? backgroundColor;
  final Color? indicatorColor;
  final Color? labelColor;
  final Color? unselectedLabelColor;
  final EdgeInsetsGeometry? padding;

  const CustomTabBar({
    super.key,
    required this.tabs,
    this.controller,
    this.onTap,
    this.variant = TabBarVariant.standard,
    this.isScrollable = false,
    this.backgroundColor,
    this.indicatorColor,
    this.labelColor,
    this.unselectedLabelColor,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    switch (variant) {
      case TabBarVariant.standard:
        return _buildStandardTabBar(context, theme, colorScheme);
      case TabBarVariant.segmented:
        return _buildSegmentedTabBar(context, theme, colorScheme);
      case TabBarVariant.pills:
        return _buildPillsTabBar(context, theme, colorScheme);
      case TabBarVariant.underlined:
        return _buildUnderlinedTabBar(context, theme, colorScheme);
    }
  }

  Widget _buildStandardTabBar(
      BuildContext context, ThemeData theme, ColorScheme colorScheme) {
    return Container(
      color: backgroundColor ?? colorScheme.surface,
      padding: padding ?? EdgeInsets.zero,
      child: TabBar(
        controller: controller,
        onTap: onTap,
        isScrollable: isScrollable,
        labelColor: labelColor ?? colorScheme.primary,
        unselectedLabelColor:
            unselectedLabelColor ?? colorScheme.onSurfaceVariant,
        indicatorColor: indicatorColor ?? colorScheme.primary,
        indicatorWeight: 2.0,
        indicatorSize: TabBarIndicatorSize.label,
        labelStyle: GoogleFonts.roboto(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.1,
        ),
        unselectedLabelStyle: GoogleFonts.roboto(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          letterSpacing: 0.1,
        ),
        tabs: tabs
            .map((tab) => Tab(
                  text: tab.label,
                  icon: tab.icon,
                  iconMargin: tab.icon != null
                      ? const EdgeInsets.only(bottom: 4)
                      : EdgeInsets.zero,
                ))
            .toList(),
      ),
    );
  }

  Widget _buildSegmentedTabBar(
      BuildContext context, ThemeData theme, ColorScheme colorScheme) {
    return Container(
      margin: padding ?? const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
      ),
      child: TabBar(
        controller: controller,
        onTap: onTap,
        isScrollable: isScrollable,
        labelColor: labelColor ?? colorScheme.onPrimary,
        unselectedLabelColor:
            unselectedLabelColor ?? colorScheme.onSurfaceVariant,
        indicator: BoxDecoration(
          color: indicatorColor ?? colorScheme.primary,
          borderRadius: BorderRadius.circular(6),
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        indicatorPadding: const EdgeInsets.all(4),
        dividerColor: Colors.transparent,
        labelStyle: GoogleFonts.roboto(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.1,
        ),
        unselectedLabelStyle: GoogleFonts.roboto(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          letterSpacing: 0.1,
        ),
        tabs: tabs
            .map((tab) => Tab(
                  text: tab.label,
                  icon: tab.icon,
                  iconMargin: tab.icon != null
                      ? const EdgeInsets.only(bottom: 4)
                      : EdgeInsets.zero,
                ))
            .toList(),
      ),
    );
  }

  Widget _buildPillsTabBar(
      BuildContext context, ThemeData theme, ColorScheme colorScheme) {
    return Container(
      padding:
          padding ?? const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: tabs.asMap().entries.map((entry) {
            final index = entry.key;
            final tab = entry.value;
            final isSelected = controller?.index == index;

            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: GestureDetector(
                onTap: () {
                  controller?.animateTo(index);
                  onTap?.call(index);
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? (indicatorColor ?? colorScheme.primary)
                        : colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isSelected
                          ? (indicatorColor ?? colorScheme.primary)
                          : colorScheme.outline.withAlpha(51),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (tab.icon != null) ...[
                        Icon(
                          tab.icon!.icon,
                          size: 16,
                          color: isSelected
                              ? (labelColor ?? colorScheme.onPrimary)
                              : (unselectedLabelColor ??
                                  colorScheme.onSurfaceVariant),
                        ),
                        const SizedBox(width: 8),
                      ],
                      Text(
                        tab.label,
                        style: GoogleFonts.roboto(
                          fontSize: 14,
                          fontWeight:
                              isSelected ? FontWeight.w500 : FontWeight.w400,
                          color: isSelected
                              ? (labelColor ?? colorScheme.onPrimary)
                              : (unselectedLabelColor ??
                                  colorScheme.onSurfaceVariant),
                          letterSpacing: 0.1,
                        ),
                      ),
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

  Widget _buildUnderlinedTabBar(
      BuildContext context, ThemeData theme, ColorScheme colorScheme) {
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor ?? colorScheme.surface,
        border: Border(
          bottom: BorderSide(
            color: colorScheme.outline.withAlpha(51),
            width: 1,
          ),
        ),
      ),
      padding: padding ?? EdgeInsets.zero,
      child: TabBar(
        controller: controller,
        onTap: onTap,
        isScrollable: isScrollable,
        labelColor: labelColor ?? colorScheme.primary,
        unselectedLabelColor:
            unselectedLabelColor ?? colorScheme.onSurfaceVariant,
        indicatorColor: indicatorColor ?? colorScheme.primary,
        indicatorWeight: 3.0,
        indicatorSize: TabBarIndicatorSize.label,
        dividerColor: Colors.transparent,
        labelStyle: GoogleFonts.roboto(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.1,
        ),
        unselectedLabelStyle: GoogleFonts.roboto(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          letterSpacing: 0.1,
        ),
        tabs: tabs
            .map((tab) => Tab(
                  text: tab.label,
                  icon: tab.icon,
                  iconMargin: tab.icon != null
                      ? const EdgeInsets.only(bottom: 4)
                      : EdgeInsets.zero,
                ))
            .toList(),
      ),
    );
  }

  @override
  Size get preferredSize {
    switch (variant) {
      case TabBarVariant.segmented:
        return const Size.fromHeight(64);
      case TabBarVariant.pills:
        return const Size.fromHeight(56);
      case TabBarVariant.standard:
      case TabBarVariant.underlined:
        return const Size.fromHeight(48);
    }
  }

  /// Factory constructor for issue status tabs
  static CustomTabBar forIssueStatus({
    TabController? controller,
    Function(int)? onTap,
    TabBarVariant variant = TabBarVariant.segmented,
  }) {
    return CustomTabBar(
      controller: controller,
      onTap: onTap,
      variant: variant,
      tabs: [
        CustomTab(
          label: 'All',
          icon: const Icon(Icons.list_alt),
        ),
        CustomTab(
          label: 'Open',
          icon: const Icon(Icons.radio_button_unchecked),
        ),
        CustomTab(
          label: 'In Progress',
          icon: const Icon(Icons.pending),
        ),
        CustomTab(
          label: 'Resolved',
          icon: const Icon(Icons.check_circle),
        ),
      ],
    );
  }

  /// Factory constructor for issue category tabs
  static CustomTabBar forIssueCategories({
    TabController? controller,
    Function(int)? onTap,
    TabBarVariant variant = TabBarVariant.pills,
  }) {
    return CustomTabBar(
      controller: controller,
      onTap: onTap,
      variant: variant,
      isScrollable: true,
      tabs: [
        CustomTab(
          label: 'All',
          icon: const Icon(Icons.apps),
        ),
        CustomTab(
          label: 'Roads',
          icon: const Icon(Icons.help_outline),
        ),
        CustomTab(
          label: 'Utilities',
          icon: const Icon(Icons.electrical_services),
        ),
        CustomTab(
          label: 'Parks',
          icon: const Icon(Icons.park),
        ),
        CustomTab(
          label: 'Safety',
          icon: const Icon(Icons.security),
        ),
        CustomTab(
          label: 'Other',
          icon: const Icon(Icons.more_horiz),
        ),
      ],
    );
  }

  /// Factory constructor for profile tabs
  static CustomTabBar forProfile({
    TabController? controller,
    Function(int)? onTap,
    TabBarVariant variant = TabBarVariant.underlined,
  }) {
    return CustomTabBar(
      controller: controller,
      onTap: onTap,
      variant: variant,
      tabs: [
        CustomTab(
          label: 'My Issues',
          icon: const Icon(Icons.report_problem),
        ),
        CustomTab(
          label: 'Activity',
          icon: const Icon(Icons.timeline),
        ),
        CustomTab(
          label: 'Settings',
          icon: const Icon(Icons.settings),
        ),
      ],
    );
  }
}

/// Data class representing a custom tab
class CustomTab {
  final String label;
  final Icon? icon;
  final Widget? customWidget;

  const CustomTab({
    required this.label,
    this.icon,
    this.customWidget,
  });
}

/// Enum defining different Tab Bar variants for civic engagement contexts
enum TabBarVariant {
  /// Standard tab bar with underline indicator
  standard,

  /// Segmented control style with background indicator
  segmented,

  /// Pill-style tabs with rounded backgrounds
  pills,

  /// Underlined tabs with bottom border
  underlined,
}
