import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ovulla/features/menstruation/my_cycle/cycle_item_breakdown_screen.dart';
import 'package:ovulla/features/menstruation/my_cycle/my_cycle_home_section.dart';

class CycleHistoryItemCard extends StatelessWidget {
  final CycleSummaryRecord item;
  final VoidCallback? onTap;
  final bool showDividerBelow;

  const CycleHistoryItemCard({
    super.key,
    required this.item,
    this.onTap,
    this.showDividerBelow = false,
  });

  static const Color _textBlack = Color(0xFF111111);
  static const Color _textGrey = Color(0xFF6B7280);
  static const Color _ultraSoftDivider = Color(0xFFF1F4F9);
  static const Color _mensPink = Color(0xFFFF3B8D);
  static const Color _follicularSoftBlue = Color(0xFFDCE7FF);
  static const Color _ovulationPink = Color(0xFFFF85B8);
  static const Color _lutealSoftBlue = Color(0xFFEEF2FC);

  static String formatDayMonth(DateTime d) {
    final String day = d.day.toString().padLeft(2, '0');
    final String month = MyCycleDataHelper.shortMonthsId[d.month - 1];
    return '$day $month';
  }

  String _formatDateLabel(CycleSummaryRecord record) {
    if (record.isCurrent) {
      return 'Dimulai ${formatDayMonth(record.startDate)}';
    }

    final DateTime start = record.startDate;
    final DateTime end = record.endDate;
    final int currentYear = DateTime.now().year;
    final bool hasDifferentYear =
        start.year != end.year ||
        start.year != currentYear ||
        end.year != currentYear;

    if (!hasDifferentYear) {
      return '${formatDayMonth(start)} - ${formatDayMonth(end)}';
    }

    if (start.year == end.year) {
      return '${formatDayMonth(start)} - ${formatDayMonth(end)} ${end.year}';
    }

    return '${formatDayMonth(start)} ${start.year} - ${formatDayMonth(end)} ${end.year}';
  }

