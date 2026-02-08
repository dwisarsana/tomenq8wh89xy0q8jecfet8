import 'package:flutter/services.dart';

class Haptics {
  static void lightImpact() {
    HapticFeedback.lightImpact();
  }

  static void mediumImpact() {
    HapticFeedback.mediumImpact();
  }

  static void heavyImpact() {
    HapticFeedback.heavyImpact();
  }

  static void success() {
    HapticFeedback.vibrate();
    // On iOS we might want specific patterns, but basic vibrate/impact is safe across platforms
  }

  static void selectionClick() {
    HapticFeedback.selectionClick();
  }
}
