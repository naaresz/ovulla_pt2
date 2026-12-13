import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const Color _kTextNavy = Color(0xFF1E3A5F);
const Color _kSubtextNavy = Color(0xFF5A7391);
const Color _kMutedWheelText = Color(0xFF9BB0C7);
const Color _kSoftBlueAccent = Color(0xFF7EA8D8);
const Color _kSelectedPillBg = Color(0xFF1E3A5F);

/// Progress bar terputus dengan tema lembut
class SegmentedProgressBar extends StatelessWidget {
  final int currentStep;
  final int totalSteps;

  const SegmentedProgressBar({
    super.key,
    required this.currentStep,
    required this.totalSteps,
  });

  @override
  Widget build(BuildContext context) {
    final inactiveColor = _kSoftBlueAccent.withValues(alpha: 0.22);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 6),
      child: Row(
        children: List.generate(totalSteps, (index) {
          final isFilled = index <= currentStep;
          return Expanded(
            child: Container(
              height: 5,
              margin: EdgeInsets.only(right: index == totalSteps - 1 ? 0 : 6),
              decoration: BoxDecoration(
                color: isFilled ? _kSoftBlueAccent : inactiveColor,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          );
        }),
      ),
    );
  }
}

/// Wheel gulir vertikal tanpa card dengan jumlah baris yang bisa diatur (misal 3 atau 5)
class _CleanWheel extends StatefulWidget {
  final int itemCount;
  final int initialIndex;
  final int? selectedIndex;
  final String Function(int index) labelBuilder;
  final ValueChanged<int> onSelectedIndexChanged;
  final double width;
  final double height;
  final double itemExtent;
  final double diameterRatio;
  final double selectedFontSize;
  final double normalFontSize;

  const _CleanWheel({
    required this.itemCount,
    required this.initialIndex,
    required this.selectedIndex,
    required this.labelBuilder,
    required this.onSelectedIndexChanged,
    required this.width,
    required this.height,
    required this.itemExtent,
    this.diameterRatio = 1.5,
    this.selectedFontSize = 21,
    this.normalFontSize = 16.5,
  });

  @override
  State<_CleanWheel> createState() => _CleanWheelState();
}

class _CleanWheelState extends State<_CleanWheel> {
  late final FixedExtentScrollController _controller;

