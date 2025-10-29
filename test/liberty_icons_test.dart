import 'package:flutter_test/flutter_test.dart';
import 'package:flexicon_flutter/flexicon_flutter.dart';

void main() {
  group('LibertyIcons', () {
    test('should have correct base path', () {
      expect(LibertyIcons.getIconPath('Test', 'test-icon'),
          equals('Duotone icons/Test/test-icon.svg'));
    });
  });

  group('AlertsFeedbackIcons', () {
    test('should have alert circle constant', () {
      expect(AlertsFeedbackIcons.alertCircle,
          equals('Duotone icons/Alerts & feedback/alert-circle.svg'));
    });

    test('should have bell constant', () {
      expect(AlertsFeedbackIcons.bell01,
          equals('Duotone icons/Alerts & feedback/bell-01.svg'));
    });
  });

  group('ArrowsIcons', () {
    test('should have arrow up constant', () {
      expect(ArrowsIcons.arrowUp, equals('Duotone icons/Arrows/arrow-up.svg'));
    });

    test('should have chevron right constant', () {
      expect(ArrowsIcons.chevronRight,
          equals('Duotone icons/Arrows/chevron-right.svg'));
    });
  });
}
