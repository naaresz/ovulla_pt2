import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ovulla/features/shared_features/calendar/models/menstrual_cycle_record.dart';
import 'package:ovulla/features/shared_features/calendar/widgets/calendar_month_grid.dart';
import 'package:ovulla/features/shared_features/calendar/widgets/edit_menstruation_sheet.dart';

class CalendarScreen extends StatefulWidget {
  final Map<String, dynamic>? questionnaireData;
  final ValueChanged<Map<String, dynamic>>? onCycleDataUpdated;

  const CalendarScreen({
    super.key,
    this.questionnaireData,
    this.onCycleDataUpdated,
  });

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  static const Color _titleBlack = Color(0xFF111111);
  static const Color _bodyGrey = Color(0xFF6B7280);
  static const Color _pinkAccent = Color(0xFFFF52B8);
  static const Color _navyAccent = Color(0xFF4942E4);

  static const List<String> _monthsId = [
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

  // Menampilkan 12 bulan (6 bulan sebelum bulan ini s/d 5 bulan sesudah bulan ini)
  static const int _monthCount = 12;
  static const int _currentMonthIndex = 6;

  late final List<DateTime> _months;
  late final PageController _pageController;
  late int _currentPage;
  late DateTime _selectedDate;
  late MenstrualCycleRecord _record;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final currentMonthStart = DateTime(now.year, now.month, 1);

    _months = List.generate(_monthCount, (i) {
      final offset = i - _currentMonthIndex;
      return DateTime(currentMonthStart.year, currentMonthStart.month + offset, 1);
    });

    _currentPage = _currentMonthIndex;
    _pageController = PageController(initialPage: _currentMonthIndex);
    _selectedDate = today;
    _record = MenstrualCycleRecord.fromQuestionnaire(widget.questionnaireData);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  String _formatMonthTitle(DateTime d) => '${_monthsId[d.month - 1]} ${d.year}';

  String _formatFullDate(DateTime d) =>
      '${d.day} ${_monthsId[d.month - 1]} ${d.year}';

  void _openManageMenstruationSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => EditMenstruationSheet(
        initialRecord: _record,
        initialDate: _selectedDate,
        onSave: (updatedRecord) {
          setState(() {
            _record = updatedRecord;
          });
          widget.onCycleDataUpdated?.call(
            updatedRecord.toQuestionnaireMap(widget.questionnaireData),
          );
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              behavior: SnackBarBehavior.floating,
              content: Text('Data menstruasi berhasil diperbarui.'),
            ),
          );
        },
      ),
    );
  }

  String _statusLabelForDate(DateTime date) {
    if (_record.isPeriodDate(date)) {
      return 'Tanggal Menstruasi';
    }
    if (_record.isFertileDate(date)) {
      return 'Perkiraan Masa Subur';
    }
    return 'Di luar Masa Haid & Subur';
  }

  @override
  Widget build(BuildContext context) {
    final activeMonth = _months[_currentPage];
    final statusText = _statusLabelForDate(_selectedDate);
    final isPeriod = _record.isPeriodDate(_selectedDate);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HEADER + KONTROL GESER BULAN
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Kalender',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: _titleBlack,
                    ),
                  ),
                  if (_currentPage != _currentMonthIndex)
                    TextButton(
                      onPressed: () {
                        _pageController.animateToPage(
                          _currentMonthIndex,
                          duration: const Duration(milliseconds: 260),
                          curve: Curves.easeOut,
                        );
                      },
                      child: Text(
                        'Bulan Ini',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: _navyAccent,
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // NAMA BULAN AKTIF + PANAH KIRI/KANAN
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: _currentPage > 0
                        ? () => _pageController.previousPage(
                              duration: const Duration(milliseconds: 240),
                              curve: Curves.easeOut,
                            )
                        : null,
                    icon: const Icon(Icons.chevron_left_rounded),
                    color: _titleBlack,
                  ),
                  Text(
                    _formatMonthTitle(activeMonth),
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: _titleBlack,
                    ),
                  ),
                  IconButton(
                    onPressed: _currentPage < _months.length - 1
                        ? () => _pageController.nextPage(
                              duration: const Duration(milliseconds: 240),
                              curve: Curves.easeOut,
                            )
                        : null,
                    icon: const Icon(Icons.chevron_right_rounded),
                    color: _titleBlack,
                  ),
                ],
              ),
            ),

            // PAGEVIEW 12 BULAN (BISA DI-SWIPE)
            SizedBox(
              height: 330,
              child: PageView.builder(
                controller: _pageController,
                itemCount: _months.length,
                physics: const BouncingScrollPhysics(),
                onPageChanged: (index) {
                  setState(() => _currentPage = index);
                },
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: CalendarMonthGrid(
                      month: _months[index],
                      selectedDate: _selectedDate,
                      record: _record,
                      onDateTap: (date) {
                        setState(() => _selectedDate = date);
                      },
                    ),
                  );
                },
              ),
            ),

            const Divider(height: 1, color: Color(0xFFEEEEEE)),

            // RINGKASAN TANGGAL TERPILIH & LEGENDA
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 112),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8F5F6),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: isPeriod ? _pinkAccent : _navyAccent,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _formatFullDate(_selectedDate),
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w800,
                                    color: _titleBlack,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '$statusText · Siklus ${_record.cycleLength} hari, Haid ${_record.periodDuration} hari',
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: _bodyGrey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        _LegendDot(
                          color: const Color(0xFFFFE5F4),
                          borderColor: _pinkAccent,
                          label: 'Menstruasi',
                        ),
                        const SizedBox(width: 18),
                        _LegendDot(
                          color: const Color(0xFFEEEDFF),
                          borderColor: _navyAccent,
                          label: 'Masa Subur',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Padding(
        padding: EdgeInsets.only(
          bottom: 84 + MediaQuery.of(context).padding.bottom,
        ),
        child: FloatingActionButton(
          onPressed: _openManageMenstruationSheet,
          backgroundColor: _pinkAccent,
          foregroundColor: Colors.white,
          elevation: 3,
          child: const Icon(Icons.add_rounded, size: 28),
        ),
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final Color borderColor;
  final String label;

  const _LegendDot({
    required this.color,
    required this.borderColor,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(5),
            border: Border.all(color: borderColor, width: 1.2),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF6B7280),
          ),
        ),
      ],
    );
  }
}