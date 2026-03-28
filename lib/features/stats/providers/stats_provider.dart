import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flow/core/constants.dart';
import 'dart:convert';

class FocusSession {
  final DateTime timestamp;
  final int durationMinutes;
  final SessionType type;

  FocusSession({
    required this.timestamp,
    required this.durationMinutes,
    required this.type,
  });

  Map<String, dynamic> toJson() => {
        'timestamp': timestamp.toIso8601String(),
        'durationMinutes': durationMinutes,
        'type': type.index,
      };

  factory FocusSession.fromJson(Map<String, dynamic> json) => FocusSession(
        timestamp: DateTime.parse(json['timestamp']),
        durationMinutes: json['durationMinutes'],
        type: SessionType.values[json['type']],
      );
}

class StatsState {
  final List<FocusSession> sessions;
  final bool isLoading;

  StatsState({this.sessions = const [], this.isLoading = true});

  int get totalFocusTimeToday {
    final now = DateTime.now();
    return sessions
        .where((s) =>
            s.timestamp.day == now.day &&
            s.timestamp.month == now.month &&
            s.timestamp.year == now.year &&
            s.type == SessionType.focus)
        .fold(0, (sum, s) => sum + s.durationMinutes);
  }

  int get sessionsCompletedToday {
    final now = DateTime.now();
    return sessions
        .where((s) =>
            s.timestamp.day == now.day &&
            s.timestamp.month == now.month &&
            s.timestamp.year == now.year &&
            s.type == SessionType.focus)
        .length;
  }
}

class StatsNotifier extends StateNotifier<StatsState> {
  StatsNotifier() : super(StatsState()) {
    _loadSessions();
  }

  Future<void> _loadSessions() async {
    final prefs = await SharedPreferences.getInstance();
    final sessionsJson = prefs.getStringList(AppConstants.keySessions) ?? [];
    final sessions = sessionsJson
        .map((s) => FocusSession.fromJson(jsonDecode(s)))
        .toList();
    state = StatsState(sessions: sessions, isLoading: false);
  }

  Future<void> addSession(int minutes, SessionType type) async {
    final session = FocusSession(
      timestamp: DateTime.now(),
      durationMinutes: minutes,
      type: type,
    );
    final sessions = [...state.sessions, session];
    state = StatsState(sessions: sessions, isLoading: false);

    final prefs = await SharedPreferences.getInstance();
    final sessionsJson = sessions.map((s) => jsonEncode(s.toJson())).toList();
    await prefs.setStringList(AppConstants.keySessions, sessionsJson);
  }
}

final statsProvider = StateNotifierProvider<StatsNotifier, StatsState>((ref) {
  return StatsNotifier();
});
