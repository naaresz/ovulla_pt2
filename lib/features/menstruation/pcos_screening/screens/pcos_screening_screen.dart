import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ovulla/features/menstruation/pcos_screening/data/pcos_screening_data.dart';
import 'package:ovulla/features/menstruation/pcos_screening/models/pcos_screening_result.dart';

class PcosScreeningScreen extends StatefulWidget {
  const PcosScreeningScreen({super.key});

  @override
  State<PcosScreeningScreen> createState() => _PcosScreeningScreenState();
}

class _PcosScreeningScreenState extends State<PcosScreeningScreen> {
  static const Color _navyBg = Color(0xFF4942E4);
  static const Color _titleBlack = Color(0xFF111111);
  static const Color _bodyGrey = Color(0xFF6B7280);
  static const Color _pinkSoft = Color(0xFFFFEBF9);
  static const Color _pinkAccent = Color(0xFFFEA7EC);

  int _currentIndex = 0;
  final Map<String, int> _answersByQuestionId = {};
  PcosScreeningResult? _result;

  void _selectOption(String questionId, int score) {
    setState(() {
      _answersByQuestionId[questionId] = score;
    });
  }

  void _goNext() {
    final questions = PcosScreeningData.questions;
    final currentQuestion = questions[_currentIndex];
    if (!_answersByQuestionId.containsKey(currentQuestion.id)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text('Pilih salah satu jawaban terlebih dahulu.'),
        ),
      );
      return;
    }

    if (_currentIndex < questions.length - 1) {
      setState(() => _currentIndex++);
    } else {
      setState(() {
        _result = PcosScreeningData.evaluate(_answersByQuestionId);
      });
    }
  }

  void _goBack() {
    if (_result != null) {
      setState(() => _result = null);
      return;
    }
    if (_currentIndex > 0) {
      setState(() => _currentIndex--);
    } else {
      Navigator.pop(context);
    }
  }

  void _restartScreening() {
    setState(() {
      _currentIndex = 0;
      _answersByQuestionId.clear();
      _result = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final questions = PcosScreeningData.questions;
    final currentQuestion = questions[_currentIndex];
    final selectedScore = _answersByQuestionId[currentQuestion.id];

    return Scaffold(
      backgroundColor: _navyBg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.white,
        leading: IconButton(
          onPressed: _goBack,
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: Text(
          'Skrining Risiko PCOS',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: _result != null
            ? _buildResultView(_result!)
            : _buildQuestionView(
                currentQuestionIndex: _currentIndex,
                totalQuestions: questions.length,
                questionText: currentQuestion.question,
                category: currentQuestion.category,
                options: currentQuestion.options,
                selectedScore: selectedScore,
                onSelect: (score) => _selectOption(currentQuestion.id, score),
                onNext: _goNext,
              ),
      ),
    );
  }

  Widget _buildQuestionView({
    required int currentQuestionIndex,
    required int totalQuestions,
    required String questionText,
    required String? category,
    required List options,
    required int? selectedScore,
    required ValueChanged<int> onSelect,
    required VoidCallback onNext,
  }) {
    final progress = (currentQuestionIndex + 1) / totalQuestions;

    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(18, 24, 18, 36),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Pertanyaan ${currentQuestionIndex + 1} dari $totalQuestions',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: _bodyGrey,
              ),
            ),
            if (category != null)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: _pinkSoft,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  category,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: _titleBlack,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 7,
            backgroundColor: const Color(0xFFF3F4F6),
            valueColor: const AlwaysStoppedAnimation<Color>(_navyBg),
          ),
        ),
        const SizedBox(height: 20),

        Text(
          questionText,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: _titleBlack,
            height: 1.3,
          ),
        ),
        const SizedBox(height: 16),

        ...List.generate(options.length, (idx) {
          final opt = options[idx];
          final isSelected = selectedScore == opt.score;

          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Material(
              color: isSelected ? _pinkSoft : const Color(0xFFF9FAFB),
              borderRadius: BorderRadius.circular(18),
              child: InkWell(
                onTap: () => onSelect(opt.score),
                borderRadius: BorderRadius.circular(18),
                child: Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: isSelected
                          ? _navyBg
                          : _titleBlack.withValues(alpha: 0.08),
                      width: isSelected ? 1.6 : 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        isSelected
                            ? Icons.radio_button_checked_rounded
                            : Icons.radio_button_off_rounded,
                        color: isSelected ? _navyBg : _bodyGrey,
                        size: 20,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          opt.label,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 13.5,
                            fontWeight:
                                isSelected ? FontWeight.w700 : FontWeight.w500,
                            color: _titleBlack,
                            height: 1.38,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),

        const SizedBox(height: 18),

        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: onNext,
            style: ElevatedButton.styleFrom(
              backgroundColor: _navyBg,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: Text(
              currentQuestionIndex == totalQuestions - 1
                  ? 'Lihat Hasil Skrining'
                  : 'Lanjut',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 14,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildResultView(PcosScreeningResult result) {
    final badgeText = switch (result.riskLevel) {
      PcosRiskLevel.tinggi => 'Risiko Tinggi',
      PcosRiskLevel.sedang => 'Risiko Menengah',
      PcosRiskLevel.rendah => 'Risiko Rendah',
    };

    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(18, 24, 18, 36),
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: _pinkSoft,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: _pinkAccent.withValues(alpha: 0.7),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '$badgeText • Skor ${result.totalScore}/${result.maxScore}',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                    color: _titleBlack,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                result.headline,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: _titleBlack,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                result.summary,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13,
                  height: 1.45,
                  fontWeight: FontWeight.w500,
                  color: _bodyGrey,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: _titleBlack.withValues(alpha: 0.08),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Langkah yang Perlu Dilakukan',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 15.5,
                  fontWeight: FontWeight.w800,
                  color: _titleBlack,
                ),
              ),
              const SizedBox(height: 12),
              ...List.generate(result.nextSteps.length, (i) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${i + 1}.',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          color: _navyBg,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          result.nextSteps[i],
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 13,
                            height: 1.45,
                            fontWeight: FontWeight.w500,
                            color: _bodyGrey,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),

        const SizedBox(height: 16),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFF3F4F6),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.info_outline_rounded,
                size: 20,
                color: _titleBlack,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  result.disclaimer,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12,
                    height: 1.45,
                    fontWeight: FontWeight.w600,
                    color: _bodyGrey,
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 18),

        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: _restartScreening,
            style: OutlinedButton.styleFrom(
              foregroundColor: _titleBlack,
              side: BorderSide(color: _titleBlack.withValues(alpha: 0.18)),
              padding: const EdgeInsets.symmetric(vertical: 13),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: Text(
              'Ulangi Skrining',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 13.5,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),
      ],
    );
  }
}