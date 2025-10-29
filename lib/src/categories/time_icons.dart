import 'package:flutter/material.dart';
import '../liberty_icons.dart';

/// Time Icons
/// 
/// A collection of time icons.
class TimeIcons {
  TimeIcons._();

  static const String alarmClockCheck = 'Duotone icons/Time/alarm-clock-check.svg';
  static const String alarmClockMinus = 'Duotone icons/Time/alarm-clock-minus.svg';
  static const String alarmClockOff = 'Duotone icons/Time/alarm-clock-off.svg';
  static const String alarmClockPlus = 'Duotone icons/Time/alarm-clock-plus.svg';
  static const String alarmClock = 'Duotone icons/Time/alarm-clock.svg';
  static const String calendarCheck01 = 'Duotone icons/Time/calendar-check-01.svg';
  static const String calendarCheck02 = 'Duotone icons/Time/calendar-check-02.svg';
  static const String calendarDate = 'Duotone icons/Time/calendar-date.svg';
  static const String calendarHeart01 = 'Duotone icons/Time/calendar-heart-01.svg';
  static const String calendarHeart02 = 'Duotone icons/Time/calendar-heart-02.svg';
  static const String calendarMinus01 = 'Duotone icons/Time/calendar-minus-01.svg';
  static const String calendarMinus02 = 'Duotone icons/Time/calendar-minus-02.svg';
  static const String calendarPlus01 = 'Duotone icons/Time/calendar-plus-01.svg';
  static const String calendarPlus02 = 'Duotone icons/Time/calendar-plus-02.svg';
  static const String calendar = 'Duotone icons/Time/calendar.svg';
  static const String clockCheck = 'Duotone icons/Time/clock-check.svg';
  static const String clockFastForward = 'Duotone icons/Time/clock-fast-forward.svg';
  static const String clockPlus = 'Duotone icons/Time/clock-plus.svg';
  static const String clockRefresh = 'Duotone icons/Time/clock-refresh.svg';
  static const String clockRewind = 'Duotone icons/Time/clock-rewind.svg';
  static const String clockSnooze = 'Duotone icons/Time/clock-snooze.svg';
  static const String clockStopwatch = 'Duotone icons/Time/clock-stopwatch.svg';
  static const String clock = 'Duotone icons/Time/clock.svg';
  static const String hourglass01 = 'Duotone icons/Time/hourglass-01.svg';
  static const String hourglass02 = 'Duotone icons/Time/hourglass-02.svg';
  static const String hourglass03 = 'Duotone icons/Time/hourglass-03.svg';
  static const String watchCircle = 'Duotone icons/Time/watch-circle.svg';
  static const String watchSquare = 'Duotone icons/Time/watch-square.svg';

  /// Helper methods to create SVG widgets
  static Widget alarmclockcheckIcon({double? size, Color? color}) =>
      LibertyIcons.svg(alarmClockCheck, size: size, color: color);
  
  static Widget alarmclockminusIcon({double? size, Color? color}) =>
      LibertyIcons.svg(alarmClockMinus, size: size, color: color);
  
  static Widget alarmclockoffIcon({double? size, Color? color}) =>
      LibertyIcons.svg(alarmClockOff, size: size, color: color);
  
  static Widget alarmclockplusIcon({double? size, Color? color}) =>
      LibertyIcons.svg(alarmClockPlus, size: size, color: color);
  
  static Widget alarmclockIcon({double? size, Color? color}) =>
      LibertyIcons.svg(alarmClock, size: size, color: color);
}
