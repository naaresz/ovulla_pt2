import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ovulla/features/menstruation/my_cycle/my_cycle_detail_screen.dart';

class CycleSummaryRecord {
  final int cycleNumber;
  final DateTime startDate;
  final DateTime endDate;
  final int cycleDurationDays;
  final int periodDurationDays;
  final int ovulationDayInCycle;
  final bool isCurrent;

  const CycleSummaryRecord({
    required this.cycleNumber,
    required this.startDate,
    required this.endDate,
    required this.cycleDurationDays,
    required this.periodDurationDays,
    required this.ovulationDayInCycle,
    this.isCurrent = false,
  });

  DateTime get ovulationDate =>
      startDate.add(Duration(days: math.max(0, ovulationDayInCycle - 1)));

  DateTime get fertileStartDate =>
      startDate.add(Duration(days: math.max(0, ovulationDayInCycle - 5)));

  DateTime get fertileEndDate =>
      startDate.add(Duration(days: math.max(0, ovulationDayInCycle)));

  DateTime get periodEndDate =>
      startDate.add(Duration(days: math.max(0, periodDurationDays - 1)));
}

class MyCycleDataHelper {
  static const Color primaryPurple = Color(0xFF4A073A);
  static const Color pinkAccent = Color(0xFFFEA7EC);
  static const Color creamAccent = Color(0xFFFFFFC2);

  static const List<String> shortMonthsId = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'Mei',
    'Jun',
    'Jul',
    'Agu',
    'Sep',
    'Okt',
    'Nov',
    'Des',
  ];

  static DateTime normalizeDate(DateTime d) => DateTime(d.year, d.month, d.day);

  static String formatShortDate(DateTime d) {
    return '${shortMonthsId[d.month - 1]} ${d.day}';
  }

  static String formatDateRange(DateTime start, DateTime end) {
    if (start.year == end.year) {
      return '${formatShortDate(start)} - ${formatShortDate(end)}, ${end.year}';
    }
    return '${formatShortDate(start)}, ${start.year} - ${formatShortDate(end)}, ${end.year}';
  }

  static int parseCycleDays(dynamic rawCycle) {
    if (rawCycle is int && rawCycle > 0) return rawCycle;
    final text = rawCycle?.toString() ?? '';
    if (text.contains('21-28')) return 28;
    if (text.contains('21')) return 21;
    if (text.contains('35')) return 35;
    return 28;
  }

  static int parsePeriodDays(dynamic rawPeriod) {
    if (rawPeriod is int && rawPeriod > 0) return rawPeriod;
    final text = rawPeriod?.toString() ?? '';
    if (text.contains('1-2')) return 2;
    if (text.contains('3-5')) return 4;
    if (text.contains('6-7')) return 7;
    if (text.contains('7')) return 7;
    return 5;
  }

  static List<CycleSummaryRecord> buildRecentCycles(
    Map<String, dynamic>? data,
  ) {
    final now = normalizeDate(DateTime.now());
    final map = data ?? const <String, dynamic>{};

    final int defaultCycle = parseCycleDays(map['cycleLength']);
    final int defaultPeriod = parsePeriodDays(map['periodDuration']);
    final int defaultOvulationDay = (defaultCycle - 14).clamp(
      10,
      defaultCycle - 2,
    );

    final rawStarts = map['periodHistory'];
    if (rawStarts is List && rawStarts.isNotEmpty) {
      final dates = rawStarts.whereType<DateTime>().map(normalizeDate).toList()
        ..sort();

      if (dates.isNotEmpty) {
        final List<CycleSummaryRecord> all = [];
        for (int i = 0; i < dates.length; i++) {
          final start = dates[i];
          final bool isLast = i == dates.length - 1;
          final int duration = isLast
              ? math.max(1, now.difference(start).inDays + 1)
              : math.max(1, dates[i + 1].difference(start).inDays);
          final end = isLast
              ? start.add(Duration(days: math.max(defaultCycle, duration) - 1))
              : dates[i + 1].subtract(const Duration(days: 1));
          final int ovDay = (duration - 14).clamp(
            10,
            math.max(11, duration - 2),
          );

          all.add(
            CycleSummaryRecord(
              cycleNumber: i + 1,
              startDate: start,
              endDate: end,
              cycleDurationDays: duration,
              periodDurationDays: math.min(defaultPeriod, duration),
              ovulationDayInCycle: ovDay,
              isCurrent: isLast,
            ),
          );
        }

        final int startIndex = math.max(0, all.length - 6);
        return all.sublist(startIndex).reversed.toList();
      }
    }

    final DateTime lastPeriod = map['lastPeriodDate'] is DateTime
        ? normalizeDate(map['lastPeriodDate'] as DateTime)
        : now;

    final int elapsedDays = math.max(1, now.difference(lastPeriod).inDays + 1);
    final int plannedTotalDays = math.max(defaultCycle, elapsedDays);
    final DateTime estimatedEnd = lastPeriod.add(
      Duration(days: plannedTotalDays - 1),
    );

    return [
      CycleSummaryRecord(
        cycleNumber: 1,
        startDate: lastPeriod,
        endDate: estimatedEnd,
        cycleDurationDays: elapsedDays,
        periodDurationDays: math.min(defaultPeriod, plannedTotalDays),
        ovulationDayInCycle: defaultOvulationDay,
        isCurrent: true,
      ),
    ];
  }
}

