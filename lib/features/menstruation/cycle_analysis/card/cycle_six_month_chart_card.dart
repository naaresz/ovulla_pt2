import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ovulla/features/menstruation/cycle_analysis/cycle_analysis_models.dart';
import 'package:ovulla/features/menstruation/my_cycle/my_cycle_home_section.dart';

class CycleSixMonthChartCard extends StatelessWidget {
  final CycleHistoryAnalysisData analysis;

  const CycleSixMonthChartCard({super.key, required this.analysis});

  static const Color _cardWhite = Color(0xFFFFFFFF);
  static const Color _textBlack = Color(0xFF111111);
  static const Color _textGrey = Color(0xFF6B7280);
  static const Color _ultraSoftDivider = Color(0xFFF1F4F9);
  static const Color _barPink = Color(0xFFFF3B8D);
  static const Color _barSoftBlue = Color(0xFFDCE7FF);
  static const Color _barTrackBg = Color(0xFFF5F7FC);

  @override
  Widget build(BuildContext context) {
    final cycles = analysis.sixMonthCycles;
    final int maxVal = math.max(
      35,
      cycles.isEmpty
          ? 35
          : cycles.map((c) => c.cycleDurationDays).reduce(math.max),
    );

    return Container(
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
                'Grafik 6 Bulan Siklus',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: _textBlack,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: analysis.isOverallNormal
                      ? const Color(0xFFFCE7F3)
                      : const Color(0xFFE5ECFF),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  'Rata-rata ${analysis.averageCycleDays} hari',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: analysis.isOverallNormal
                        ? _barPink
                        : const Color(0xFF1D4ED8),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Bar chart 6 bulan siklus yang tercatat
          SizedBox(
            height: 176,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(cycles.length, (index) {
                final item = cycles[index];
                final int days = item.cycleDurationDays > 0
                    ? item.cycleDurationDays
                    : 28;
                final double ratio = (days / maxVal).clamp(0.18, 1.0);
                final String monthLabel =
                    MyCycleDataHelper.shortMonthsId[item.startDate.month - 1];
                final Color fillColor = item.isCurrent
                    ? _barPink
                    : _barSoftBlue;

                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          '${days}h',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: _textBlack,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Expanded(
                          child: Container(
                            width: double.infinity,
                            alignment: Alignment.bottomCenter,
                            decoration: BoxDecoration(
                              color: _barTrackBg,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: FractionallySizedBox(
                              heightFactor: ratio,
                              alignment: Alignment.bottomCenter,
                              child: Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: fillColor,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          monthLabel,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: _textGrey,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),

          const SizedBox(height: 14),
          const Divider(height: 1, thickness: 0.8, color: _ultraSoftDivider),
          const SizedBox(height: 12),

          // Penjelasan edukatif di bawah chart
          Text(
            'Makna Grafik & Edukasi Siklus',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 13.5,
              fontWeight: FontWeight.w800,
              color: _textBlack,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            analysis.chartEducationSummary,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 12.5,
              height: 1.55,
              fontWeight: FontWeight.w500,
              color: _textGrey,
            ),
          ),
        ],
      ),
    );
  }
}