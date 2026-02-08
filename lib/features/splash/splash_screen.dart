import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'splash_controller.dart';
import '../../core/theme/tome_colors.dart';
import '../../core/theme/tome_text_styles.dart';
import '../../core/widgets/tome_scaffold.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkAuth();
  }

  void _checkAuth() async {
    final controller = context.read<SplashController>();
    final route = await controller.initialize();
    if (!mounted) return;
    Navigator.of(context).pushReplacementNamed(route);
  }

  @override
  Widget build(BuildContext context) {
    return TomeScaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo
            Container(
              width: 120,
              height: 120,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [TomeColors.electricAzure, TomeColors.auroraViolet],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x66007AFF),
                    blurRadius: 40,
                    spreadRadius: 10,
                  ),
                ],
              ),
              child: const Icon(Icons.auto_awesome, size: 60, color: Colors.white),
            )
            .animate()
            .fadeIn(duration: 700.ms)
            .moveY(begin: 20, end: 0, duration: 700.ms)
            .then(delay: 100.ms)
            .animate(onPlay: (c) => c.repeat(reverse: true))
            .scaleXY(end: 1.05, duration: 1500.ms, curve: Curves.easeInOut),

            const SizedBox(height: 32),

            // Wordmark
            Text("TOME AI", style: TomeTextStyles.displayMedium)
                .animate()
                .fadeIn(delay: const Duration(milliseconds: 500), duration: const Duration(milliseconds: 800)),

            const SizedBox(height: 60),

            // Loading Line
            SizedBox(
              width: 200,
              height: 2,
              child: const LinearProgressIndicator(
                backgroundColor: Colors.white10,
                color: TomeColors.electricAzure,
              ),
            ).animate().fadeIn(delay: const Duration(milliseconds: 1000)),
          ],
        ),
      ),
    );
  }
}