class MyCycleHomeSection extends StatelessWidget {
  final Map<String, dynamic>? questionnaireData;

  const MyCycleHomeSection({super.key, this.questionnaireData});

  void _openDetailPage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            MyCycleDetailScreen(questionnaireData: questionnaireData),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cycles = MyCycleDataHelper.buildRecentCycles(questionnaireData);
    final CycleSummaryRecord current = cycles.firstWhere(
      (c) => c.isCurrent,
      orElse: () => cycles.first,
    );

    final int totalCycleDays = math.max(
      MyCycleDataHelper.parseCycleDays(questionnaireData?['cycleLength']),
      current.cycleDurationDays,
    );
    final int currentDayInCycle = current.cycleDurationDays.clamp(
      1,
      totalCycleDays,
    );
    final int remainingDays = math.max(0, totalCycleDays - currentDayInCycle);
    final double ratio = (currentDayInCycle / math.max(1, totalCycleDays))
        .clamp(0.0, 1.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Siklus Haid Saya',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: MyCycleDataHelper.primaryPurple,
              ),
            ),
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => _openDetailPage(context),
                borderRadius: BorderRadius.circular(999),
                child: const Padding(
                  padding: EdgeInsets.all(6),
                  child: Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 16,
                    color: MyCycleDataHelper.primaryPurple,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),

        _CycleUnifiedCard(
          current: current,
          currentDay: currentDayInCycle,
          totalDays: totalCycleDays,
          remainingDays: remainingDays,
          ratio: ratio,
          onTap: () => _openDetailPage(context),
        ),
      ],
    );
  }
}

class _CycleUnifiedCard extends StatelessWidget {
  final CycleSummaryRecord current;
  final int currentDay;
  final int totalDays;
  final int remainingDays;
  final double ratio;
  final VoidCallback onTap;

  const _CycleUnifiedCard({
    required this.current,
    required this.currentDay,
    required this.totalDays,
    required this.remainingDays,
    required this.ratio,
    required this.onTap,
  });

  String _formatDateSpan(DateTime start, DateTime end) {
    if (start.month == end.month && start.day == end.day) {
      return MyCycleDataHelper.formatShortDate(start);
    }
    if (start.month == end.month) {
      return '${start.day} - ${end.day} ${MyCycleDataHelper.shortMonthsId[end.month - 1]}';
    }
    return '${MyCycleDataHelper.formatShortDate(start)} - ${MyCycleDataHelper.formatShortDate(end)}';
  }

