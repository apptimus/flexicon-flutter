import 'package:flutter/material.dart';
import '../liberty_icons.dart';

/// Alerts & Feedback Icons
///
/// A collection of icons for alerts, notifications, and user feedback.
class AlertsFeedbackIcons {
  AlertsFeedbackIcons._();

  // Alert Icons
  static const String alertCircle =
      'Duotone icons/Alerts & feedback/alert-circle.svg';
  static const String alertHexagon =
      'Duotone icons/Alerts & feedback/alert-hexagon.svg';
  static const String alertOctagon =
      'Duotone icons/Alerts & feedback/alert-octagon.svg';
  static const String alertSquare =
      'Duotone icons/Alerts & feedback/alert-square.svg';
  static const String alertTriangle =
      'Duotone icons/Alerts & feedback/alert-triangle.svg';

  // Announcement Icons
  static const String announcement01 =
      'Duotone icons/Alerts & feedback/announcement-01.svg';
  static const String announcement02 =
      'Duotone icons/Alerts & feedback/announcement-02.svg';
  static const String announcement03 =
      'Duotone icons/Alerts & feedback/announcement-03.svg';

  // Bell Icons
  static const String bell01 = 'Duotone icons/Alerts & feedback/bell-01.svg';
  static const String bell02 = 'Duotone icons/Alerts & feedback/bell-02.svg';
  static const String bell03 = 'Duotone icons/Alerts & feedback/bell-03.svg';
  static const String bell04 = 'Duotone icons/Alerts & feedback/bell-04.svg';
  static const String bellMinus =
      'Duotone icons/Alerts & feedback/bell-minus.svg';
  static const String bellOff01 =
      'Duotone icons/Alerts & feedback/bell-off-01.svg';
  static const String bellOff02 =
      'Duotone icons/Alerts & feedback/bell-off-02.svg';
  static const String bellOff03 =
      'Duotone icons/Alerts & feedback/bell-off-03.svg';
  static const String bellPlus =
      'Duotone icons/Alerts & feedback/bell-plus.svg';
  static const String bellRinging01 =
      'Duotone icons/Alerts & feedback/bell-ringing-01.svg';
  static const String bellRinging02 =
      'Duotone icons/Alerts & feedback/bell-ringing-02.svg';
  static const String bellRinging03 =
      'Duotone icons/Alerts & feedback/bell-ringing-03.svg';
  static const String bellRinging04 =
      'Duotone icons/Alerts & feedback/bell-ringing-04.svg';

  // Notification Icons
  static const String notificationBox =
      'Duotone icons/Alerts & feedback/notification-box.svg';
  static const String notificationMessage =
      'Duotone icons/Alerts & feedback/notification-message.svg';
  static const String notificationText =
      'Duotone icons/Alerts & feedback/notification-text.svg';

  // Feedback Icons
  static const String thumbsDown =
      'Duotone icons/Alerts & feedback/thumbs-down.svg';
  static const String thumbsUp =
      'Duotone icons/Alerts & feedback/thumbs-up.svg';

  /// Helper methods to create SVG widgets
  static Widget alertCircleIcon({double? size, Color? color}) =>
      LibertyIcons.svg(alertCircle, size: size, color: color);

  static Widget alertTriangleIcon({double? size, Color? color}) =>
      LibertyIcons.svg(alertTriangle, size: size, color: color);

  static Widget bellIcon({double? size, Color? color}) =>
      LibertyIcons.svg(bell01, size: size, color: color);

  static Widget notificationIcon({double? size, Color? color}) =>
      LibertyIcons.svg(notificationBox, size: size, color: color);

  static Widget thumbsUpIcon({double? size, Color? color}) =>
      LibertyIcons.svg(thumbsUp, size: size, color: color);

  static Widget thumbsDownIcon({double? size, Color? color}) =>
      LibertyIcons.svg(thumbsDown, size: size, color: color);
}
