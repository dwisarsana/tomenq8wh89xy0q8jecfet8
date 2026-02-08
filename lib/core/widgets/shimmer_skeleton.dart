import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'adaptive_glass_surface.dart';

class ShimmerSkeleton extends StatelessWidget {
  final double width;
  final double height;
  final double borderRadius;

  const ShimmerSkeleton({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius = 16,
  });

  @override
  Widget build(BuildContext context) {
    return AdaptiveGlassSurface(
      width: width,
      height: height,
      borderRadius: BorderRadius.circular(borderRadius),
      child: Container(
        color: Colors.white10,
      )
      .animate(onPlay: (controller) => controller.repeat())
      .shimmer(duration: 1200.ms, color: Colors.white24),
    );
  }
}
