class AppConstants {
  static const String appName = 'Flow';

  static const List<int> focusPresets = [25, 45, 60];
  static const List<int> breakPresets = [5, 15];

  static const int defaultFocusTime = 25;
  static const int defaultShortBreakTime = 5;
  static const int defaultLongBreakTime = 15;

  // Local storage keys
  static const String keySessions = 'completed_sessions';
  static const String keySettings = 'app_settings';
  static const String keyCompletedSessionsToday = 'sessions_today';
  static const String keyTotalFocusTimeToday = 'total_focus_time_today';
}

enum SessionType { focus, shortBreak, longBreak }
