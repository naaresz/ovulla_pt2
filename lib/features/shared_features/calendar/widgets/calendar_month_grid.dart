import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ovulla/features/shared_features/calendar/models/menstrual_cycle_record.dart';

class CalendarMonthGrid extends StatelessWidget {
  final DateTime month;
  final DateTime selectedDate;
  final MenstrualCycleRecord record;
  final ValueChanged<DateTime> onDateTap;

  const CalendarMonthGrid({
    super.key,
    required this.month,
    required this.selectedDate,
    required this.record,
    required this.onDateTap,
  });

  static const Color _titleBlack = Color(0xFF111111);
  static const Color _bodyGrey = Color(0xFF6B7280);
  static const Color _periodPink = Color(0xFFFF52B8);
  static const Color _periodSoftBg = Color(0xFFFFE5F4);
  static const Color _fertileSoftBg = Color(0xFFEEEDFF);
  static const Color _fertileAccent = Color(0xFF4942E4);

  static const List<String> _dayHeaders = [
    'Sen',
    'Sel',
    'Rab',
    'Kam',
    'Jum',
    'Sab',
    'Min',
  ];

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final firstDayOfMonth = DateTime(month.year, month.month, 1);
    final daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    final leadingEmpty = firstDayOfMonth.weekday - 1; // Senin = 0, Minggu = 6

    final totalCells = leadingEmpty + daysInMonth;
    final rowCount = (totalCells / 7).ceil();

    return Column(
      children: [
        // Header hari (Sen - Min)
        Row(
          children: _dayHeaders
              .map(
                (day) => Expanded(
                  child: Center(
                    child: Text(
                      day,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: _bodyGrey,
                      ),
                    ),
                  ),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 10),

        // Grid tanggal dalam bulan
        Column(
          children: List.generate(rowCount, (rowIndex) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: List.generate(7, (colIndex) {
                  final cellIndex = rowIndex * 7 + colIndex;
                  final dayNumber = cellIndex - leadingEmpty + 1;

                  if (dayNumber < 1 || dayNumber > daysInMonth) {
                    return const Expanded(child: SizedBox(height: 44));
                  }

                  final cellDate = DateTime(month.year, month.month, dayNumber);
                  final isToday = cellDate == today;
                  final isSelected = cellDate == selectedDate;
                  final isPeriod = record.isPeriodDate(cellDate);
                  final isFertile = record.isFertileDate(cellDate);

                  Color bgColor = Colors.transparent;
                  Color textColor = _titleBlack;
                  Border? border;

                  if (isPeriod) {
                    bgColor = isSelected ? _periodPink : _periodSoftBg;
                    textColor = isSelected ? Colors.white : const Color(0xFFB81D74);
                  } else if (isFertile) {
                    bgColor = isSelected ? _fertileAccent : _fertileSoftBg;
                    textColor = isSelected ? Colors.white : _fertileAccent;
                  } else if (isSelected) {
                    bgColor = _titleBlack;
                    textColor = Colors.white;
                  }

                  if (isToday && !isSelected) {
                    border = Border.all(
                      color: isPeriod ? _periodPink : _fertileAccent,
                      width: 1.6,
                    );
                  }

                  return Expanded(
                    child: Center(
                      child: InkWell(
                        onTap: () => onDateTap(cellDate),
                        borderRadius: BorderRadius.circular(14),
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: bgColor,
                            borderRadius: BorderRadius.circular(14),
                            border: border,
                          ),
                          alignment: Alignment.center,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '$dayNumber',
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 13.5,
                                  fontWeight: isPeriod || isSelected || isToday
                                      ? FontWeight.w800
                                      : FontWeight.w600,
                                  color: textColor,
                                ),
                              ),
                              if (isPeriod)
                                Container(
                                  width: 5,
                                  height: 5,
                                  margin: const EdgeInsets.only(top: 2),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: isSelected
                                        ? Colors.white
                                        : _periodPink,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            );
          }),
        ),
      ],
    );
  }
}