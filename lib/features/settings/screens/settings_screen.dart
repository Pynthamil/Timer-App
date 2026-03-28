import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flow/core/theme.dart';
import 'package:flow/features/settings/providers/settings_provider.dart';
import 'package:flow/widgets/modern/layout_components.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settingsState = ref.watch(settingsProvider);
    final settingsNotifier = ref.read(settingsProvider.notifier);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text('Settings', style: AppTheme.headingStyle.copyWith(fontSize: 20)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        children: [
          _SectionHeader(title: 'Appearance'),
          ModernCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _SwitchTile(
                  title: 'Dark Mode',
                  value: settingsState.darkMode,
                  onChanged: (val) => settingsNotifier.toggleDarkMode(),
                  icon: Icons.dark_mode_outlined,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _SectionHeader(title: 'Preferences'),
          ModernCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _SwitchTile(
                  title: 'Sound Effects',
                  value: settingsState.soundEnabled,
                  onChanged: (val) => settingsNotifier.toggleSound(),
                  icon: Icons.volume_up_outlined,
                ),
                const Divider(indent: 56),
                _SwitchTile(
                  title: 'Haptic Feedback',
                  value: settingsState.hapticsEnabled,
                  onChanged: (val) => settingsNotifier.toggleHaptics(),
                  icon: Icons.vibration_outlined,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _SectionHeader(title: 'Durations'),
          ModernCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _DurationTile(
                  title: 'Focus Session',
                  value: settingsState.focusDuration,
                  onChanged: (val) => settingsNotifier.updateDuration('focus', val),
                  icon: Icons.timer_outlined,
                ),
                const Divider(indent: 56),
                _DurationTile(
                  title: 'Short Break',
                  value: settingsState.shortBreakDuration,
                  onChanged: (val) => settingsNotifier.updateDuration('shortBreak', val),
                  icon: Icons.coffee_outlined,
                ),
                const Divider(indent: 56),
                _DurationTile(
                  title: 'Long Break',
                  value: settingsState.longBreakDuration,
                  onChanged: (val) => settingsNotifier.updateDuration('longBreak', val),
                  icon: Icons.hotel_outlined,
                ),
              ],
            ),
          ),
          const SizedBox(height: 48),
          Center(
            child: Column(
              children: [
                Text(
                  'FLOW',
                  style: AppTheme.headingStyle.copyWith(
                    fontSize: 16,
                    letterSpacing: 4,
                    color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Version 1.0.0',
                  style: TextStyle(
                    color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 12),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          color: AppColors.primary,
          letterSpacing: 1.2,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _SwitchTile extends StatelessWidget {
  final String title;
  final bool value;
  final Function(bool) onChanged;
  final IconData icon;

  const _SwitchTile({
    required this.title,
    required this.value,
    required this.onChanged,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return ListTile(
      leading: Icon(
        icon,
        color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
        size: 20,
      ),
      title: Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
      trailing: Switch.adaptive(
        value: value,
        onChanged: onChanged,
        activeColor: AppColors.primary,
      ),
    );
  }
}

class _DurationTile extends StatelessWidget {
  final String title;
  final int value;
  final Function(int) onChanged;
  final IconData icon;

  const _DurationTile({
    required this.title,
    required this.value,
    required this.onChanged,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return ListTile(
      leading: Icon(
        icon,
        color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
        size: 20,
      ),
      title: Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
      trailing: DropdownButton<int>(
        value: value,
        underline: const SizedBox(),
        dropdownColor: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        icon: Icon(
          Icons.keyboard_arrow_down,
          color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
          size: 20,
        ),
        items: [5, 10, 15, 20, 25, 30, 45, 60, 90]
            .map((e) => DropdownMenuItem(
                  value: e,
                  child: Text(
                    '$e min',
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                ))
            .toList(),
        onChanged: (val) {
          if (val != null) onChanged(val);
        },
      ),
    );
  }
}
