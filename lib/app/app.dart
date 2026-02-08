import 'package:flutter/material.dart';
import '../core/theme/tome_theme.dart';
import 'routes.dart';

class TomeApp extends StatelessWidget {
  const TomeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tome AI',
      debugShowCheckedModeBanner: false,
      theme: TomeTheme.darkTheme.copyWith(platform: TargetPlatform.iOS),
      initialRoute: AppRoutes.splash,
      routes: AppRoutes.routes,
    );
  }
}
