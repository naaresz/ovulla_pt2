import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ovulla/core/enums/app_mode.dart';
import 'package:ovulla/features/contraception/daily_guide/data/pencegahan_daily_guidance_provider.dart';
import 'package:ovulla/features/contraception/daily_guide/widgets/pencegahan_daily_guidance_card.dart';
import 'package:ovulla/features/contraception/perlindungan_kehamilan/model/protection_plan.dart';
import 'package:ovulla/features/contraception/perlindungan_kehamilan/widgets/perlindungan_kehamilan_card.dart';
import 'package:ovulla/features/home/presentation/widgets/cycle_hero_header.dart';
import 'package:ovulla/features/shared_features/articles/screens/article_list_screen.dart';

class PencegahanHomeScreen extends StatefulWidget {
  final Map<String, dynamic>? questionnaireData;
  final VoidCallback? onNotificationTap;
  final VoidCallback? onFertilityTap;
  final VoidCallback? onOpenProtectionDetail;

  const PencegahanHomeScreen({
    super.key,
    this.questionnaireData,
    this.onNotificationTap,
    this.onFertilityTap,
    this.onOpenProtectionDetail,
  });

  static const Color _navyBg = Color(0xFF4942E4);
  static const Color _sheetWhite = Color(0xFFFFFFFF);
  static const Color _textBlack = Color(0xFF111111);

  @override
  State<PencegahanHomeScreen> createState() => _PencegahanHomeScreenState();
}

class _PencegahanHomeScreenState extends State<PencegahanHomeScreen> {
  late DateTime _selectedDate;
  ProtectionPlan? _activePlan;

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
        builder: (_) => const ArtikelPage(mode: AppMode.pencegahan),
      ),
    );
  }

  void _openProtectionDetail(BuildContext context) {
    if (widget.onOpenProtectionDetail != null) {
      widget.onOpenProtectionDetail!.call();
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => _PerlindunganDetailPage(
          initialPlan: _activePlan,
          onPlanUpdated: (updated) {
            setState(() => _activePlan = updated);
          },
        ),
      ),
    );
  }

  Widget _buildSectionHeader({
    required String title,
    required VoidCallback onArrowTap,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: PencegahanHomeScreen._textBlack,
          ),
        ),
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onArrowTap,
            borderRadius: BorderRadius.circular(999),
            child: const Padding(
              padding: EdgeInsets.all(6),
              child: Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: PencegahanHomeScreen._textBlack,
              ),
            ),
          ),
        ),
      ],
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

    final guidance = PencegahanDailyGuidanceProvider.forCycleDay(
      cycleDay: cycleDay,
      cycleLength: cycleLength,
      periodLength: periodLength,
      ovulationDay: ovulationDay,
    );

    return ColoredBox(
      color: PencegahanHomeScreen._navyBg,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CycleHeroHeader(
              mode: AppMode.pencegahan,
              questionnaireData: widget.questionnaireData,
              onFertilityTap: widget.onFertilityTap,
              onNotificationTap: widget.onNotificationTap,
              onDateSelected: (pickedDate) {
                setState(() => _selectedDate = _normalizeDate(pickedDate));
              },
            ),
            Transform.translate(
              offset: const Offset(0, -30),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: PencegahanHomeScreen._sheetWhite,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: PencegahanHomeScreen._navyBg.withValues(
                        alpha: 0.12,
                      ),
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
                      Text(
                        'Ringkasan Harian',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: PencegahanHomeScreen._textBlack,
                        ),
                      ),
                      const SizedBox(height: 10),
                      PencegahanDailyGuidanceCard(guidance: guidance),

                      const SizedBox(height: 18),
                      _buildSectionHeader(
                        title: 'Perlindungan Kehamilan',
                        onArrowTap: () => _openProtectionDetail(context),
                      ),
                      const SizedBox(height: 10),
                      PerlindunganKehamilanCard(
                        key: ValueKey(_activePlan),
                        initialPlan: _activePlan,
                        onPlanChanged: (plan) {
                          setState(() => _activePlan = plan);
                        },
                      ),

                      const SizedBox(height: 18),
                      _buildSectionHeader(
                        title: 'Wawasan untuk Anda',
                        onArrowTap: () => _openArticleList(context),
                      ),
                      const SizedBox(height: 10),
                      const WawasanUntukAndaCard(mode: AppMode.pencegahan),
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

class _PerlindunganDetailPage extends StatelessWidget {
  final ProtectionPlan? initialPlan;
  final ValueChanged<ProtectionPlan?> onPlanUpdated;

  const _PerlindunganDetailPage({
    required this.initialPlan,
    required this.onPlanUpdated,
  });

  static const Color _sheetBg = Color(0xFFF3F8FF);
  static const Color _titleBlack = Color(0xFF111111);
  static const Color _bodyGrey = Color(0xFF6B7280);
  static const Color _primaryPurple = Color(0xFF4942E4);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _sheetBg,
      appBar: AppBar(
        backgroundColor: _sheetBg,
        elevation: 0,
        scrolledUnderElevation: 0,
        foregroundColor: _titleBlack,
        title: Text(
          'Perlindungan Kehamilan',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: _titleBlack,
          ),
        ),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 32),
        children: [
          PerlindunganKehamilanCard(
            initialPlan: initialPlan,
            onPlanChanged: onPlanUpdated,
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Panduan Jadwal & Kepatuhan',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: _titleBlack,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Pil KB harian paling efektif jika diminum pada jam yang sama setiap hari. Untuk suntik KB, implan, atau IUD, jadwal berikutnya dihitung otomatis dari tanggal mulai dan interval yang dipilih.',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12.5,
                    height: 1.5,
                    fontWeight: FontWeight.w500,
                    color: _bodyGrey,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(
                      Icons.info_outline_rounded,
                      size: 16,
                      color: _primaryPurple,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Tekan tombol Ubah atau Ganti Metode pada kartu di atas untuk memperbarui jadwal.',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: _bodyGrey,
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
    );
  }
}
