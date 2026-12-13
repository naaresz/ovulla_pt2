import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ovulla/features/promil/pregnancy_guide/data/pregnancy_guide_education_data.dart';
import 'package:ovulla/features/promil/pregnancy_guide/models/pregnancy_guide_schedule.dart';
import 'package:ovulla/features/promil/pregnancy_guide/models/pregnancy_guide_topic.dart';
import 'package:ovulla/features/promil/pregnancy_guide/screens/pregnancy_guide_detail_screen.dart';
import 'package:ovulla/features/promil/pregnancy_guide/widgets/guide_date_strip.dart';
import 'package:ovulla/features/promil/pregnancy_guide/widgets/guide_section_card.dart';

class _SequentialAdviceItem {
  final IconData icon;
  final String title;
  final String description;

  const _SequentialAdviceItem({
    required this.icon,
    required this.title,
    required this.description,
  });
}

class PedomanKehamilanScreen extends StatefulWidget {
  final PregnancyGuideSchedule schedule;

  const PedomanKehamilanScreen({super.key, required this.schedule});

  @override
  State<PedomanKehamilanScreen> createState() => _PedomanKehamilanScreenState();
}

class _PedomanKehamilanScreenState extends State<PedomanKehamilanScreen> {
  static const Color _primaryBlue = Color(0xFF3E75B2);
  static const Color _sheetIceBlue = Color(0xFFF3F8FF);
  static const Color _softBlue = Color(0xFFE6EEFF);
  static const Color _titleBlack = Color(0xFF111111);
  static const Color _bodyGrey = Color(0xFF6B7280);
  static const Color _dividerColor = Color(0xFFE2EBF7);

  bool _intercourseReminderActive = false;

  static const List<String> _monthNamesId = [
    'Januari',
    'Februari',
    'Maret',
    'April',
    'Mei',
    'Juni',
    'Juli',
    'Agustus',
    'September',
    'Oktober',
    'November',
    'Desember',
  ];

  String _formatDateId(DateTime d) {
    return '${d.day} ${_monthNamesId[d.month - 1]} ${d.year}';
  }

