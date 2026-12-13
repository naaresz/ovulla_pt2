import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ovulla/features/menstruation/my_cycle/my_cycle_home_section.dart';

class CycleItemBreakdownScreen extends StatelessWidget {
  final CycleSummaryRecord cycle;

  const CycleItemBreakdownScreen({
    super.key,
    required this.cycle,
  });

  static const Color _primaryPurple = Color(0xFF4A073A);
  static const Color _pinkAccent = Color(0xFFFEA7EC);
  static const Color _creamAccent = Color(0xFFFFFFC2);

  bool get _isCycleNormal =>
      cycle.cycleDurationDays >= 21 && cycle.cycleDurationDays <= 35;

  @override
  Widget build(BuildContext context) {
    final bool isNormal = _isCycleNormal;

    return Scaffold(
      backgroundColor: const Color(0xFFFCFBFF),
      appBar: AppBar(
        backgroundColor: _primaryPurple,
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'Rincian Siklus Haid',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 17,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(18),
        children: [
          // a. Card Durasi haid
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: _primaryPurple.withValues(alpha: 0.12)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Durasi haid',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: _primaryPurple,
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    // Chart bulat multi-warna fase dengan angka durasi di tengah
                    SizedBox(
                      width: 106,
                      height: 106,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox(
                            width: 100,
                            height: 100,
                            child: CircularProgressIndicator(
                              value: 1,
                              strokeWidth: 11,
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                _creamAccent,
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 100,
                            height: 100,
                            child: CircularProgressIndicator(
                              value: 0.65,
                              strokeWidth: 11,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                _primaryPurple.withValues(alpha: 0.35),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 100,
                            height: 100,
                            child: CircularProgressIndicator(
                              value: (cycle.periodDurationDays /
                                      cycle.cycleDurationDays.clamp(1, 60))
                                  .clamp(0.12, 0.45),
                              strokeWidth: 11,
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                _pinkAccent,
                              ),
                            ),
                          ),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                '${cycle.cycleDurationDays}',
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w800,
                                  color: _primaryPurple,
                                ),
                              ),
                              Text(
                                'hari',
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: _primaryPurple.withValues(alpha: 0.7),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 16),

                    // Informasi durasi siklus & periode + label normal/tidak + tombol (i)
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: isNormal
                                      ? const Color(0xFFDCFCE7)
                                      : const Color(0xFFFEF3C7),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  isNormal ? 'Normal' : 'Tidak normal',
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w800,
                                    color: isNormal
                                        ? const Color(0xFF15803D)
                                        : const Color(0xFFB45309),
                                  ),
                                ),
                              ),
                              InkWell(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          const _CycleDurationExplanationPage(),
                                    ),
                                  );
                                },
                                borderRadius: BorderRadius.circular(999),
                                child: Container(
                                  width: 26,
                                  height: 26,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: _primaryPurple,
                                      width: 1.5,
                                    ),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    'i',
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w800,
                                      color: _primaryPurple,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Durasi siklus: ${cycle.cycleDurationDays} hari',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                              color: _primaryPurple,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Durasi periode haid: ${cycle.periodDurationDays} hari',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: _primaryPurple.withValues(alpha: 0.8),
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

          const SizedBox(height: 14),

          // b. Card periode haid, masa subur, dan tanggal ovulasi
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: _primaryPurple.withValues(alpha: 0.12)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Ringkasan Tanggal Fase',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w800,
                    color: _primaryPurple,
                  ),
                ),
                const SizedBox(height: 12),
                _DetailLine(
                  label: 'Periode haid',
                  value:
                      '${MyCycleDataHelper.formatShortDate(cycle.startDate)} - ${MyCycleDataHelper.formatShortDate(cycle.periodEndDate)}',
                ),
                const SizedBox(height: 8),
                _DetailLine(
                  label: 'Masa subur',
                  value:
                      '${MyCycleDataHelper.formatShortDate(cycle.fertileStartDate)} - ${MyCycleDataHelper.formatShortDate(cycle.fertileEndDate)}',
                ),
                const SizedBox(height: 8),
                _DetailLine(
                  label: 'Tanggal ovulasi',
                  value: MyCycleDataHelper.formatShortDate(cycle.ovulationDate),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailLine extends StatelessWidget {
  final String label;
  final String value;

  const _DetailLine({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF4A073A).withValues(alpha: 0.78),
          ),
        ),
        Text(
          value,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 13.5,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF4A073A),
          ),
        ),
      ],
    );
  }
}

class _CycleDurationExplanationPage extends StatelessWidget {
  const _CycleDurationExplanationPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCFBFF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF4A073A),
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'Penjelasan Durasi Siklus',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 17,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: const Color(0xFF4A073A).withValues(alpha: 0.12),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Apa itu durasi siklus haid?',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF4A073A),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Durasi siklus haid dihitung mulai dari hari pertama haid hingga hari sebelum haid berikutnya dimulai. Secara umum, rentang siklus pada orang dewasa berada di kisaran 21–35 hari, sedangkan durasi perdarahan menstruasi umumnya berlangsung 2–7 hari.',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF4A073A).withValues(alpha: 0.85),
                    height: 1.55,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Perubahan sesekali bisa dipengaruhi stres, kurang tidur, perubahan rutinitas, atau faktor hormonal. Bila terjadi perubahan berulang atau keluhan yang mengganggu, konsultasikan ke dokter obgyn.',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF4A073A).withValues(alpha: 0.78),
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}