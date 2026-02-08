import 'package:flutter/material.dart';

class TomeShadows {
  static const List<BoxShadow> glass = [
    BoxShadow(
      color: Color(0x1A000000),
      blurRadius: 16,
      offset: Offset(0, 4),
    ),
  ];

  static const List<BoxShadow> glow = [
    BoxShadow(
      color: Color(0x4D007AFF),
      blurRadius: 20,
      offset: Offset(0, 0),
      spreadRadius: 2,
    ),
  ];
}
