import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ovulla/core/enums/app_mode.dart';
import 'package:ovulla/features/home/presentation/widgets/cycle_hero_header.dart';
import 'package:ovulla/features/menstruation/pcos_screening/widgets/pcos_screening_home_card.dart';
import 'package:ovulla/features/promil/daili_guide/data/promil_daily_guidance_provider.dart';
import 'package:ovulla/features/promil/daili_guide/widgets/promil_daily_guidance_card.dart';
import 'package:ovulla/features/promil/pregnancy_guide/data/pregnancy_guide_calculator.dart';
import 'package:ovulla/features/promil/pregnancy_guide/models/pregnancy_guide_schedule.dart';
import 'package:ovulla/features/promil/pregnancy_guide/screens/pedoman_kehamilan_screen.dart';
import 'package:ovulla/features/promil/pregnancy_guide/widgets/pregnancy_guide_home_card.dart';
import 'package:ovulla/features/shared_features/articles/screens/article_list_screen.dart';

class PromilHomeScreen extends StatefulWidget {
  final Map<String, dynamic>? questionnaireData;
  final VoidCallback? onNotificationTap;
  final VoidCallback? onFertilityTap;

  const PromilHomeScreen({
    super.key,
    this.questionnaireData,
    this.onNotificationTap,
    this.onFertilityTap,
  });

  static const Color _navyBg = Color(0xFF4942E4);
  static const Color _sheetWhite = Color(0xFFFFFFFF);
  static const Color _textBlack = Color(0xFF111111);

  @override
  State<PromilHomeScreen> createState() => _PromilHomeScreenState();
}

class _PromilHomeScreenState extends State<PromilHomeScreen> {
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _selectedDate = DateTime(now.year, now.month, now.day);
  }

  DateTime _normalizeDate(DateTime d) => DateTime(d.year, d.month, d.day);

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

  void _openArticleList(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ArtikelPage(mode: AppMode.promil),
      ),
    );
  }

  void _openPedomanScreen(
    BuildContext context,
    PregnancyGuideSchedule schedule,
  ) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PedomanKehamilanScreen(schedule: schedule),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title,
        style: GoogleFonts.plusJakartaSans(
          fontSize: 18,
          fontWeight: FontWeight.w800,
          color: PromilHomeScreen._textBlack,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final activeDate = _normalizeDate(_selectedDate);

    final rawLastPeriod =
        widget.questionnaireData?['lastPeriodDate'] is DateTime
        ? widget.questionnaireData!['lastPeriodDate'] as DateTime
        : today;
    final normalizedLastPeriod = _normalizeDate(rawLastPeriod);

    final cycleLength = _parseCycleDays(
      widget.questionnaireData?['cycleLength'],
    );
    final periodLength = _parsePeriodDays(
      widget.questionnaireData?['periodDuration'],
    );

    final diffDays = activeDate.difference(normalizedLastPeriod).inDays;
    final cycleDay = ((diffDays % cycleLength) + cycleLength) % cycleLength + 1;
    final ovulationDay = 14.clamp(10, cycleLength - 2);

    final guidance = PromilDailyGuidanceProvider.forCycleDay(
      cycleDay: cycleDay,
      cycleLength: cycleLength,
      periodLength: periodLength,
      ovulationDay: ovulationDay,
    );

    final schedule = PregnancyGuideCalculator.calculate(
      selectedDate: activeDate,
      questionnaireData: widget.questionnaireData,
    );

    return ColoredBox(
      color: PromilHomeScreen._navyBg,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CycleHeroHeader(
              mode: AppMode.promil,
              questionnaireData: widget.questionnaireData,
              onFertilityTap: widget.onFertilityTap,
              onNotificationTap: widget.onNotificationTap,
              onDateSelected: (pickedDate) {
                setState(() => _selectedDate = pickedDate);
              },
            ),

            Transform.translate(
              offset: const Offset(0, -30),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: PromilHomeScreen._sheetWhite,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: PromilHomeScreen._navyBg.withValues(alpha: 0.12),
                      blurRadius: 20,
                      offset: const Offset(0, -4),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(18, 24, 18, 112),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSectionTitle('Ringkasan Harian'),
                      PromilDailyGuidanceCard(guidance: guidance),

                      const SizedBox(height: 18),
                      _buildSectionTitle('Screening PCOS'),
                      const PcosScreeningHomeCard(),

                      const SizedBox(height: 18),

                      // Header Panduan Kehamilan + Arrow
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Panduan Kehamilan',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                color: PromilHomeScreen._textBlack,
                              ),
                            ),
                            Material(
                              color: Colors.transparent,
                              child: InkWell(
                                onTap: () =>
                                    _openPedomanScreen(context, schedule),
                                borderRadius: BorderRadius.circular(999),
                                child: const Padding(
                                  padding: EdgeInsets.all(6),
                                  child: Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    size: 16,
                                    color: PromilHomeScreen._textBlack,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      PregnancyGuideHomeCard(schedule: schedule),

                      const SizedBox(height: 18),

                      // Header Wawasan untuk Anda + Arrow
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Wawasan untuk Anda',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: PromilHomeScreen._textBlack,
                            ),
                          ),
                          Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () => _openArticleList(context),
                              borderRadius: BorderRadius.circular(999),
                              child: const Padding(
                                padding: EdgeInsets.all(6),
                                child: Icon(
                                  Icons.arrow_forward_ios_rounded,
                                  size: 16,
                                  color: PromilHomeScreen._textBlack,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),

                      const WawasanUntukAndaCard(mode: AppMode.promil),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
