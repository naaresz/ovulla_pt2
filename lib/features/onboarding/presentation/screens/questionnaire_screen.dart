import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ovulla/core/enums/app_mode.dart';
import 'package:ovulla/features/onboarding/presentation/widgets/question_step_widgets.dart';

class QuestionnaireScreen extends StatefulWidget {
  const QuestionnaireScreen({super.key});

  @override
  State<QuestionnaireScreen> createState() => _QuestionnaireScreenState();
}

class _QuestionnaireScreenState extends State<QuestionnaireScreen> {
  static const Color _textNavy = Color(0xFF1E3A5F);
  static const Color _softBlueAccent = Color(0xFF7EA8D8);

  final PageController _pageController = PageController();
  int _currentIndex = 0;

  late AppMode _selectedMode;
  bool _isInit = true;

  // Variabel Jawaban (4 pertanyaan utama)
  DateTime? _birthDate;
  DateTime? _lastPeriodDate;
  int? _cycleLength;
  int? _periodDuration;

  static const int _totalSteps = 4;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_isInit) {
      final args = ModalRoute.of(context)?.settings.arguments;
      _selectedMode = args is AppMode ? args : AppMode.menstruasi;
      _isInit = false;
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final bool isValid = _isCurrentStepValid();
    final bool isLastStep = _currentIndex == _totalSteps - 1;

    final Color buttonColor = isValid
        ? _textNavy
        : _softBlueAccent.withValues(alpha: 0.35);
    final Color buttonTextColor = isValid
        ? Colors.white
        : _textNavy.withValues(alpha: 0.45);

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        // Biru sangat lembut nyaris putih
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFFFFF), Color(0xFFF8FBFE), Color(0xFFEEF5FC)],
            stops: [0.0, 0.55, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header hanya tulisan "Ovulla"
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(
                        Icons.arrow_back_ios,
                        color: _textNavy,
                        size: 18,
                      ),
                      onPressed: () {
                        if (_currentIndex > 0) {
                          _pageController.previousPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        } else {
                          Navigator.pop(context);
                        }
                      },
                    ),
                    Expanded(
                      child: Text(
                        'Ovulla',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.plusJakartaSans(
                          color: _textNavy,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                    const SizedBox(width: 48),
                  ],
                ),
              ),

              // Garis progress terputus
              SegmentedProgressBar(
                currentStep: _currentIndex,
                totalSteps: _totalSteps,
              ),

              // Konten 4 pertanyaan saja
              Expanded(
                child: PageView(
                  controller: _pageController,
                  physics: const NeverScrollableScrollPhysics(),
                  onPageChanged: (index) =>
                      setState(() => _currentIndex = index),
                  children: [
                    // STEP 1: Tanggal Lahir (gulir vertikal tanpa card & tanpa keyboard)
                    BirthDateCardsStep(
                      title: 'Kapan tanggal lahirmu?',
                      subtitle:
                          'Gulir pilihan tanggal, bulan, dan tahun lahirmu.',
                      selectedDate: _birthDate,
                      minYear: 1950,
                      maxYear: now.year,
                      onDateChanged: (date) =>
                          setState(() => _birthDate = date),
                    ),

                    // STEP 2: Hari Terakhir Menstruasi
                    PeriodCalendarStep(
                      title: 'Kapan hari terakhir menstruasimu?',
                      subtitle: 'Pilih perkiraan tanggal hari pertama haid terakhirmu.',
                      selectedDate: _lastPeriodDate,
                      onDateSelected: (date) =>
                          setState(() => _lastPeriodDate = date),
                    ),

                    // STEP 3: Panjang Siklus (gulir vertikal 16..35)
                    NumberWheelStep(
                      title: 'Berapa lama biasanya siklus menstruasimu?',
                      subtitle: 'Gulir untuk memilih jarak dari hari pertama haid sampai hari pertama berikutnya (16–35 hari).',
                      minValue: 16,
                      maxValue: 35,
                      selectedValue: _cycleLength,
                      unitLabel: 'hari',
                      onChanged: (val) => setState(() => _cycleLength = val),
                    ),

                    // STEP 4: Durasi Haid (gulir vertikal 3..14)
                    NumberWheelStep(
                      title: 'Berapa lama durasi menstruasimu?',
                      subtitle: 'Gulir untuk memilih berapa hari darah haid biasanya keluar (3–14 hari).',
                      minValue: 3,
                      maxValue: 14,
                      selectedValue: _periodDuration,
                      unitLabel: 'hari',
                      onChanged: (val) => setState(() => _periodDuration = val),
                    ),
                  ],
                ),
              ),

              // Tombol Bawah
              Padding(
                padding: const EdgeInsets.all(24.0),
                child: SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: buttonColor,
                      disabledBackgroundColor: _softBlueAccent.withValues(
                        alpha: 0.25,
                      ),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(26),
                      ),
                    ),
                    onPressed: isValid ? _onNextPressed : null,
                    child: Text(
                      isLastStep ? 'Selesai' : 'Lanjut',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: buttonTextColor,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  bool _isCurrentStepValid() {
    if (_currentIndex == 0) return _birthDate != null;
    if (_currentIndex == 1) return _lastPeriodDate != null;
    if (_currentIndex == 2) return _cycleLength != null;
    if (_currentIndex == 3) return _periodDuration != null;
    return true;
  }

  void _onNextPressed() {
    if (_currentIndex < _totalSteps - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      final userQuestionnaireData = {
        'mode': _selectedMode,
        'birthDate': _birthDate,
        'lastPeriodDate': _lastPeriodDate,
        'cycleLength': _cycleLength,
        'periodDuration': _periodDuration,
      };

      if (_selectedMode == AppMode.promil) {
        Navigator.pushNamedAndRemoveUntil(
          context,
          '/home-promil',
          (route) => false,
          arguments: userQuestionnaireData,
        );
      } else if (_selectedMode == AppMode.pencegahan) {
        Navigator.pushNamedAndRemoveUntil(
          context,
          '/home-cegah',
          (route) => false,
          arguments: userQuestionnaireData,
        );
      } else {
        Navigator.pushNamedAndRemoveUntil(
          context,
          '/home-siklus',
          (route) => false,
          arguments: userQuestionnaireData,
        );
      }
    }
  }
}
