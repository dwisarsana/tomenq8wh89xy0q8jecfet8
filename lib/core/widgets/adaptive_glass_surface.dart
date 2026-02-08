import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/tome_colors.dart';
import '../theme/tome_radius.dart';

class AdaptiveGlassSurface extends StatelessWidget {
  final Widget child;
  final BorderRadius? borderRadius;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final VoidCallback? onTap;
  final double intensity; // 0.0 to 1.0

  const AdaptiveGlassSurface({
    super.key,
    required this.child,
    this.borderRadius,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.onTap,
    this.intensity = 0.1,
  });

  @override
  Widget build(BuildContext context) {
    final br = borderRadius ?? TomeRadius.medium;

    Widget content = Container(
      width: width,
      height: height,
      padding: padding,
      decoration: BoxDecoration(
        borderRadius: br,
        color: TomeColors.glassWhiteLow.withValues(alpha: intensity),
        border: Border.all(
          color: TomeColors.separator,
          width: 1.0,
        ),
      ),
      child: child,
    );

    // Apply Blur
    content = ClipRRect(
      borderRadius: br,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16.0, sigmaY: 16.0),
        child: content,
      ),
    );

    if (margin != null) {
      content = Padding(padding: margin!, child: content);
    }

    if (onTap != null) {
      content = GestureDetector(onTap: onTap, child: content);
    }

    return content;
  }
}
