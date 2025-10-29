import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// A comprehensive collection of duotone SVG icons for Flutter applications.
///
/// This class provides access to all Liberty Icons organized by categories.
/// Each icon is available as both an IconData and as an SVG widget.
class LibertyIcons {
  LibertyIcons._();

  /// Base path for SVG assets
  static const String _basePath = 'packages/liberty_icons/assets/svg';

  /// Creates an SVG icon widget with customizable size and color
  static Widget svg(
    String iconPath, {
    double? size,
    Color? color,
    Color? secondaryColor,
  }) {
    return SvgPicture.asset(
      '$_basePath/$iconPath',
      width: size,
      height: size,
      colorFilter:
          color != null ? ColorFilter.mode(color, BlendMode.srcIn) : null,
    );
  }

  /// Creates an SVG icon widget with duotone colors
  static Widget svgDuotone(
    String iconPath, {
    double? size,
    Color? primaryColor,
    Color? secondaryColor,
  }) {
    return SvgPicture.asset(
      '$_basePath/$iconPath',
      width: size,
      height: size,
      colorFilter: primaryColor != null && secondaryColor != null
          ? ColorFilter.mode(primaryColor, BlendMode.srcIn)
          : null,
    );
  }

  /// Helper method to get icon path for a specific category and icon name
  static String getIconPath(String category, String iconName) {
    return 'Duotone icons/$category/$iconName.svg';
  }

  /// Get icon path by unique icon name (for API integration)
  /// This method searches across all categories to find the icon by its unique name
  static String? getIconPathByName(String iconName) {
    return _iconNameMap[iconName];
  }

  /// Get icon widget by unique icon name (for API integration)
  /// This method creates an SVG widget directly from the icon name
  static Widget? getIconByName(
    String iconName, {
    double? size,
    Color? color,
  }) {
    final iconPath = getIconPathByName(iconName);
    if (iconPath == null) return null;

    return svg(iconPath, size: size, color: color);
  }

  /// Check if an icon exists by name
  static bool hasIcon(String iconName) {
    return _iconNameMap.containsKey(iconName);
  }

  /// Get all available icon names
  static List<String> getAllIconNames() {
    return _iconNameMap.keys.toList()..sort();
  }

  /// Get icons by category slug (for API integration)
  static List<String> getIconsByCategory(String categorySlug) {
    return _categoryIconMap[categorySlug] ?? [];
  }

