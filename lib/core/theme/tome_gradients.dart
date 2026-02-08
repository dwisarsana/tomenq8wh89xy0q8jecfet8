import 'package:flutter/material.dart';

class TomeGradients {
  static const LinearGradient primaryButton = LinearGradient(
    colors: [
      Color(0xFF007AFF),
      Color(0xFF5E5CE6),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient auroraMesh = LinearGradient(
    colors: [
      Color(0xFF0A0A12),
      Color(0xFF1A1A2E),
      Color(0xFF0A0A12),
    ],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient textGradient = LinearGradient(
    colors: [
      Color(0xFFFFFFFF),
      Color(0xFFE0E0E0),
    ],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient borderGradient = LinearGradient(
    colors: [
      Color(0x4DFFFFFF),
      Color(0x1AFFFFFF),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
