import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/tome_colors.dart';
import '../theme/tome_gradients.dart';

class TomeScaffold extends StatelessWidget {
  final Widget body;
  final Widget? bottomNavigationBar;
  final bool safeArea;

  const TomeScaffold({
    super.key,
    required this.body,
    this.bottomNavigationBar,
    this.safeArea = true,
  });

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
      extendBody: true, // For floating nav
      backgroundColor: TomeColors.midnightGraphite,
      body: Stack(
        children: [
          // Background Gradient Mesh
          Container(
            decoration: const BoxDecoration(
              gradient: TomeGradients.auroraMesh,
            ),
          ),

          // Subtle Glow Orb (Top Right)
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: TomeColors.auroraViolet.withValues(alpha: 0.15),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x269D00FF),
                    blurRadius: 100,
                    spreadRadius: 50,
                  ),
                ],
              ),
            ),
          ),

          // Content
          safeArea ? SafeArea(child: body) : body,
        ],
      ),
      bottomNavigationBar: bottomNavigationBar,
      ),
    );
  }
}
