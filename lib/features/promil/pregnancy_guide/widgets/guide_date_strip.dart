import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GuideDateStrip extends StatelessWidget {
  final List<DateTime> dates;
  final Color accentColor;

  const GuideDateStrip({
    super.key,
    required this.dates,
    this.accentColor = const Color(0xFF4942E4),
  });

  static const List<String> _shortDays = [
    'Sen',
    'Sel',
    'Rab',
    'Kam',
    'Jum',
    'Sab',
    'Min',
  ];

  static const List<String> _shortMonths = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'Mei',
    'Jun',
    'Jul',
    'Agu',
    'Sep',
    'Okt',
    'Nov',
    'Des',
  ];

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    return SizedBox(
      height: 76,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: dates.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final date = dates[index];
          final isToday =
              date.year == today.year &&
              date.month == today.month &&
              date.day == today.day;

          return Container(
            width: 58,
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 6),
            decoration: BoxDecoration(
              color: isToday ? accentColor : const Color(0xFFF5F7FF),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isToday
                    ? accentColor
                    : const Color(0xFF111111).withValues(alpha: 0.08),
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  _shortDays[date.weekday - DateTime.monday],
                  maxLines: 1,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 10.5,
                    height: 1.15,
                    fontWeight: FontWeight.w600,
                    color: isToday
                        ? Colors.white.withValues(alpha: 0.9)
                        : const Color(0xFF6B7280),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  '${date.day}',
                  maxLines: 1,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 15,
                    height: 1.15,
                    fontWeight: FontWeight.w800,
                    color: isToday ? Colors.white : const Color(0xFF111111),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  _shortMonths[date.month - 1],
                  maxLines: 1,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 10,
                    height: 1.15,
                    fontWeight: FontWeight.w600,
                    color: isToday
                        ? Colors.white.withValues(alpha: 0.85)
                        : const Color(0xFF6B7280),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
