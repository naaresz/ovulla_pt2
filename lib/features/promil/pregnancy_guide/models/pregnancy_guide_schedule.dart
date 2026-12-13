class PregnancyGuideSchedule {
  final int cycleDay;
  final int cycleLength;
  final int ovulationDay;

  // Card 1: Saran hari ini
  final String todayShortAdvice;
  final String todayDetailAdvice;

  // Card 2: Berhubungan (peluang kehamilan tinggi)
  final List<DateTime> intercourseDates;
  final DateTime intercourseStartDate;
  final DateTime intercourseEndDate;
  final String intercourseAdvice;
  final String intercourseFrequencyAdvice;

  // Card 3: Tes LH
  final List<DateTime> lhTestDates;
  final DateTime lhStartDate;
  final DateTime lhEndDate;
  final String lhFrequencyAdvice;
  final String lhBestTimeAdvice;

  // Card 4: Tes hCG
  final List<DateTime> hcgTestDates;
  final DateTime hcgStartDate;
  final String hcgAccuracyAdvice;
  final String hcgUrineAdvice;

  const PregnancyGuideSchedule({
    required this.cycleDay,
    required this.cycleLength,
    required this.ovulationDay,
    required this.todayShortAdvice,
    required this.todayDetailAdvice,
    required this.intercourseDates,
    required this.intercourseStartDate,
    required this.intercourseEndDate,
    required this.intercourseAdvice,
    required this.intercourseFrequencyAdvice,
    required this.lhTestDates,
    required this.lhStartDate,
    required this.lhEndDate,
    required this.lhFrequencyAdvice,
    required this.lhBestTimeAdvice,
    required this.hcgTestDates,
    required this.hcgStartDate,
    required this.hcgAccuracyAdvice,
    required this.hcgUrineAdvice,
  });
}