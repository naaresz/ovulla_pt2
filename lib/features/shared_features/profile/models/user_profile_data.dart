import 'package:ovulla/core/enums/app_mode.dart';

class UserProfileData {
  final String name;
  final String email;
  final AppMode mode;
  final int cycleLength;
  final int periodDuration;
  final DateTime lastPeriodDate;
  final bool notificationsEnabled;

  const UserProfileData({
    required this.name,
    required this.email,
    required this.mode,
    required this.cycleLength,
    required this.periodDuration,
    required this.lastPeriodDate,
    this.notificationsEnabled = true,
  });

  UserProfileData copyWith({
    String? name,
    String? email,
    AppMode? mode,
    int? cycleLength,
    int? periodDuration,
    DateTime? lastPeriodDate,
    bool? notificationsEnabled,
  }) {
    return UserProfileData(
      name: name ?? this.name,
      email: email ?? this.email,
      mode: mode ?? this.mode,
      cycleLength: cycleLength ?? this.cycleLength,
      periodDuration: periodDuration ?? this.periodDuration,
      lastPeriodDate: lastPeriodDate ?? this.lastPeriodDate,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    );
  }

  Map<String, dynamic> toQuestionnaireMap(Map<String, dynamic>? existing) {
    return {
      ...?existing,
      'mode': mode,
      'cycleLength': cycleLength,
      'periodDuration': periodDuration,
      'lastPeriodDate': lastPeriodDate,
    };
  }

  factory UserProfileData.fromContext({
    Map<String, dynamic>? questionnaireData,
    AppMode fallbackMode = AppMode.menstruasi,
  }) {
    final now = DateTime.now();
    final rawDate = questionnaireData?['lastPeriodDate'];
    final lastPeriod = rawDate is DateTime
        ? DateTime(rawDate.year, rawDate.month, rawDate.day)
        : DateTime(now.year, now.month, now.day);

    final rawCycle = questionnaireData?['cycleLength'];
    int cycleLen = 28;
    if (rawCycle is int && rawCycle > 0) {
      cycleLen = rawCycle;
    } else if (rawCycle != null) {
      final s = rawCycle.toString();
      if (s.contains('21')) cycleLen = 21;
      if (s.contains('35')) cycleLen = 35;
    }

    final rawPeriod = questionnaireData?['periodDuration'];
    int periodLen = 5;
    if (rawPeriod is int && rawPeriod > 0) {
      periodLen = rawPeriod;
    } else if (rawPeriod != null) {
      final s = rawPeriod.toString();
      if (s.contains('1-2')) periodLen = 2;
      if (s.contains('3-5')) periodLen = 4;
      if (s.contains('6-7') || s.contains('7')) periodLen = 7;
    }

    final mode = questionnaireData?['mode'] is AppMode
        ? questionnaireData!['mode'] as AppMode
        : fallbackMode;

    return UserProfileData(
      name: questionnaireData?['name']?.toString().trim().isNotEmpty == true
          ? questionnaireData!['name'].toString().trim()
          : 'Andira Kusuma',
      email: questionnaireData?['email']?.toString().trim().isNotEmpty == true
          ? questionnaireData!['email'].toString().trim()
          : 'andira.kusuma@gmail.com',
      mode: mode,
      cycleLength: cycleLen,
      periodDuration: periodLen,
      lastPeriodDate: lastPeriod,
    );
  }
}