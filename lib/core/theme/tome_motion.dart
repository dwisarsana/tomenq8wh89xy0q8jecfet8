import 'package:flutter/material.dart';

class TomeMotion {
  static const Duration durationShort = Duration(milliseconds: 150);
  static const Duration durationMedium = Duration(milliseconds: 300);
  static const Duration durationLong = Duration(milliseconds: 500);

  static const Curve easeOutExpo = Cubic(0.19, 1.0, 0.22, 1.0);
  static const Curve easeInOut = Curves.easeInOutCubic;
}
