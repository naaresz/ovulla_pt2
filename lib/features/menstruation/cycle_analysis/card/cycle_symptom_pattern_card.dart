import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ovulla/features/menstruation/cycle_analysis/cycle_analysis_models.dart';

class CycleSymptomPatternCard extends StatelessWidget {
  final CycleHistoryAnalysisData analysis;

  const CycleSymptomPatternCard({super.key, required this.analysis});

  static const Color _cardWhite = Color(0xFFFFFFFF);
  static const Color _textBlack = Color(0xFF111111);
  static const Color _textGrey = Color(0xFF6B7280);
  static const Color _ultraSoftDivider = Color(0xFFF1F4F9);
  static const Color _softPillBg = Color(0xFFF8FAFF);
  static const Color _accentPink = Color(0xFFFF3B8D);

  @override
  Widget build(BuildContext context) {
    final topThree = analysis.topSymptoms.take(3).toList();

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
                'Pola Gejala',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: _textBlack,
                ),
              ),
              Text(
                '3 gejala teratas',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: _textGrey,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Divider(height: 1, thickness: 0.8, color: _ultraSoftDivider),
          const SizedBox(height: 12),
          ...List.generate(topThree.length, (index) {
            final symptom = topThree[index];

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Container(
                            width: 22,
                            height: 22,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: const Color(0xFFFCE7F3),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              '${index + 1}',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w800,
                                color: _accentPink,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              symptom.symptomName,
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w800,
                                color: _textBlack,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${symptom.occurrenceCount}x dicatat',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: _textGrey,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: _softPillBg,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: _ultraSoftDivider, width: 0.8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _SymptomDetailLine(
                        label: 'Kapan sering dirasakan',
                        value: symptom.typicalTiming,
                      ),
                      const SizedBox(height: 8),
                      _SymptomDetailLine(
                        label: 'Kemungkinan penyebab',
                        value: symptom.causeExplanation,
                      ),
                      const SizedBox(height: 8),
                      _SymptomDetailLine(
                        label: 'Saran solusi',
                        value: symptom.practicalSolution,
                      ),
                    ],
                  ),
                ),
                if (index < topThree.length - 1) ...[
                  const SizedBox(height: 14),
                  const Divider(
                    height: 1,
                    thickness: 0.8,
                    color: _ultraSoftDivider,
                  ),
                  const SizedBox(height: 14),
                ],
              ],
            );
          }),
        ],
      ),
    );
  }
}

class _SymptomDetailLine extends StatelessWidget {
  final String label;
  final String value;

  const _SymptomDetailLine({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 11.5,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF111111),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 12,
            height: 1.5,
            fontWeight: FontWeight.w500,
            color: const Color(0xFF6B7280),
          ),
        ),
      ],
    );
  }
}