  @override
  void initState() {
    super.initState();
    final safeInitial = widget.initialIndex.clamp(0, widget.itemCount - 1);
    _controller = FixedExtentScrollController(initialItem: safeInitial);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final activeIndex = widget.selectedIndex;

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: ListWheelScrollView.useDelegate(
        controller: _controller,
        itemExtent: widget.itemExtent,
        diameterRatio: widget.diameterRatio,
        perspective: 0.002,
        physics: const FixedExtentScrollPhysics(),
        onSelectedItemChanged: widget.onSelectedIndexChanged,
        childDelegate: ListWheelChildBuilderDelegate(
          childCount: widget.itemCount,
          builder: (context, index) {
            final isSelected = activeIndex == index;
            return Center(
              child: Text(
                widget.labelBuilder(index),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: isSelected
                      ? widget.selectedFontSize
                      : widget.normalFontSize,
                  fontWeight: isSelected ? FontWeight.w800 : FontWeight.w500,
                  color: isSelected ? _kTextNavy : _kMutedWheelText,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Step Tanggal Lahir: gulir vertikal 3 baris (Tanggal, Bulan, Tahun) di tengah tanpa card
class BirthDateCardsStep extends StatefulWidget {
  final String title;
  final String subtitle;
  final DateTime? selectedDate;
  final int minYear;
  final int maxYear;
  final ValueChanged<DateTime?> onDateChanged;

  const BirthDateCardsStep({
    super.key,
    required this.title,
    required this.subtitle,
    required this.selectedDate,
    this.minYear = 1950,
    this.maxYear = 2026,
    required this.onDateChanged,
  });

  @override
  State<BirthDateCardsStep> createState() => _BirthDateCardsStepState();
}

class _BirthDateCardsStepState extends State<BirthDateCardsStep> {
  static const List<String> _months = [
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

  int? _day;
  int? _month;
  int? _year;

  @override
  void initState() {
    super.initState();
    final d = widget.selectedDate;
    if (d != null) {
      _day = d.day;
      _month = d.month;
      _year = d.year;
    }
  }

  int _daysInMonth(int year, int month) {
    return DateTime(year, month + 1, 0).day;
  }

  void _emitDate({int? day, int? month, int? year}) {
    final nextDay = day ?? _day ?? 15;
    final nextMonth = month ?? _month ?? 6;
    final nextYear = year ?? _year ?? 1998;
    final maxDay = _daysInMonth(nextYear, nextMonth);
    final clampedDay = nextDay > maxDay ? maxDay : nextDay;

    _day = clampedDay;
    _month = nextMonth;
    _year = nextYear;

    if (mounted) {
      setState(() {});
    }
    widget.onDateChanged(DateTime(nextYear, nextMonth, clampedDay));
  }

  @override
  Widget build(BuildContext context) {
    final yearCount = widget.maxYear - widget.minYear + 1;
    final defaultYearIndex = (yearCount * 0.6).round().clamp(0, yearCount - 1);

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.title,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 25,
              fontWeight: FontWeight.w800,
              color: _kTextNavy,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            widget.subtitle,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 14.5,
              fontWeight: FontWeight.w500,
              color: _kSubtextNavy,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 68),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 310),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Center(
                          child: Text(
                            'Tanggal',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                              color: _kSubtextNavy,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 18),
                      Expanded(
                        child: Center(
                          child: Text(
                            'Bulan',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                              color: _kSubtextNavy,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 18),
                      Expanded(
                        child: Center(
                          child: Text(
                            'Tahun',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                              color: _kSubtextNavy,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: _CleanWheel(
                          width: double.infinity,
                          height: 174,
                          itemExtent: 58,
                          selectedFontSize: 21,
                          normalFontSize: 16.5,
                          itemCount: 31,
                          initialIndex: _day != null
                              ? (_day! - 1).clamp(0, 30)
                              : 14,
                          selectedIndex: _day != null
                              ? (_day! - 1).clamp(0, 30)
                              : null,
                          labelBuilder: (i) =>
                              (i + 1).toString().padLeft(2, '0'),
                          onSelectedIndexChanged: (i) => _emitDate(day: i + 1),
                        ),
                      ),
                      const SizedBox(width: 18),
                      Expanded(
                        child: _CleanWheel(
                          width: double.infinity,
                          height: 174,
                          itemExtent: 58,
                          selectedFontSize: 21,
                          normalFontSize: 16.5,
                          itemCount: 12,
                          initialIndex: _month != null
                              ? (_month! - 1).clamp(0, 11)
                              : 5,
                          selectedIndex: _month != null
                              ? (_month! - 1).clamp(0, 11)
                              : null,
                          labelBuilder: (i) => _months[i],
                          onSelectedIndexChanged: (i) =>
                              _emitDate(month: i + 1),
                        ),
                      ),
                      const SizedBox(width: 18),
                      Expanded(
                        child: _CleanWheel(
                          width: double.infinity,
                          height: 174,
                          itemExtent: 58,
                          selectedFontSize: 21,
                          normalFontSize: 16.5,
                          itemCount: yearCount,
                          initialIndex: _year != null
                              ? (_year! - widget.minYear).clamp(
                                  0,
                                  yearCount - 1,
                                )
                              : defaultYearIndex,
                          selectedIndex: _year != null
                              ? (_year! - widget.minYear).clamp(
                                  0,
                                  yearCount - 1,
                                )
                              : null,
                          labelBuilder: (i) => '${widget.minYear + i}',
                          onSelectedIndexChanged: (i) =>
                              _emitDate(year: widget.minYear + i),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Step gulir vertikal angka (5 opsi terlihat: 2 atas, 1 tengah, 2 bawah) tanpa card
class NumberWheelStep extends StatefulWidget {
  final String title;
  final String subtitle;
  final int minValue;
  final int maxValue;
  final int? selectedValue;
  final int? defaultValue;
  final String unitLabel;
  final ValueChanged<int> onChanged;

  const NumberWheelStep({
    super.key,
    required this.title,
    required this.subtitle,
    required this.minValue,
    required this.maxValue,
    required this.selectedValue,
    this.defaultValue,
    this.unitLabel = 'hari',
    required this.onChanged,
  });

  @override
  State<NumberWheelStep> createState() => _NumberWheelStepState();
}

class _NumberWheelStepState extends State<NumberWheelStep> {
  int get _itemCount => widget.maxValue - widget.minValue + 1;

  int _resolveNormalValue() {
    if (widget.defaultValue != null) {
      return widget.defaultValue!.clamp(widget.minValue, widget.maxValue);
    }
    if (widget.minValue <= 28 && widget.maxValue >= 28) {
      return 28;
    }
    if (widget.minValue <= 7 && widget.maxValue >= 7) {
      return 7;
    }
    return (widget.minValue + widget.maxValue) ~/ 2;
  }

  @override
  void initState() {
    super.initState();
    if (widget.selectedValue == null) {
      final normalVal = _resolveNormalValue();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && widget.selectedValue == null) {
          widget.onChanged(normalVal);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final activeValue = widget.selectedValue ?? _resolveNormalValue();
    final activeIndex = (activeValue - widget.minValue).clamp(
      0,
      _itemCount - 1,
    );

    // 5 item * 48px = 240px agar pas menampilkan 2 atas, 1 tengah, 2 bawah
    const double itemExtent = 48;
    const double wheelHeight = itemExtent * 5;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.title,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 25,
              fontWeight: FontWeight.w800,
              color: _kTextNavy,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            widget.subtitle,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 14.5,
              fontWeight: FontWeight.w500,
              color: _kSubtextNavy,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 36),
          Center(
            child: _CleanWheel(
              width: 220,
              height: wheelHeight,
              itemExtent: itemExtent,
              diameterRatio: 2.2,
              selectedFontSize: 23,
              normalFontSize: 17.5,
              itemCount: _itemCount,
              initialIndex: activeIndex,
              selectedIndex: activeIndex,
              labelBuilder: (index) =>
                  '${widget.minValue + index} ${widget.unitLabel}',
              onSelectedIndexChanged: (index) {
                widget.onChanged(widget.minValue + index);
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// Step Kalender untuk Hari Terakhir Menstruasi (HPHT)
class PeriodCalendarStep extends StatefulWidget {
  final String title;
  final String subtitle;
  final DateTime? selectedDate;
  final ValueChanged<DateTime> onDateSelected;

  const PeriodCalendarStep({
    super.key,
    required this.title,
    required this.subtitle,
    required this.selectedDate,
    required this.onDateSelected,
  });

  @override
  State<PeriodCalendarStep> createState() => _PeriodCalendarStepState();
}

class _PeriodCalendarStepState extends State<PeriodCalendarStep> {
  late DateTime _displayedMonth;

  static const List<String> _monthNames = [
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

  static const List<String> _dayHeaders = [
    'MIN',
    'SEN',
    'SEL',
    'RAB',
    'KAM',
    'JUM',
    'SAB',
  ];

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    final initial = widget.selectedDate ?? now;
    _displayedMonth = DateTime(initial.year, initial.month, 1);
  }

  void _changeMonth(int offset) {
    final now = DateTime.now();
    final maxMonth = DateTime(now.year, now.month, 1);
    final next = DateTime(
      _displayedMonth.year,
      _displayedMonth.month + offset,
      1,
    );
    if (next.isAfter(maxMonth)) return;
    setState(() {
      _displayedMonth = next;
    });
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final isCurrentMonth =
        _displayedMonth.year == now.year && _displayedMonth.month == now.month;

    final firstWeekdayIndex = _displayedMonth.weekday % 7;
    final totalDays = DateTime(
      _displayedMonth.year,
      _displayedMonth.month + 1,
      0,
    ).day;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.title,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 25,
              fontWeight: FontWeight.w800,
              color: _kTextNavy,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            widget.subtitle,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 14.5,
              fontWeight: FontWeight.w500,
              color: _kSubtextNavy,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: _kSoftBlueAccent.withValues(alpha: 0.25),
              ),
              boxShadow: [
                BoxShadow(
                  color: _kTextNavy.withValues(alpha: 0.05),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${_monthNames[_displayedMonth.month - 1]} ${_displayedMonth.year}',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 17.5,
                        fontWeight: FontWeight.w800,
                        color: _kTextNavy,
                      ),
                    ),
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.chevron_left,
                            color: _kTextNavy,
                          ),
                          onPressed: () => _changeMonth(-1),
                        ),
                        IconButton(
                          icon: Icon(
                            Icons.chevron_right,
                            color: isCurrentMonth
                                ? Colors.grey.shade300
                                : _kTextNavy,
                          ),
                          onPressed: isCurrentMonth
                              ? null
                              : () => _changeMonth(1),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: _dayHeaders
                      .map(
                        (d) => Expanded(
                          child: Center(
                            child: Text(
                              d,
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                color: _kSubtextNavy,
                              ),
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 10),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: firstWeekdayIndex + totalDays,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 7,
                    mainAxisSpacing: 6,
                    crossAxisSpacing: 4,
                  ),
                  itemBuilder: (context, index) {
                    if (index < firstWeekdayIndex) {
                      return const SizedBox.shrink();
                    }
                    final dayNumber = index - firstWeekdayIndex + 1;
                    final date = DateTime(
                      _displayedMonth.year,
                      _displayedMonth.month,
                      dayNumber,
                    );
                    final isFuture = date.isAfter(today);
                    final isSelected =
                        widget.selectedDate != null &&
                        _isSameDay(widget.selectedDate!, date);

                    return GestureDetector(
                      onTap: isFuture
                          ? null
                          : () => widget.onDateSelected(date),
                      child: Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? _kSelectedPillBg
                              : Colors.transparent,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '$dayNumber',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 15,
                            fontWeight: isSelected
                                ? FontWeight.w800
                                : FontWeight.w600,
                            color: isFuture
                                ? Colors.grey[300]
                                : (isSelected ? Colors.white : _kTextNavy),
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