  @override
  Widget build(BuildContext context) {
    final String dayLabel = 'Hari ke-${currentDay.toString().padLeft(2, '0')}';

    final int periodEnd = current.periodDurationDays.clamp(1, totalDays);
    final int ovDay = current.ovulationDayInCycle.clamp(
      math.min(periodEnd + 1, totalDays),
      totalDays,
    );
    final int follicularStart = math.min(periodEnd + 1, totalDays);
    final int follicularEnd = math.max(follicularStart, ovDay - 1);
    final int ovStart = ovDay;
    final int ovEnd = math.min(totalDays, ovDay + 1);
    final int lutealStart = math.min(totalDays, ovEnd + 1);
    final int lutealEnd = totalDays;

    late final String nextPhaseName;
    late final String nextPhaseDate;
    late final String nextPhaseCountdown;
    late final String nextPhaseBadge;
    late final IconData nextPhaseIcon;
    late final Color nextPhaseColor;
    late final Color nextPhaseBadgeColor;

    if (currentDay <= periodEnd) {
      nextPhaseName = 'Folikuler';
      nextPhaseDate = _formatDateSpan(
        current.startDate.add(Duration(days: follicularStart - 1)),
        current.startDate.add(Duration(days: follicularEnd - 1)),
      );
      nextPhaseCountdown = '${follicularStart - currentDay} hari lagi';
      nextPhaseBadge = 'Mendatang';
      nextPhaseIcon = Icons.auto_awesome_outlined;
      nextPhaseColor = const Color(0xFF2B65C8);
      nextPhaseBadgeColor = const Color(0xFF1B458E);
    } else if (currentDay < ovStart) {
      nextPhaseName = 'Ovulasi';
      nextPhaseDate = _formatDateSpan(
        current.startDate.add(Duration(days: ovStart - 1)),
        current.startDate.add(Duration(days: ovEnd - 1)),
      );
      nextPhaseCountdown = '${ovStart - currentDay} hari lagi';
      nextPhaseBadge = 'Subur';
      nextPhaseIcon = Icons.track_changes_outlined;
      nextPhaseColor = const Color(0xFF0E7C61);
      nextPhaseBadgeColor = const Color(0xFF085643);
    } else if (currentDay <= ovEnd) {
      nextPhaseName = 'Luteal';
      nextPhaseDate = _formatDateSpan(
        current.startDate.add(Duration(days: lutealStart - 1)),
        current.startDate.add(Duration(days: lutealEnd - 1)),
      );
      nextPhaseCountdown = '${lutealStart - currentDay} hari lagi';
      nextPhaseBadge = 'Mendatang';
      nextPhaseIcon = Icons.nightlight_round;
      nextPhaseColor = const Color(0xFF6B46C1);
      nextPhaseBadgeColor = const Color(0xFF4A2E8C);
    } else {
      final nextStart = current.startDate.add(Duration(days: totalDays));
      final nextEnd = nextStart.add(Duration(days: periodEnd - 1));
      nextPhaseName = 'Menstruasi';
      nextPhaseDate = _formatDateSpan(nextStart, nextEnd);
      nextPhaseCountdown = '$remainingDays hari lagi';
      nextPhaseBadge = 'Mendatang';
      nextPhaseIcon = Icons.water_drop_outlined;
      nextPhaseColor = const Color(0xFFD62859);
      nextPhaseBadgeColor = const Color(0xFF9E183F);
    }

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFF8FBFF),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: const Color(0xFF3E75B2).withValues(alpha: 0.14),
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF3E75B2).withValues(alpha: 0.06),
                blurRadius: 14,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'DURASI SIKLUS',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.8,
                      color: const Color(0xFF6B7280),
                    ),
                  ),
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: const Color(0xFF3E75B2).withValues(alpha: 0.10),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.verified_user_outlined,
                      size: 16,
                      color: Color(0xFF3E75B2),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Progress bar lebar penuh
              SizedBox(
                width: double.infinity,
                height: 28,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Container(color: const Color(0xFFE5EEF8)),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: FractionallySizedBox(
                          widthFactor: ratio.clamp(0.0, 1.0),
                          heightFactor: 1.0,
                          child: Container(
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                                colors: [
                                  Color(0xFF1E3A63),
                                  Color(0xFF3E75B2),
                                  Color(0xFF7CB6EE),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '0',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              dayLabel,
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w800,
                                color: ratio > 0.45
                                    ? Colors.white
                                    : const Color(0xFF1E3A63),
                              ),
                            ),
                            Text(
                              '$totalDays',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: ratio > 0.92
                                    ? Colors.white
                                    : const Color(0xFF6B7280),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 14),

              // 3 menu keterangan
              Row(
                children: [
                  Expanded(
                    child: _CycleMetricColumn(
                      value: MyCycleDataHelper.formatShortDate(
                        current.startDate,
                      ),
                      label: 'MULAI',
                    ),
                  ),
                  Expanded(
                    child: _CycleMetricColumn(
                      value: '$currentDay / $totalDays hr',
                      label: 'HARI SIKLUS',
                    ),
                  ),
                  Expanded(
                    child: _CycleMetricColumn(
                      value: '$remainingDays hr',
                      label: 'SISA SIKLUS',
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),
              Divider(
                height: 1,
                color: const Color(0xFF3E75B2).withValues(alpha: 0.12),
              ),
              const SizedBox(height: 14),

              // Bagian bawah di dalam card yang sama: FASE BERIKUTNYA
              Text(
                'FASE BERIKUTNYA',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                  color: const Color(0xFF6B7280),
                ),
              ),
              const SizedBox(height: 10),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: nextPhaseColor,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(nextPhaseIcon, color: Colors.white, size: 22),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            nextPhaseName,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            nextPhaseDate,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: Colors.white.withValues(alpha: 0.90),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          nextPhaseCountdown,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: nextPhaseBadgeColor,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            nextPhaseBadge,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CycleMetricColumn extends StatelessWidget {
  final String value;
  final String label;

  const _CycleMetricColumn({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 14.5,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF111111),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 10,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
            color: const Color(0xFF8A94A6),
          ),
        ),
      ],
    );
  }
}
