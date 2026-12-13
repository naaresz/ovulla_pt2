import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ovulla/features/menstruation/cycle_analysis/cycle_history_analysis_screen.dart';

class CycleHistoryAnalysisInviteCard extends StatelessWidget {
  final Map<String, dynamic>? questionnaireData;

  const CycleHistoryAnalysisInviteCard({super.key, this.questionnaireData});

  static const Color _cardWhite = Color(0xFFFFFFFF);
  static const Color _textBlack = Color(0xFF111111);
  static const Color _textGrey = Color(0xFF6B7280);
  static const Color _dividerColor = Color(0xFFEDF1F7);
  static const Color _barSoftBlue = Color(0xFFB7CEF0);
  static const Color _barActiveBlue = Color(0xFF2B65C8);
  static const Color _badgeGreenBg = Color(0xFFE3F5EC);
  static const Color _badgeGreenText = Color(0xFF1E7E5A);
  static const Color _badgeAmberBg = Color(0xFFFEF3C7);
  static const Color _badgeAmberText = Color(0xFFB45309);

  static const List<String> _shortMonthsId = [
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

  int _parseCycleDays(dynamic rawCycle) {
    if (rawCycle is int && rawCycle > 0) return rawCycle;
    final text = rawCycle?.toString() ?? '';
    if (text.contains('21-28')) return 28;
    if (text.contains('21')) return 21;
    if (text.contains('35')) return 35;
    return 28;
  }

  int _parsePeriodDays(dynamic rawPeriod) {
    if (rawPeriod is int && rawPeriod > 0) return rawPeriod;
    final text = rawPeriod?.toString() ?? '';
    if (text.contains('1-2')) return 2;
    if (text.contains('3-5')) return 4;
    if (text.contains('6-7')) return 7;
    if (text.contains('7')) return 7;
    return 5;
  }

  List<_MonthBarPoint> _buildSixMonthBars(int avgCycleDays) {
    final now = DateTime.now();
    // Pola 6 bar seperti di foto: 5 bulan sebelumnya stabil, bulan aktif (ke-6) lebih pendek/berjalan
    final List<double> factors = [0.90, 0.95, 0.86, 0.90, 0.92, 0.45];

    return List.generate(6, (index) {
      final int monthOffset = index - 5; // -5..0
      final DateTime targetMonth = DateTime(
        now.year,
        now.month + monthOffset,
        1,
      );
      final int normalizedMonth = ((targetMonth.month - 1) % 12 + 12) % 12;
      final String monthLabel = _shortMonthsId[normalizedMonth];
      final int daysValue = math.max(
        1,
        (avgCycleDays * factors[index]).round(),
      );

      return _MonthBarPoint(
        label: monthLabel,
        value: daysValue,
        isLatest: index == 5,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final map = questionnaireData ?? const <String, dynamic>{};
    final int avgCycleDays = _parseCycleDays(map['cycleLength']);
    final int avgPeriodDays = _parsePeriodDays(map['periodDuration']);
    final bool isRegular = avgCycleDays >= 21 && avgCycleDays <= 35;
    final List<_MonthBarPoint> bars = _buildSixMonthBars(avgCycleDays);
    final int maxBarValue = bars.fold<int>(
      avgCycleDays,
      (prev, item) => math.max(prev, item.value),
    );

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => CycleHistoryAnalysisScreen(
                questionnaireData: questionnaireData,
              ),
            ),
          );
        },
        borderRadius: BorderRadius.circular(22),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: _cardWhite,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: _dividerColor, width: 1),
            boxShadow: [
              BoxShadow(
                color: _textBlack.withValues(alpha: 0.04),
                blurRadius: 14,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Bagian atas: 6 grafik bar 6 bulan
              SizedBox(
                height: 92,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: bars.map((bar) {
                    final double heightRatio =
                        (bar.value / math.max(1, maxBarValue)).clamp(0.24, 1.0);
                    return Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Expanded(
                            child: Align(
                              alignment: Alignment.bottomCenter,
                              child: FractionallySizedBox(
                                heightFactor: heightRatio,
                                widthFactor: 0.56,
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: bar.isLatest
                                        ? _barActiveBlue
                                        : _barSoftBlue,
                                    borderRadius: BorderRadius.circular(7),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            bar.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 11,
                              fontWeight: bar.isLatest
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                              color: _textGrey,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),

              const SizedBox(height: 14),
              const Divider(height: 1, color: _dividerColor),
              const SizedBox(height: 14),

              // Bagian bawah dibagi 2: kiri rata-rata siklus, kanan rata-rata durasi
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Rata-rata siklus',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w500,
                            color: _textGrey,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '$avgCycleDays hari',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: _textBlack,
                            height: 1.15,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: isRegular ? _badgeGreenBg : _badgeAmberBg,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            isRegular ? 'Teratur' : 'Kurang teratur',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: isRegular
                                  ? _badgeGreenText
                                  : _badgeAmberText,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Container(
                    width: 1,
                    height: 76,
                    margin: const EdgeInsets.symmetric(horizontal: 14),
                    color: _dividerColor,
                  ),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Rata-rata durasi',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w500,
                            color: _textGrey,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '$avgPeriodDays hari',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: _textBlack,
                            height: 1.15,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Lama haid',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: _textGrey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MonthBarPoint {
  final String label;
  final int value;
  final bool isLatest;

  const _MonthBarPoint({
    required this.label,
    required this.value,
    required this.isLatest,
  });
}
