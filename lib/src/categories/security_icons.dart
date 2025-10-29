import 'package:flutter/material.dart';
import '../liberty_icons.dart';

/// Security Icons
/// 
/// A collection of security icons.
class SecurityIcons {
  SecurityIcons._();

  static const String faceIdSquare = 'Duotone icons/Security/face-id-square.svg';
  static const String faceId = 'Duotone icons/Security/face-id.svg';
  static const String fileLock01 = 'Duotone icons/Security/file-lock-01.svg';
  static const String fileLock02 = 'Duotone icons/Security/file-lock-02.svg';
  static const String fileLock03 = 'Duotone icons/Security/file-lock-03.svg';
  static const String fileShield01 = 'Duotone icons/Security/file-shield-01.svg';
  static const String fileShield02 = 'Duotone icons/Security/file-shield-02.svg';
  static const String fileShield03 = 'Duotone icons/Security/file-shield-03.svg';
  static const String fingerprint01 = 'Duotone icons/Security/fingerprint-01.svg';
  static const String fingerprint02 = 'Duotone icons/Security/fingerprint-02.svg';
  static const String fingerprint03 = 'Duotone icons/Security/fingerprint-03.svg';
  static const String fingerprint04 = 'Duotone icons/Security/fingerprint-04.svg';
  static const String folderShield = 'Duotone icons/Security/folder-shield.svg';
  static const String key01 = 'Duotone icons/Security/key-01.svg';
  static const String key02 = 'Duotone icons/Security/key-02.svg';
  static const String lock01 = 'Duotone icons/Security/lock-01.svg';
  static const String lock02 = 'Duotone icons/Security/lock-02.svg';
  static const String lock03 = 'Duotone icons/Security/lock-03.svg';
  static const String lock04 = 'Duotone icons/Security/lock-04.svg';
  static const String lockKeyholeCircle = 'Duotone icons/Security/lock-keyhole-circle.svg';
  static const String lockKeyholeSquare = 'Duotone icons/Security/lock-keyhole-square.svg';
  static const String lockUnlocked01 = 'Duotone icons/Security/lock-unlocked-01.svg';
  static const String lockUnlocked02 = 'Duotone icons/Security/lock-unlocked-02.svg';
  static const String lockUnlocked03 = 'Duotone icons/Security/lock-unlocked-03.svg';
  static const String lockUnlocked04 = 'Duotone icons/Security/lock-unlocked-04.svg';
  static const String passcodeLock = 'Duotone icons/Security/passcode-lock.svg';
  static const String passcode = 'Duotone icons/Security/passcode.svg';
  static const String scan = 'Duotone icons/Security/scan.svg';
  static const String shield01 = 'Duotone icons/Security/shield-01.svg';
  static const String shield02 = 'Duotone icons/Security/shield-02.svg';
  static const String shield03 = 'Duotone icons/Security/shield-03.svg';
  static const String shieldDollar = 'Duotone icons/Security/shield-dollar.svg';
  static const String shieldOff = 'Duotone icons/Security/shield-off.svg';
  static const String shieldPlus = 'Duotone icons/Security/shield-plus.svg';
  static const String shieldTick = 'Duotone icons/Security/shield-tick.svg';
  static const String shieldZap = 'Duotone icons/Security/shield-zap.svg';

  /// Helper methods to create SVG widgets
  static Widget faceidsquareIcon({double? size, Color? color}) =>
      LibertyIcons.svg(faceIdSquare, size: size, color: color);
  
  static Widget faceidIcon({double? size, Color? color}) =>
      LibertyIcons.svg(faceId, size: size, color: color);
  
  static Widget filelock01Icon({double? size, Color? color}) =>
      LibertyIcons.svg(fileLock01, size: size, color: color);
  
  static Widget filelock02Icon({double? size, Color? color}) =>
      LibertyIcons.svg(fileLock02, size: size, color: color);
  
  static Widget filelock03Icon({double? size, Color? color}) =>
      LibertyIcons.svg(fileLock03, size: size, color: color);
}