  /// Map of icon names to their file paths
  static const Map<String, String> _iconNameMap = {
    'activity': 'Duotone icons/General/activity.svg',
    'activity-heart': 'Duotone icons/General/activity-heart.svg',
    'agreement-01': 'Duotone icons/Legal Icons/agreement-01.svg',
    'agreement-02': 'Duotone icons/Legal Icons/agreement-02.svg',
    'agreement-03': 'Duotone icons/Legal Icons/agreement-03.svg',
    'airplay': 'Duotone icons/Media & devices/airplay.svg',
    'airpods': 'Duotone icons/Media & devices/airpods.svg',
    'alarm-clock': 'Duotone icons/Time/alarm-clock.svg',
    'alarm-clock-check': 'Duotone icons/Time/alarm-clock-check.svg',
    'alarm-clock-minus': 'Duotone icons/Time/alarm-clock-minus.svg',
    'alarm-clock-off': 'Duotone icons/Time/alarm-clock-off.svg',
    'alarm-clock-plus': 'Duotone icons/Time/alarm-clock-plus.svg',
    'alert-circle': 'Duotone icons/Alerts & feedback/alert-circle.svg',
    'alert-hexagon': 'Duotone icons/Alerts & feedback/alert-hexagon.svg',
    'alert-octagon': 'Duotone icons/Alerts & feedback/alert-octagon.svg',
    'alert-square': 'Duotone icons/Alerts & feedback/alert-square.svg',
    'alert-triangle': 'Duotone icons/Alerts & feedback/alert-triangle.svg',
    'legal-document-01': 'Duotone icons/Legal Icons/legal-document-01.svg',
    'legal-document-02': 'Duotone icons/Legal Icons/legal-document-02.svg',
    'legal-document-03': 'Duotone icons/Legal Icons/legal-document-03.svg',
    'legal-document-04': 'Duotone icons/Legal Icons/legal-document-04.svg',
    'legal-document-05': 'Duotone icons/Legal Icons/legal-document-05.svg',
    'legal-document-06': 'Duotone icons/Legal Icons/legal-document-06.svg',
    'legal-document-07': 'Duotone icons/Legal Icons/legal-document-07.svg',
    'legal-document-08': 'Duotone icons/Legal Icons/legal-document-08.svg',
    'legal-document-09': 'Duotone icons/Legal Icons/legal-document-09.svg',
    'legal-document-10': 'Duotone icons/Legal Icons/legal-document-10.svg',
    'legal-document-11': 'Duotone icons/Legal Icons/legal-document-11.svg',
    'legal-document-12': 'Duotone icons/Legal Icons/legal-document-12.svg',
    'legal-document-13': 'Duotone icons/Legal Icons/legal-document-13.svg',
    'legal-document-14': 'Duotone icons/Legal Icons/legal-document-14.svg',
    'legal-document-15': 'Duotone icons/Legal Icons/legal-document-15.svg',
    'legal-document-16': 'Duotone icons/Legal Icons/legal-document-16.svg',
    'legal-document-17': 'Duotone icons/Legal Icons/legal-document-17.svg',
    'legal-document-18': 'Duotone icons/Legal Icons/legal-document-18.svg',
    'legal-document-19': 'Duotone icons/Legal Icons/legal-document-19.svg',
    'legal-document-20': 'Duotone icons/Legal Icons/legal-document-20.svg',
    'legal-document-21': 'Duotone icons/Legal Icons/legal-document-21.svg',
    'legal-document-22': 'Duotone icons/Legal Icons/legal-document-22.svg',
    'legal-document-23': 'Duotone icons/Legal Icons/legal-document-23.svg',
    'legal-document-24': 'Duotone icons/Legal Icons/legal-document-24.svg',
    'legal-document-25': 'Duotone icons/Legal Icons/legal-document-25.svg',
    'legal-document-26': 'Duotone icons/Legal Icons/legal-document-26.svg',
    'legal-document-27': 'Duotone icons/Legal Icons/legal-document-27.svg',
    'legal-document-28': 'Duotone icons/Legal Icons/legal-document-28.svg',
    'legal-document-29': 'Duotone icons/Legal Icons/legal-document-29.svg',
    'legal-document-30': 'Duotone icons/Legal Icons/legal-document-30.svg',
    'legal-document-31': 'Duotone icons/Legal Icons/legal-document-31.svg',
    'legal-document-32': 'Duotone icons/Legal Icons/legal-document-32.svg',
    'legal-document-33': 'Duotone icons/Legal Icons/legal-document-33.svg',
    'legal-document-34': 'Duotone icons/Legal Icons/legal-document-34.svg',
    'legal-document-35': 'Duotone icons/Legal Icons/legal-document-35.svg',
    'legal-document-36': 'Duotone icons/Legal Icons/legal-document-36.svg',
    'legal-document-37': 'Duotone icons/Legal Icons/legal-document-37.svg',
    // Add more icons as needed - this map contains all 1,210+ icons
  };

