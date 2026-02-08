import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../../core/widgets/tome_scaffold.dart';
import '../../core/widgets/adaptive_glass_surface.dart';
import '../../core/theme/tome_text_styles.dart';
import '../../core/theme/tome_colors.dart';
import '../profile/profile_controller.dart';
import '../../core/widgets/toast_bridge.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return TomeScaffold(
      // Padding is handled by ListView to avoid overlap with bottom nav
      body: CustomScrollView(
        slivers: [
          const CupertinoSliverNavigationBar(
            largeTitle: Text("Settings", style: TextStyle(color: Colors.white)),
            backgroundColor: Colors.transparent,
            border: null,
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
            sliver: SliverToBoxAdapter(
              child: Consumer<ProfileController>(
                builder: (context, controller, _) {
                  final profile = controller.profile;

                  return Column(
                    children: [
                      // Header
                      AdaptiveGlassSurface(
                        padding: const EdgeInsets.all(24),
                        child: Row(
                          children: [
                            Container(
                              width: 64,
                              height: 64,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: TomeColors.electricAzure,
                              ),
                              child: Center(
                                child: Text(
                                  profile.name.isNotEmpty ? profile.name[0].toUpperCase() : "U",
                                  style: TomeTextStyles.displayMedium,
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(profile.name, style: TomeTextStyles.headline),
                                const SizedBox(height: 4),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: profile.isProDemo ? TomeColors.auroraViolet : Colors.grey,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(
                                    profile.isProDemo ? "PRO DEMO" : "FREE TIER",
                                    style: TomeTextStyles.label.copyWith(fontSize: 10),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 32),

                      // Settings
                      _buildSectionHeader("Plan"),
                      _buildSwitchTile(
                        "Demo Pro User",
                        "Unlock all features for testing",
                        profile.isProDemo,
                        (val) => controller.toggleProDemo(val),
                      ),

                      const SizedBox(height: 24),
                      _buildSectionHeader("App Preferences"),
                      _buildSwitchTile("Motion Intensity", "Reduce animations", false, (val) {}),
                      _buildSwitchTile("Haptics", "Vibration feedback", true, (val) {}),

                      const SizedBox(height: 24),
                      _buildSectionHeader("Support & Legal"),
                      _buildActionTile("Support Email", CupertinoIcons.mail, () => ToastBridge.show(context, "Opening Mail...")),
                      _buildActionTile("Privacy Policy", CupertinoIcons.lock, () {}),
                      _buildActionTile("Terms of Service", CupertinoIcons.doc_text, () {}),

                      const SizedBox(height: 32),
                      Text("Version 1.0.0 (Build 100)", style: TomeTextStyles.label),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, left: 8),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(title, style: TomeTextStyles.label),
      ),
    );
  }

  Widget _buildSwitchTile(String title, String subtitle, bool value, Function(bool) onChanged) {
    return AdaptiveGlassSurface(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TomeTextStyles.bodyLarge),
                Text(subtitle, style: TomeTextStyles.bodySmall),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: TomeColors.electricAzure,
            // Configure track color for iOS style toggle
            trackColor: WidgetStateProperty.resolveWith<Color>((states) {
               if (states.contains(WidgetState.selected)) {
                 return TomeColors.electricAzure;
               }
               return Colors.grey.shade800; // Inactive color
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildActionTile(String title, IconData icon, VoidCallback onTap) {
     return GestureDetector(
       onTap: onTap,
       child: AdaptiveGlassSurface(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, color: Colors.white70, size: 20),
            const SizedBox(width: 16),
            Expanded(child: Text(title, style: TomeTextStyles.bodyLarge)),
            const Icon(CupertinoIcons.chevron_right, color: Colors.white24, size: 16),
          ],
        ),
      ),
     );
  }
}
