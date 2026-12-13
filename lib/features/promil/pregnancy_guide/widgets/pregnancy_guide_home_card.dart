import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ovulla/features/promil/pregnancy_guide/models/pregnancy_guide_schedule.dart';

class _HomeActivityItem {
  final String title;
  final String subtitle;
  final String badgeText;
  final IconData icon;
  final Color cardColor;
  final Color iconBoxColor;
  final Color badgeColor;

  const _HomeActivityItem({
    required this.title,
    required this.subtitle,
    required this.badgeText,
    required this.icon,
    required this.cardColor,
    required this.iconBoxColor,
    required this.badgeColor,
  });
}

class PregnancyGuideHomeCard extends StatefulWidget {
  final PregnancyGuideSchedule schedule;

  const PregnancyGuideHomeCard({super.key, required this.schedule});

  @override
  State<PregnancyGuideHomeCard> createState() => _PregnancyGuideHomeCardState();
}

class _PregnancyGuideHomeCardState extends State<PregnancyGuideHomeCard> {
  static const Color _textBlack = Color(0xFF111111);
  static const Color _trackGrey = Color(0xFFE5E7EB);
  static const Color _progressFill = Color(0xFF111111);

  final Set<int> _completedIndices = <int>{};

  List<_HomeActivityItem> get _items => const [
    _HomeActivityItem(
      title: 'Cek Suhu Basal',
      subtitle: 'Ukur sebelum bangun tidur',
      badgeText: 'Pagi hari',
      icon: Icons.thermostat_rounded,
      cardColor: Color(0xFF2B67C3),
      iconBoxColor: Color(0xFF4D82D4),
      badgeColor: Color(0xFF1E4F9A),
    ),
    _HomeActivityItem(
      title: 'Lendir Serviks',
      subtitle: 'Pantau tekstur & elastisitas',
      badgeText: 'Hari ini',
      icon: Icons.water_drop_rounded,
      cardColor: Color(0xFF158467),
      iconBoxColor: Color(0xFF3A9D82),
      badgeColor: Color(0xFF0F664F),
    ),
  ];

  void _toggleItem(int index) {
    setState(() {
      if (_completedIndices.contains(index)) {
        _completedIndices.remove(index);
      } else {
        _completedIndices.add(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final items = _items;
    final int totalCount = items.length;
    final int completedCount = _completedIndices.length;
    final double progressValue = totalCount == 0
        ? 0.0
        : (completedCount / totalCount).clamp(0.0, 1.0);
    final int progressPercent = (progressValue * 100).round();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Progress bar aktivitas hari ini
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFF1F4F9), width: 1),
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
                    'Progres Aktivitas Hari Ini',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: _textBlack,
                    ),
                  ),
                  Text(
                    '$completedCount/$totalCount ($progressPercent%)',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: _textBlack,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  value: progressValue,
                  minHeight: 8,
                  backgroundColor: _trackGrey,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    _progressFill,
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),

        // Daftar kartu aktivitas (gaya foto 1, tanpa checkbox)
        ...List.generate(items.length, (index) {
          final item = items[index];
          final bool isDone = _completedIndices.contains(index);

          return Padding(
            padding: EdgeInsets.only(
              bottom: index == items.length - 1 ? 0 : 10,
            ),
            child: Material(
              color: item.cardColor,
              borderRadius: BorderRadius.circular(20),
              child: InkWell(
                onTap: () => _toggleItem(index),
                borderRadius: BorderRadius.circular(20),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 14,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: item.iconBoxColor,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        alignment: Alignment.center,
                        child: Icon(item.icon, color: Colors.white, size: 24),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              item.subtitle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w500,
                                color: Colors.white.withValues(alpha: 0.9),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: item.badgeColor,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          isDone ? 'Selesai' : item.badgeText,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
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
      ],
    );
  }
}