  void _openTopicEducation(PregnancyGuideTopicType type) {
    final education = PregnancyGuideEducationData.getByType(type);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PregnancyGuideDetailScreen(education: education),
      ),
    );
  }

  void _toggleIntercourseReminder() {
    setState(() {
      _intercourseReminderActive = !_intercourseReminderActive;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        content: Text(
          _intercourseReminderActive
              ? 'Pengingat berhubungan diaktifkan mulai ${_formatDateId(widget.schedule.intercourseStartDate)}.'
              : 'Pengingat berhubungan dinonaktifkan.',
        ),
      ),
    );
  }

  List<_SequentialAdviceItem> _buildSequentialTodayAdvices(
    PregnancyGuideSchedule schedule,
  ) {
    return [
      const _SequentialAdviceItem(
        icon: Icons.thermostat_outlined,
        title: 'Ukur Suhu Basal Tubuh',
        description: 'Ukur suhu sebelum bangun tidur di pagi hari untuk memantau pola ovulasi.',
      ),
      const _SequentialAdviceItem(
        icon: Icons.water_drop_outlined,
        title: 'Pantau Lendir Serviks',
        description: 'Cek perubahan lendir serviks harian agar lebih mudah mengenali masa subur.',
      ),
      _SequentialAdviceItem(
        icon: Icons.science_outlined,
        title: 'Cek Tes LH & Tes hCG Sesuai Jadwal',
        description: schedule.todayShortAdvice,
      ),
    ];
  }

  Widget _buildSectionHeader({
    required String title,
    required VoidCallback onHelpTap,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 17,
            fontWeight: FontWeight.w800,
            color: _titleBlack,
          ),
        ),
        IconButton(
          onPressed: onHelpTap,
          visualDensity: VisualDensity.compact,
          icon: const Icon(
            Icons.help_outline_rounded,
            size: 20,
            color: _primaryBlue,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final schedule = widget.schedule;
    final sequentialAdvices = _buildSequentialTodayAdvices(schedule);

    return Scaffold(
      backgroundColor: _sheetIceBlue,
      appBar: AppBar(
        backgroundColor: _sheetIceBlue,
        elevation: 0,
        scrolledUnderElevation: 0,
        foregroundColor: _titleBlack,
        title: Text(
          'Pedoman kehamilan',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: _titleBlack,
          ),
        ),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 40),
        children: [
          // 1. Saran untuk Hari Ini
          _buildSectionHeader(
            title: 'Saran untuk Hari Ini',
            onHelpTap: () =>
                _openTopicEducation(PregnancyGuideTopicType.saranHariIni),
          ),
          const SizedBox(height: 6),
          for (int index = 0; index < sequentialAdvices.length; index++) ...[
            Builder(
              builder: (context) {
                final item = sequentialAdvices[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 38,
                        height: 38,
                        decoration: const BoxDecoration(
                          color: _softBlue,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(item.icon, size: 20, color: _primaryBlue),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${index + 1}. ${item.title}',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                color: _titleBlack,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              item.description,
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 12.5,
                                height: 1.4,
                                fontWeight: FontWeight.w500,
                                color: _bodyGrey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],

          const Padding(
            padding: EdgeInsets.symmetric(vertical: 14),
            child: Divider(height: 1, color: _dividerColor),
          ),

          // 2. Berhubungan
          _buildSectionHeader(
            title: 'Berhubungan',
            onHelpTap: () =>
                _openTopicEducation(PregnancyGuideTopicType.berhubungan),
          ),
          const SizedBox(height: 4),
          Text(
            'Tanggal peluang kehamilan tinggi',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: _bodyGrey,
            ),
          ),
          const SizedBox(height: 10),
          GuideDateStrip(dates: schedule.intercourseDates),
          const SizedBox(height: 14),
          _InfoKeyValueRow(
            label: 'Tanggal mulai berhubungan',
            value: _formatDateId(schedule.intercourseStartDate),
          ),
          const SizedBox(height: 6),
          _InfoKeyValueRow(
            label: 'Tanggal akhir berhubungan',
            value: _formatDateId(schedule.intercourseEndDate),
          ),
          const SizedBox(height: 12),
          Text(
            schedule.intercourseAdvice,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 12.5,
              height: 1.45,
              fontWeight: FontWeight.w500,
              color: _bodyGrey,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            schedule.intercourseFrequencyAdvice,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 12.5,
              height: 1.45,
              fontWeight: FontWeight.w500,
              color: _bodyGrey,
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _toggleIntercourseReminder,
              icon: Icon(
                _intercourseReminderActive
                    ? Icons.notifications_active_rounded
                    : Icons.notification_add_outlined,
                size: 18,
              ),
              label: Text(
                _intercourseReminderActive
                    ? 'Pengingat Berhubungan Aktif'
                    : 'Atur Pengingat Berhubungan',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: _intercourseReminderActive
                    ? _titleBlack
                    : _primaryBlue,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),

          const Padding(
            padding: EdgeInsets.symmetric(vertical: 14),
            child: Divider(height: 1, color: _dividerColor),
          ),

          // 3. Tes LH
          _buildSectionHeader(
            title: 'Tes LH',
            onHelpTap: () => _openTopicEducation(PregnancyGuideTopicType.tesLh),
          ),
          const SizedBox(height: 4),
          Text(
            'Jadwal tanggal pengujian LH',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: _bodyGrey,
            ),
          ),
          const SizedBox(height: 10),
          GuideDateStrip(dates: schedule.lhTestDates),
          const SizedBox(height: 14),
          _InfoKeyValueRow(
            label: 'Mulai pengujian',
            value: _formatDateId(schedule.lhStartDate),
          ),
          const SizedBox(height: 6),
          _InfoKeyValueRow(
            label: 'Akhir pengujian',
            value: _formatDateId(schedule.lhEndDate),
          ),
          const SizedBox(height: 12),
          Text(
            schedule.lhFrequencyAdvice,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 12.5,
              height: 1.45,
              fontWeight: FontWeight.w500,
              color: _bodyGrey,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            schedule.lhBestTimeAdvice,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 12.5,
              height: 1.45,
              fontWeight: FontWeight.w500,
              color: _bodyGrey,
            ),
          ),

          const Padding(
            padding: EdgeInsets.symmetric(vertical: 14),
            child: Divider(height: 1, color: _dividerColor),
          ),

          // 4. Tes hCG
          _buildSectionHeader(
            title: 'Tes hCG',
            onHelpTap: () =>
                _openTopicEducation(PregnancyGuideTopicType.tesHcg),
          ),
          const SizedBox(height: 4),
          Text(
            'Jadwal tanggal pengujian hCG',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: _bodyGrey,
            ),
          ),
          const SizedBox(height: 10),
          GuideDateStrip(dates: schedule.hcgTestDates),
          const SizedBox(height: 14),
          _InfoKeyValueRow(
            label: 'Mulai pengujian',
            value: _formatDateId(schedule.hcgStartDate),
          ),
          const SizedBox(height: 12),
          Text(
            schedule.hcgAccuracyAdvice,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 12.5,
              height: 1.45,
              fontWeight: FontWeight.w500,
              color: _bodyGrey,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            schedule.hcgUrineAdvice,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 12.5,
              height: 1.45,
              fontWeight: FontWeight.w500,
              color: _bodyGrey,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoKeyValueRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoKeyValueRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 12.5,
            fontWeight: FontWeight.w500,
            color: const Color(0xFF6B7280),
          ),
        ),
        Text(
          value,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 12.5,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF111111),
          ),
        ),
      ],
    );
  }
}
