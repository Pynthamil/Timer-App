import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flow/core/constants.dart';
import 'package:flutter/services.dart';

class TimerState {
  final int secondsRemaining;
  final int totalSeconds;
  final bool isRunning;
  final SessionType sessionType;

  TimerState({
    required this.secondsRemaining,
    required this.totalSeconds,
    this.isRunning = false,
    this.sessionType = SessionType.focus,
  });

  TimerState copyWith({
    int? secondsRemaining,
    int? totalSeconds,
    bool? isRunning,
    SessionType? sessionType,
  }) {
    return TimerState(
      secondsRemaining: secondsRemaining ?? this.secondsRemaining,
      totalSeconds: totalSeconds ?? this.totalSeconds,
      isRunning: isRunning ?? this.isRunning,
      sessionType: sessionType ?? this.sessionType,
    );
  }

  double get progress => secondsRemaining / totalSeconds;
  String get timerString {
    final minutes = (secondsRemaining / 60).floor();
    final seconds = secondsRemaining % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }
}

class TimerNotifier extends StateNotifier<TimerState> {
  TimerNotifier()
      : super(TimerState(
          secondsRemaining: AppConstants.defaultFocusTime * 60,
          totalSeconds: AppConstants.defaultFocusTime * 60,
        ));

  Timer? _timer;

  void startTimer() {
    if (state.isRunning) return;
    state = state.copyWith(isRunning: true);
    HapticFeedback.lightImpact();
    
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.secondsRemaining > 0) {
        state = state.copyWith(secondsRemaining: state.secondsRemaining - 1);
      } else {
        _onTimerComplete();
      }
    });
  }

  void pauseTimer() {
    _timer?.cancel();
    state = state.copyWith(isRunning: false);
    HapticFeedback.selectionClick();
  }

  void resetTimer() {
    _timer?.cancel();
    state = state.copyWith(
      isRunning: false,
      secondsRemaining: state.totalSeconds,
    );
    HapticFeedback.mediumImpact();
  }

  void setSessionType(SessionType type, int minutes) {
    _timer?.cancel();
    state = TimerState(
      secondsRemaining: minutes * 60,
      totalSeconds: minutes * 60,
      isRunning: false,
      sessionType: type,
    );
  }

  void _onTimerComplete() {
    pauseTimer();
    HapticFeedback.heavyImpact();
    // Logic for tracking completed sessions would go here (interacting with StatsProvider)
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}

final timerProvider = StateNotifierProvider<TimerNotifier, TimerState>((ref) {
  return TimerNotifier();
});
