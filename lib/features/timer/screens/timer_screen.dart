import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flow/core/theme.dart';
import 'package:flow/core/constants.dart';
import 'package:flow/features/timer/providers/timer_provider.dart';
import 'package:flow/widgets/progress_ring.dart';
import 'package:flow/widgets/modern/layout_components.dart';
import 'package:flutter_animate/flutter_animate.dart';

class TimerScreen extends ConsumerWidget {
  const TimerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final timerState = ref.watch(timerProvider);
    final timerNotifier = ref.read(timerProvider.notifier);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              const GreetingHeader(name: 'Visux'),
              const SizedBox(height: 24),
              SearchInputField(
                hintText: 'Search for Activities',
                onTrailingIconPressed: () {},
                onSubmitted: (val) {
                  final mins = int.tryParse(val);
                  if (mins != null) {
                    timerNotifier.setSessionType(SessionType.focus, mins);
                  }
                },
              ),
              const SizedBox(height: 32),
              _MainTimerCard(
                timerState: timerState,
                timerNotifier: timerNotifier,
              ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.1, end: 0),
              const SizedBox(height: 32),
              Text(
                'Quick Actions',
                style: AppTheme.headingStyle.copyWith(fontSize: 18),
              ),
              const SizedBox(height: 16),
              _QuickActionsGrid(
                currentType: timerState.sessionType,
                onSelect: (type, mins) => timerNotifier.setSessionType(type, mins),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

class _MainTimerCard extends StatelessWidget {
  final TimerState timerState;
  final TimerNotifier timerNotifier;

  const _MainTimerCard({
    required this.timerState,
    required this.timerNotifier,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return ModernCard(
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 200,
                height: 200,
                child: ProgressRing(
                  progress: timerState.progress,
                  color: AppColors.primary,
                  backgroundColor: isDark ? Colors.white12 : Colors.black.withOpacity(0.05),
                  size: 200,
                  strokeWidth: 4.0,
                ),
              ),
              Text(
                timerState.timerString,
                style: AppTheme.timerTextStyle,
              ),
            ],
          ),
          const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextButton(
                onPressed: timerNotifier.resetTimer,
                child: Text(
                  'Reset',
                  style: TextStyle(
                    color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(width: 24),
              ElevatedButton(
                onPressed: timerState.isRunning
                    ? timerNotifier.pauseTimer
                    : timerNotifier.startTimer,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                ),
                child: Text(timerState.isRunning ? 'Pause' : 'Start'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _QuickActionsGrid extends StatelessWidget {
  final SessionType currentType;
  final Function(SessionType, int) onSelect;

  const _QuickActionsGrid({
    required this.currentType,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        _ActionCard(
          title: 'Pomodoro',
          subtitle: '25 min',
          icon: Icons.timer_outlined,
          isSelected: currentType == SessionType.focus,
          onTap: () => onSelect(SessionType.focus, 25),
        ),
        _ActionCard(
          title: 'Short Break',
          subtitle: '5 min',
          icon: Icons.coffee_outlined,
          isSelected: currentType == SessionType.shortBreak,
          onTap: () => onSelect(SessionType.shortBreak, 5),
        ),
        _ActionCard(
          title: 'Long Break',
          subtitle: '15 min',
          icon: Icons.hotel_outlined,
          isSelected: currentType == SessionType.longBreak,
          onTap: () => onSelect(SessionType.longBreak, 15),
        ),
        _ActionCard(
          title: 'Custom',
          subtitle: 'Set time',
          icon: Icons.edit_outlined,
          isSelected: false,
          onTap: () {
            // Logic for custom time
          },
        ),
      ],
    );
  }
}

class _ActionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _ActionCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return ModernCard(
      onTap: onTap,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(
            icon,
            color: isSelected ? AppColors.primary : (isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary),
            size: 28,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              ),
              Text(
                subtitle,
                style: TextStyle(
                  color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
