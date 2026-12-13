import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ovulla/features/menstruation/cycle_analysis/card/cycle_main_focus_card.dart';
import 'package:ovulla/features/menstruation/cycle_analysis/card/cycle_six_month_chart_card.dart';
import 'package:ovulla/features/menstruation/cycle_analysis/card/cycle_symptom_pattern_card.dart';
import 'package:ovulla/features/menstruation/cycle_analysis/cycle_analysis_models.dart';

class CycleHistoryAnalysisScreen extends StatelessWidget {
  final Map<String, dynamic>? questionnaireData;

  const CycleHistoryAnalysisScreen({super.key, this.questionnaireData});

  static const Color _whiteBlueTint = Color(0xFFF9FBFF);
  static const Color _textBlack = Color(0xFF111111);

  @override
  Widget build(BuildContext context) {
    final analysis = CycleHistoryAnalysisBuilder.build(questionnaireData);

    return Scaffold(
      backgroundColor: _whiteBlueTint,
      appBar: AppBar(
        backgroundColor: _whiteBlueTint,
        foregroundColor: _textBlack,
        elevation: 0,
        title: Text(
          'Analisis Riwayat Siklus Haid',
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
          CycleSixMonthChartCard(analysis: analysis),
          const SizedBox(height: 16),
          CycleMainFocusCard(analysis: analysis),
          const SizedBox(height: 16),
          CycleSymptomPatternCard(analysis: analysis),
        ],
      ),
    );
  }
}