  @override
  Widget build(BuildContext context) {
    final String topTitle = item.isCurrent
        ? 'Siklus haid saat ini : ${item.cycleDurationDays} hari'
        : 'Siklus sebelumnya : ${item.cycleDurationDays} hari';

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap:
              onTap ??
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CycleItemBreakdownScreen(cycle: item),
                  ),
                );
              },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            topTitle,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w800,
                              color: _textBlack,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            _formatDateLabel(item),
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: _textGrey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(
                      Icons.chevron_right_rounded,
                      color: _textGrey,
                      size: 20,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      flex: math.max(1, item.periodDurationDays),
                      child: Container(
                        height: 4,
                        decoration: BoxDecoration(
                          color: _mensPink,
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      flex: 9,
                      child: Container(
                        height: 4,
                        decoration: BoxDecoration(
                          color: _follicularSoftBlue,
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      flex: 1,
                      child: Container(
                        height: 4,
                        decoration: BoxDecoration(
                          color: _ovulationPink,
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      flex: math.max(
                        2,
                        item.cycleDurationDays - (item.periodDurationDays + 10),
                      ),
                      child: Container(
                        height: 4,
                        decoration: BoxDecoration(
                          color: _lutealSoftBlue,
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        if (showDividerBelow)
          const Divider(height: 1, thickness: 0.8, color: _ultraSoftDivider),
      ],
    );
  }
}

class MyCycleDetailScreen extends StatefulWidget {
  final Map<String, dynamic>? questionnaireData;

  const MyCycleDetailScreen({super.key, this.questionnaireData});

  @override
  State<MyCycleDetailScreen> createState() => _MyCycleDetailScreenState();
}

class _MyCycleDetailScreenState extends State<MyCycleDetailScreen> {
  static const Color _whiteBlueTint = Color(0xFFF9FBFF);
  static const Color _cardWhite = Color(0xFFFFFFFF);
  static const Color _textBlack = Color(0xFF111111);
  static const Color _textGrey = Color(0xFF6B7280);
  static const Color _ultraSoftDivider = Color(0xFFF1F4F9);

  static const Color _mensPink = Color(0xFFFF3B8D);
  static const Color _follicularSoftBlue = Color(0xFFDCE7FF);
  static const Color _follicularAccent = Color(0xFF60A5FA);
  static const Color _ovulationPink = Color(0xFFFF85B8);
  static const Color _lutealSoftBlue = Color(0xFFEEF2FC);

  int? _parsePositiveInt(dynamic raw) {
    if (raw is int && raw > 0) return raw;
    if (raw is double && raw > 0) return raw.round();
    if (raw is String) {
      final match = RegExp(r'\d+').firstMatch(raw);
      if (match != null) {
        final parsed = int.tryParse(match.group(0)!);
        if (parsed != null && parsed > 0) return parsed;
      }
    }
    return null;
  }

  int _readQuestionnaireCycleDays(CycleSummaryRecord current) {
    final data = widget.questionnaireData;
    if (data != null) {
      for (final key in [
        'cycle_length',
        'cycleLength',
        'cycleDurationDays',
        'cycle_duration_days',
        'panjang_siklus',
        'durasi_siklus',
      ]) {
        final val = _parsePositiveInt(data[key]);
        if (val != null) return val.clamp(14, 90);
      }
    }
    return math.max(14, current.cycleDurationDays.clamp(1, 90));
  }

  int _readQuestionnairePeriodDays(CycleSummaryRecord current) {
    final data = widget.questionnaireData;
    if (data != null) {
      for (final key in [
        'period_length',
        'periodLength',
        'periodDurationDays',
        'period_duration_days',
        'durasi_haid',
        'panjang_haid',
      ]) {
        final val = _parsePositiveInt(data[key]);
        if (val != null) return val.clamp(1, 20);
      }
    }
    return current.periodDurationDays.clamp(1, 20);
  }

  (int dayInPhase, String phaseText) _resolvePhaseDayAndText(
    int activeDay,
    int periodDays,
    int follicularDays,
    int ovDay,
  ) {
    if (activeDay <= periodDays) {
      return (activeDay, 'siklus menstruasi');
    }
    if (activeDay < ovDay) {
      final int dayInFollicular = (activeDay - periodDays).clamp(
        1,
        follicularDays,
      );
      return (dayInFollicular, 'fase folikuler');
    }
    if (activeDay == ovDay) {
      return (1, 'hari ovulasi');
    }
    final int dayInLuteal = math.max(1, activeDay - ovDay);
    return (dayInLuteal, 'fase luteal');
  }

  @override
  Widget build(BuildContext context) {
    final cycles = MyCycleDataHelper.buildRecentCycles(
      widget.questionnaireData,
    );
    final current = cycles.firstWhere(
      (c) => c.isCurrent,
      orElse: () => cycles.first,
    );

    // 1. Rata-rata selama 6 bulan (maksimal 6 siklus terekam), terpisah dari input siklus saat ini
    final sixMonthCycles = cycles.take(6).toList();
    final int sixMonthCount = math.max(1, sixMonthCycles.length);

    final int avgCycleRounded =
        (sixMonthCycles.isEmpty
                ? 28
                : sixMonthCycles
                          .map((c) => c.cycleDurationDays)
                          .reduce((a, b) => a + b) /
                      sixMonthCount)
            .round()
            .clamp(14, 90);

    final int avgPeriodRounded =
        (sixMonthCycles.isEmpty
                ? 5
                : sixMonthCycles
                          .map((c) => c.periodDurationDays)
                          .reduce((a, b) => a + b) /
                      sixMonthCount)
            .round()
            .clamp(1, 20);

    final int avgOvulationDayRounded =
        (sixMonthCycles.isEmpty
                ? 14
                : sixMonthCycles
                          .map((c) => c.ovulationDayInCycle)
                          .reduce((a, b) => a + b) /
                      sixMonthCount)
            .round()
            .clamp(1, avgCycleRounded);

    // 2. Data Siklus Saat Ini murni dari inputan awal questionnaire user
    final int currentCycleDays = _readQuestionnaireCycleDays(current);
    final int currentPeriodDays = _readQuestionnairePeriodDays(current)
        .clamp(1, math.max(1, currentCycleDays - 11));
    const int follicularDays = 9;
    final int currentOvDay = currentPeriodDays + follicularDays + 1;
    final int currentLutealDays = math.max(1, currentCycleDays - currentOvDay);

    final DateTime today = MyCycleDataHelper.normalizeDate(DateTime.now());
    final int elapsedDays = (today.difference(current.startDate).inDays + 1)
        .clamp(1, currentCycleDays);
    final int activeDay =
        (current.isCurrent ? elapsedDays : current.cycleDurationDays).clamp(
          1,
          currentCycleDays,
        );

    final (int dayInPhase, String phaseText) = _resolvePhaseDayAndText(
      activeDay,
      currentPeriodDays,
      follicularDays,
      currentOvDay,
    );

    final DateTime nextPeriodDate = MyCycleDataHelper.normalizeDate(
      current.startDate.add(Duration(days: currentCycleDays)),
    );
    final int daysUntilNextPeriod = nextPeriodDate.difference(today).inDays;
    final String remainingDaysText = daysUntilNextPeriod > 0
        ? '$daysUntilNextPeriod hari lagi'
        : daysUntilNextPeriod == 0
        ? 'Haid dimulai hari ini'
        : '${daysUntilNextPeriod.abs()} hari yang lalu';

    final List<CycleSummaryRecord> historyItems = cycles.take(6).toList();

    return Scaffold(
      backgroundColor: _whiteBlueTint,
      appBar: AppBar(
        backgroundColor: _whiteBlueTint,
        foregroundColor: _textBlack,
        elevation: 0,
        title: Text(
          'Siklus Haid Saya',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 16.5,
            fontWeight: FontWeight.w800,
            color: _textBlack,
          ),
        ),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(18),
        children: [
          // 1. Card Ringkasan siklus haid (rata-rata selama 6 bulan, tanpa garis)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _cardWhite,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: _ultraSoftDivider, width: 1),
              boxShadow: [
                BoxShadow(
                  color: _textBlack.withValues(alpha: 0.03),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Ringkasan siklus haid',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: _textBlack,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _CenteredSummaryTile(
                        label: 'Rata-rata siklus',
                        value: '$avgCycleRounded hari',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _CenteredSummaryTile(
                        label: 'Rata-rata haid',
                        value: '$avgPeriodRounded hari',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _CenteredSummaryTile(
                        label: 'Rata-rata ovulasi',
                        value: 'Hari ke-$avgOvulationDayRounded',
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(child: SizedBox()),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // 2. Card Siklus Saat Ini (pure input questionnaire + buletan menyebar di dalam garis)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _cardWhite,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: _ultraSoftDivider, width: 1),
              boxShadow: [
                BoxShadow(
                  color: _textBlack.withValues(alpha: 0.03),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Siklus Saat Ini',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: _textBlack,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Hari ke-$dayInPhase dari $phaseText',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: _textGrey,
                  ),
                ),
                const SizedBox(height: 12),
                const Divider(
                  height: 1,
                  thickness: 0.8,
                  color: _ultraSoftDivider,
                ),
                const SizedBox(height: 14),

                // Garis siklus dengan buletan menyebar dari ujung ke ujung di dalam tiap fase
                _AllPhasesInsideDotsBar(
                  periodDays: currentPeriodDays,
                  follicularDays: follicularDays,
                  ovDay: currentOvDay,
                  lutealDays: currentLutealDays,
                  activeDay: activeDay,
                ),

                const SizedBox(height: 14),

                // Legenda fase (tanpa masa subur)
                Wrap(
                  spacing: 14,
                  runSpacing: 8,
                  children: const [
                    _LegendItem(color: _mensPink, label: 'Menstruasi'),
                    _LegendItem(
                      color: _follicularSoftBlue,
                      label: 'Fase Folikuler',
                      hasBorder: true,
                    ),
                    _LegendItem(color: _ovulationPink, label: 'Hari Ovulasi'),
                    _LegendItem(
                      color: _lutealSoftBlue,
                      label: 'Fase Luteal',
                      hasBorder: true,
                    ),
                  ],
                ),

                const SizedBox(height: 14),
                const Divider(
                  height: 1,
                  thickness: 0.8,
                  color: _ultraSoftDivider,
                ),

                _CurrentCycleInfoRow(
                  dotColor: _follicularAccent,
                  title: 'Masa subur',
                  dateValue:
                      '${CycleHistoryItemCard.formatDayMonth(current.fertileStartDate)} - ${CycleHistoryItemCard.formatDayMonth(current.fertileEndDate)}',
                ),
                const Divider(
                  height: 1,
                  thickness: 0.8,
                  color: _ultraSoftDivider,
                ),
                _CurrentCycleInfoRow(
                  dotColor: _ovulationPink,
                  title: 'Tanggal ovulasi diperkirakan',
                  dateValue: CycleHistoryItemCard.formatDayMonth(
                    current.ovulationDate,
                  ),
                ),
                const Divider(
                  height: 1,
                  thickness: 0.8,
                  color: _ultraSoftDivider,
                ),
                _CurrentCycleInfoRow(
                  dotColor: _mensPink,
                  title: 'Prediksi haid berikutnya',
                  dateValue: CycleHistoryItemCard.formatDayMonth(
                    nextPeriodDate,
                  ),
                  subNote: remainingDaysText,
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // 3. Card Riwayat Siklus
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: _cardWhite,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: _ultraSoftDivider, width: 1),
              boxShadow: [
                BoxShadow(
                  color: _textBlack.withValues(alpha: 0.03),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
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
                      'Riwayat Siklus',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: _textBlack,
                      ),
                    ),
                    Text(
                      '${historyItems.length} siklus',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: _textGrey,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                const Divider(
                  height: 1,
                  thickness: 0.8,
                  color: _ultraSoftDivider,
                ),
                ...List.generate(historyItems.length, (index) {
                  return CycleHistoryItemCard(
                    item: historyItems[index],
                    showDividerBelow: index < historyItems.length - 1,
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CenteredSummaryTile extends StatelessWidget {
  final String label;
  final String value;

  const _CenteredSummaryTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          label,
          textAlign: TextAlign.center,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF6B7280),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          textAlign: TextAlign.center,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 14.5,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF111111),
          ),
        ),
      ],
    );
  }
}

class _AllPhasesInsideDotsBar extends StatelessWidget {
  final int periodDays;
  final int follicularDays;
  final int ovDay;
  final int lutealDays;
  final int activeDay;

  const _AllPhasesInsideDotsBar({
    required this.periodDays,
    required this.follicularDays,
    required this.ovDay,
    required this.lutealDays,
    required this.activeDay,
  });

  Widget _buildSegmentWithDots({
    required int flex,
    required Color bgColor,
    required Color dotColor,
    required Color ringColor,
    required int startCycleDay,
    required int dayCount,
    Border? border,
  }) {
    return Expanded(
      flex: math.max(1, flex),
      child: Container(
        height: 26,
        padding: const EdgeInsets.symmetric(horizontal: 6),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(8),
          border: border,
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final double availWidth = constraints.maxWidth;
            final double dotSize = dayCount >= 10
                ? 4.5
                : dayCount >= 6
                ? 5.5
                : 6.5;
            final double todayOuterSize = 14;
            final double todayInnerSize = 6;

            return Row(
              mainAxisAlignment: dayCount == 1
                  ? MainAxisAlignment.center
                  : MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: List.generate(dayCount, (idx) {
                final int cycleDayNumber = startCycleDay + idx;
                final bool isTodayDot = cycleDayNumber == activeDay;

                // Jaga agar jika segmen sangat sempit untuk banyak titik, titik tetap muat rapi
                final double maxPerItem = availWidth / math.max(1, dayCount);
                final double effectiveDotSize = math.min(
                  dotSize,
                  math.max(3.5, maxPerItem * 0.65),
                );

                if (isTodayDot) {
                  final double outer = math.min(
                    todayOuterSize,
                    math.max(10, maxPerItem),
                  );
                  final double inner = math.max(4.5, outer * 0.43);

                  return Container(
                    width: outer,
                    height: outer,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFFFFFFFF),
                      border: Border.all(color: ringColor, width: 1.8),
                    ),
                    child: Center(
                      child: Container(
                        width: inner,
                        height: inner,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: ringColor,
                        ),
                      ),
                    ),
                  );
                }

                return Container(
                  width: effectiveDotSize,
                  height: effectiveDotSize,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: dotColor,
                  ),
                );
              }),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final int follicularStartDay = periodDays + 1;
    final int lutealStartDay = ovDay + 1;

    return Row(
      children: [
        // 1. Menstruasi: latar pink pekat, buletan putih agar terlihat jelas dan menyebar
        _buildSegmentWithDots(
          flex: periodDays,
          bgColor: const Color(0xFFFF3B8D),
          dotColor: const Color(0xFFFFFFFF).withValues(alpha: 0.9),
          ringColor: const Color(0xFFFF3B8D),
          startCycleDay: 1,
          dayCount: periodDays,
        ),
        const SizedBox(width: 4),
        // 2. Fase Folikuler: 9 hari setelah hari terakhir menstruasi
        _buildSegmentWithDots(
          flex: follicularDays,
          bgColor: const Color(0xFFDCE7FF),
          dotColor: const Color(0xFF60A5FA).withValues(alpha: 0.75),
          ringColor: const Color(0xFF3B82F6),
          startCycleDay: follicularStartDay,
          dayCount: follicularDays,
          border: Border.all(color: const Color(0xFFC7D7FA), width: 0.8),
        ),
        const SizedBox(width: 4),
        // 3. Hari Ovulasi: hari ke-10 setelah 9 hari fase folikuler
        _buildSegmentWithDots(
          flex: 2,
          bgColor: const Color(0xFFFF85B8),
          dotColor: const Color(0xFFFFFFFF).withValues(alpha: 0.9),
          ringColor: const Color(0xFFFF3B8D),
          startCycleDay: ovDay,
          dayCount: 1,
        ),
        const SizedBox(width: 4),
        // 4. Fase Luteal: dimulai setelah hari ovulasi
        _buildSegmentWithDots(
          flex: lutealDays,
          bgColor: const Color(0xFFEEF2FC),
          dotColor: const Color(0xFF93C5FD).withValues(alpha: 0.8),
          ringColor: const Color(0xFF60A5FA),
          startCycleDay: lutealStartDay,
          dayCount: lutealDays,
          border: Border.all(color: const Color(0xFFDEE5F7), width: 0.8),
        ),
      ],
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;
  final bool hasBorder;

  const _LegendItem({
    required this.color,
    required this.label,
    this.hasBorder = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 11,
          height: 11,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
            border: hasBorder
                ? Border.all(color: const Color(0xFFD5DDF0), width: 0.8)
                : null,
          ),
        ),
        const SizedBox(width: 5),
        Text(
          label,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF374151),
          ),
        ),
      ],
    );
  }
}

class _CurrentCycleInfoRow extends StatelessWidget {
  final Color dotColor;
  final String title;
  final String dateValue;
  final String? subNote;

  const _CurrentCycleInfoRow({
    required this.dotColor,
    required this.title,
    required this.dateValue,
    this.subNote,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(Icons.circle, size: 7.5, color: dotColor),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              title,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF6B7280),
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                dateValue,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF111111),
                ),
              ),
              if (subNote != null) ...[
                const SizedBox(height: 2),
                Text(
                  subNote!,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF6B7280),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