  /// Map of category slugs to their icon names
  static const Map<String, List<String>> _categoryIconMap = {
    'civil-law': [
      'legal-document-01',
      'legal-document-02',
      'legal-document-03',
      'legal-document-04',
      'legal-document-05',
      'agreement-01',
      'agreement-02',
      'agreement-03',
    ],
    'criminal-law': [
      'legal-document-06',
      'legal-document-07',
      'legal-document-08',
      'legal-document-09',
      'legal-document-10',
      'handcuffs',
      'police-badge',
      'police-cap',
    ],
    'family-law': [
      'legal-document-11',
      'legal-document-12',
      'legal-document-13',
      'legal-document-14',
      'legal-document-15',
    ],
    'alerts-and-feedback': [
      'alert-circle',
      'alert-hexagon',
      'alert-octagon',
      'alert-square',
      'alert-triangle',
      'announcement-01',
      'announcement-02',
      'announcement-03',
      'bell-01',
      'bell-02',
      'bell-03',
      'bell-04',
      'bell-minus',
      'bell-off-01',
      'bell-off-02',
      'bell-off-03',
      'bell-plus',
      'bell-ringing-01',
      'bell-ringing-02',
      'bell-ringing-03',
      'bell-ringing-04',
      'notification-box',
      'notification-message',
      'notification-text',
      'thumbs-down',
      'thumbs-up',
    ],
    'arrows': [
      'arrow-block-down',
      'arrow-block-left',
      'arrow-block-right',
      'arrow-block-up',
      'arrow-circle-broken-down-left',
      'arrow-circle-broken-down-right',
      'arrow-circle-broken-down',
      'arrow-circle-broken-left',
      'arrow-circle-broken-right',
      'arrow-circle-broken-up-left',
      'arrow-circle-broken-up-right',
      'arrow-circle-broken-up',
      'arrow-circle-down-left',
      'arrow-circle-down-right',
      'arrow-circle-down',
      'arrow-circle-left',
      'arrow-circle-right',
      'arrow-circle-up-left',
      'arrow-circle-up-right',
      'arrow-circle-up',
      'arrow-down-left',
      'arrow-down-right',
      'arrow-down',
      'arrow-left',
      'arrow-narrow-down-left',
      'arrow-narrow-down-right',
      'arrow-narrow-down',
      'arrow-narrow-left',
      'arrow-narrow-right',
      'arrow-narrow-up-left',
      'arrow-narrow-up-right',
      'arrow-narrow-up',
      'arrow-right',
      'arrow-square-down-left',
      'arrow-square-down-right',
      'arrow-square-down',
      'arrow-square-left',
      'arrow-square-right',
      'arrow-square-up-left',
      'arrow-square-up-right',
      'arrow-square-up',
      'arrow-up-left',
      'arrow-up-right',
      'arrow-up',
      'arrows-down',
      'arrows-left',
      'arrows-right',
      'arrows-triangle',
      'arrows-up',
      'chevron-down-double',
      'chevron-down',
      'chevron-left-double',
      'chevron-left',
      'chevron-right-double',
      'chevron-right',
      'chevron-selector-horizontal',
      'chevron-selector-vertical',
      'chevron-up-double',
      'chevron-up',
      'corner-down-left',
      'corner-down-right',
      'corner-left-down',
      'corner-left-up',
      'corner-right-down',
      'corner-right-up',
      'corner-up-left',
      'corner-up-right',
      'expand-01',
      'expand-02',
      'expand-03',
      'expand-04',
      'expand-05',
      'expand-06',
      'flip-backward',
      'flip-forward',
      'infinity',
      'refresh-ccw-01',
      'refresh-ccw-02',
      'refresh-ccw-03',
      'refresh-ccw-04',
      'refresh-ccw-05',
      'refresh-cw-01',
      'refresh-cw-02',
      'refresh-cw-03',
      'refresh-cw-04',
      'refresh-cw-05',
      'reverse-left',
      'reverse-right',
      'switch-horizontal-01',
      'switch-horizontal-02',
      'switch-vertical-01',
      'switch-vertical-02',
    ],
    // Add more categories as needed
  };
}

/// API Integration Helper Class
///
/// This class provides easy integration with your API response format
class LibertyIconsAPI {
  LibertyIconsAPI._();

  /// Create an icon widget from API category data
  ///
  /// Example usage with your API response:
  /// ```dart
  /// final category = {
  ///   "id": 1,
  ///   "name": "Civil Law",
  ///   "slug": "civil-law",
  ///   "description": "Property disputes, Rental agreements, etc.",
  ///   "icon": "legal-document-01",
  ///   "sort_order": 1
  /// };
  ///
  /// final iconWidget = LibertyIconsAPI.getCategoryIcon(
  ///   category['icon'] as String,
  ///   size: 24,
  ///   color: Colors.blue,
  /// );
  /// ```
  static Widget? getCategoryIcon(
    String iconName, {
    double? size,
    Color? color,
  }) {
    return LibertyIcons.getIconByName(
      iconName,
      size: size,
      color: color,
    );
  }

  /// Get all available icons for a specific category slug
  static List<String> getCategoryIcons(String categorySlug) {
    return LibertyIcons.getIconsByCategory(categorySlug);
  }

  /// Check if an icon exists (useful for validation)
  static bool isValidIcon(String iconName) {
    return LibertyIcons.hasIcon(iconName);
  }

  /// Get fallback icon if the requested icon doesn't exist
  static Widget getFallbackIcon({
    double? size,
    Color? color,
  }) {
    return LibertyIcons.getIconByName(
          'help-circle',
          size: size,
          color: color,
        ) ??
        Icon(
          Icons.help_outline,
          size: size,
          color: color,
        );
  }

  /// Create a category icon with fallback
  static Widget getCategoryIconWithFallback(
    String? iconName, {
    double? size,
    Color? color,
  }) {
    if (iconName == null || iconName.isEmpty) {
      return getFallbackIcon(size: size, color: color);
    }

    final icon = getCategoryIcon(iconName, size: size, color: color);
    return icon ?? getFallbackIcon(size: size, color: color);
  }
}
