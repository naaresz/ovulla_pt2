class MenstrualCycleRecord {
  final DateTime lastPeriodDate;
  final int periodDuration;
  final int cycleLength;
  final List<DateTime> extraPeriodDates;

  const MenstrualCycleRecord({
    required this.lastPeriodDate,
    required this.periodDuration,
    required this.cycleLength,
    this.extraPeriodDates = const [],
  });

  static DateTime normalizeDate(DateTime d) => DateTime(d.year, d.month, d.day);

  MenstrualCycleRecord copyWith({
    DateTime? lastPeriodDate,
    int? periodDuration,
    int? cycleLength,
    List<DateTime>? extraPeriodDates,
  }) {
    return MenstrualCycleRecord(
      lastPeriodDate: lastPeriodDate != null
          ? normalizeDate(lastPeriodDate)
          : this.lastPeriodDate,
      periodDuration: periodDuration ?? this.periodDuration,
      cycleLength: cycleLength ?? this.cycleLength,
      extraPeriodDates: extraPeriodDates ?? this.extraPeriodDates,
    );
  }

  Map<String, dynamic> toQuestionnaireMap(Map<String, dynamic>? existing) {
    return {
      ...?existing,
      'lastPeriodDate': lastPeriodDate,
      'periodDuration': periodDuration,
      'cycleLength': cycleLength,
    };
  }

  bool isPeriodDate(DateTime date) {
    final target = normalizeDate(date);

    if (extraPeriodDates.any((d) => normalizeDate(d) == target)) {
      return true;
    }

    // Cek beberapa siklus ke belakang dan ke depan agar akurat di rentang 12 bulan
    for (int cycleOffset = -8; cycleOffset <= 8; cycleOffset++) {
      final cycleStart = lastPeriodDate.add(
        Duration(days: cycleOffset * cycleLength),
      );
      final cycleEndExclusive = cycleStart.add(Duration(days: periodDuration));

      if (!target.isBefore(cycleStart) && target.isBefore(cycleEndExclusive)) {
        return true;
      }
    }

    return false;
  }

  bool isFertileDate(DateTime date) {
    final target = normalizeDate(date);
    if (isPeriodDate(target)) return false;

    final ovulationOffset = (14.clamp(10, cycleLength - 2)) - 1;
    for (int cycleOffset = -8; cycleOffset <= 8; cycleOffset++) {
      final cycleStart = lastPeriodDate.add(
        Duration(days: cycleOffset * cycleLength),
      );
      final ovulationDate = cycleStart.add(Duration(days: ovulationOffset));
      final fertileStart = ovulationDate.subtract(const Duration(days: 4));
      final fertileEnd = ovulationDate.add(const Duration(days: 1));

      if (!target.isBefore(fertileStart) && !target.isAfter(fertileEnd)) {
        return true;
      }
    }

    return false;
  }

  factory MenstrualCycleRecord.fromQuestionnaire(
    Map<String, dynamic>? data,
  ) {
    final now = DateTime.now();
    final today = normalizeDate(now);

    final rawDate = data?['lastPeriodDate'];
    final lastPeriod = rawDate is DateTime ? normalizeDate(rawDate) : today;

    final rawCycle = data?['cycleLength'];
    int cycleLength = 28;
    if (rawCycle is int && rawCycle > 0) {
      cycleLength = rawCycle;
    } else if (rawCycle != null) {
      final text = rawCycle.toString();
      if (text.contains('21')) cycleLength = 21;
      if (text.contains('35')) cycleLength = 35;
    }

    final rawPeriod = data?['periodDuration'];
    int periodDuration = 5;
    if (rawPeriod is int && rawPeriod > 0) {
      periodDuration = rawPeriod;
    } else if (rawPeriod != null) {
      final text = rawPeriod.toString();
      if (text.contains('1-2')) periodDuration = 2;
      if (text.contains('3-5')) periodDuration = 4;
      if (text.contains('6-7') || text.contains('7')) periodDuration = 7;
    }

    return MenstrualCycleRecord(
      lastPeriodDate: lastPeriod,
      periodDuration: periodDuration,
      cycleLength: cycleLength,
    );
  }
}