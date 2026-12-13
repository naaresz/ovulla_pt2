import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ovulla/core/enums/app_mode.dart';

class CycleHeroHeader extends StatefulWidget {
  final AppMode mode;
  final Map<String, dynamic>? questionnaireData;
  final VoidCallback? onFertilityTap;
  final VoidCallback? onNotificationTap;
  final VoidCallback? onPhaseInfoTap;
  final ValueChanged<DateTime>? onDateSelected;

  const CycleHeroHeader({
    super.key,
    required this.mode,
    this.questionnaireData,
    this.onFertilityTap,
    this.onNotificationTap,
    this.onPhaseInfoTap,
    this.onDateSelected,
  });

  @override
  State<CycleHeroHeader> createState() => _CycleHeroHeaderState();
}

class _CycleHeroHeaderState extends State<CycleHeroHeader> {
  static const Color _creamAccent = Color(0xFFFFFFC2);

  static const int _visibleDayCount = 8;
  late DateTime _realTimeToday;
  late List<DateTime> _daysWindow;
  late int _initialPage;
  late PageController _pageController;
  late DateTime _selectedDate;
  double _currentPage = 0;

  static const List<String> _shortDayNamesId = [
    'Sen',
    'Sel',
    'Rab',
    'Kam',
    'Jum',
    'Sab',
    'Min',
  ];

  @override
  void initState() {
    super.initState();
    _syncRealTimeDays();
    _pageController = PageController(
      initialPage: _initialPage,
      viewportFraction: 0.34,
    );
    _pageController.addListener(() {
      if (mounted && _pageController.hasClients) {
        setState(() {
          _currentPage = _pageController.page ?? _initialPage.toDouble();
        });
      }
    });
  }

  void _syncRealTimeDays() {
    final now = DateTime.now();
    _realTimeToday = DateTime(now.year, now.month, now.day);
    final int daysFromMonday = _realTimeToday.weekday - DateTime.monday;
    final DateTime monday = _realTimeToday.subtract(
      Duration(days: daysFromMonday),
    );
    _daysWindow = List.generate(
      _visibleDayCount,
      (index) => monday.add(Duration(days: index)),
    );
    _initialPage = daysFromMonday.clamp(0, _visibleDayCount - 1);
    _currentPage = _initialPage.toDouble();
    _selectedDate = _daysWindow[_initialPage];
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  DateTime _normalizeDate(DateTime d) => DateTime(d.year, d.month, d.day);

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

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

  String _twoDigits(int value) {
    final safe = value < 0 ? 0 : value;
    return safe.toString().padLeft(2, '0');
  }

  String _formatStackedPhaseTitle(String rawPhase) {
    final trimmed = rawPhase.trim();
    if (trimmed.startsWith('Fase ')) {
      final secondPart = trimmed.substring(5).trim();
      return 'Fase\n$secondPart';
    }
    return trimmed;
  }

  void _openPhaseDetail(
    BuildContext context, {
    required String phaseTitle,
    required String description,
    required int cycleDay,
    required int ovulationDay,
  }) {
    if (widget.onPhaseInfoTap != null) {
      widget.onPhaseInfoTap!();
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => _PhaseDetailPage(
          phaseTitle: phaseTitle,
          description: description,
          cycleDay: cycleDay,
          ovulationDay: ovulationDay,
        ),
      ),
    );
  }

  Widget _buildTopEightDayCarousel() {
    return SizedBox(
      height: 58,
      child: ShaderMask(
        shaderCallback: (Rect bounds) {
          return const LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              Colors.transparent,
              Colors.white,
              Colors.white,
              Colors.white,
            ],
            stops: [0.0, 0.16, 0.85, 1.0],
          ).createShader(bounds);
        },
        blendMode: BlendMode.dstIn,
        child: PageView.builder(
          controller: _pageController,
          itemCount: _daysWindow.length,
          physics: const BouncingScrollPhysics(),
          onPageChanged: (page) {
            final picked = _daysWindow[page];
            setState(() {
              _selectedDate = picked;
            });
            widget.onDateSelected?.call(picked);
          },
          itemBuilder: (context, index) {
            final dayDate = _daysWindow[index];
            final isToday = _isSameDay(dayDate, _realTimeToday);
            final distance = (_currentPage - index).abs().clamp(0.0, 1.5);
            final scale = (1.08 - (distance * 0.25)).clamp(0.78, 1.08);
            final opacity = (1.0 - (distance * 0.45)).clamp(0.32, 1.0);
            final isCenter = distance < 0.45;

            final topLabel = isToday
                ? 'Hari ini'
                : _shortDayNamesId[dayDate.weekday - DateTime.monday];
            final dayNumberText = '${dayDate.day}';

            return Transform.scale(
              scale: scale,
              child: Opacity(
                opacity: opacity,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    setState(() {
                      _selectedDate = dayDate;
                    });
                    widget.onDateSelected?.call(dayDate);
                    _pageController.animateToPage(
                      index,
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOutCubic,
                    );
                  },
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          topLabel,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: isCenter ? 11.5 : 10,
                            fontWeight: isCenter
                                ? FontWeight.w700
                                : FontWeight.w500,
                            color: isCenter
                                ? Colors.white
                                : Colors.white.withValues(alpha: 0.78),
                          ),
                        ),
                        const SizedBox(height: 1),
                        Text(
                          dayNumberText,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: isCenter ? 15 : 11.5,
                            fontWeight: isCenter
                                ? FontWeight.w700
                                : FontWeight.w500,
                            color: isCenter
                                ? Colors.white
                                : Colors.white.withValues(alpha: 0.78),
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                        const SizedBox(height: 3),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          width: isCenter ? 14 : 0,
                          height: 3,
                          decoration: BoxDecoration(
                            color: _creamAccent,
                            borderRadius: BorderRadius.circular(999),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final currentRealTime = DateTime(now.year, now.month, now.day);
    if (!_isSameDay(currentRealTime, _realTimeToday)) {
      _syncRealTimeDays();
    }

    final DateTime activeDate = _normalizeDate(_selectedDate);

    final DateTime rawLastPeriod =
        widget.questionnaireData?['lastPeriodDate'] is DateTime
        ? widget.questionnaireData!['lastPeriodDate'] as DateTime
        : _realTimeToday;
    final DateTime normalizedLastPeriod = _normalizeDate(rawLastPeriod);

    final int cycleLength = _parseCycleDays(
      widget.questionnaireData?['cycleLength'],
    );
    final int periodLength = _parsePeriodDays(
      widget.questionnaireData?['periodDuration'],
    );

    final int diffDays = activeDate.difference(normalizedLastPeriod).inDays;
    final int cycleDay =
        ((diffDays % cycleLength) + cycleLength) % cycleLength + 1;

    final int ovulationDay = 14.clamp(10, cycleLength - 2);
    final bool isHighFertility = cycleDay >= 10 && cycleDay <= 15;

    late final String phaseTitle;
    late final String statusLineOne;
    late final String statusLineTwo;
    late final String rightTopText;
    late final String? rightBottomLabel;
    late final String phaseDetailDescription;

    if (cycleDay <= periodLength) {
      phaseTitle = 'Fase Menstruasi';
      statusLineOne = 'Kamu sedang dalam';
      statusLineTwo = 'fase menstruasi.';
      rightTopText = '${_twoDigits(cycleDay)} Hari';
      rightBottomLabel = 'periode menstruasi';
      phaseDetailDescription = 'Lapisan dinding rahim meluruh dan keluar sebagai darah menstruasi. Hari pertama haid dihitung sebagai hari ke-1 siklus.';
    } else if (cycleDay < ovulationDay) {
      final int daysLeftToOvulation = ovulationDay - cycleDay;
      phaseTitle = 'Fase Folikuler';
      statusLineOne = 'Kamu memasuki';
      statusLineTwo = 'fase ovulasi.';
      rightTopText = '${_twoDigits(daysLeftToOvulation)} Hari';
      rightBottomLabel = 'menuju ovulasi';
      phaseDetailDescription = 'Tubuh mempersiapkan sel telur untuk matang menjelang ovulasi yang umumnya terjadi sekitar hari ke-14, dengan masa subur pada hari ke-10 hingga hari ke-15.';
    } else if (cycleDay == ovulationDay) {
      phaseTitle = 'Fase Ovulasi';
      statusLineOne = 'Kamu sedang dalam';
      statusLineTwo = 'fase ovulasi.';
      rightTopText = 'Hari ovulasi';
      rightBottomLabel = 'hari ke-${_twoDigits(cycleDay)} siklus';
      phaseDetailDescription = 'Sel telur dilepaskan dari ovarium. Ovulasi biasanya terjadi sekitar hari ke-14 dan berada di puncak masa subur (hari ke-10 hingga hari ke-15).';
    } else {
      final int daysLeftToPeriod = cycleLength - cycleDay;
      phaseTitle = 'Fase Luteal';
      statusLineOne = 'Kamu sedang dalam';
      statusLineTwo = 'fase pramenstruasi.';
      rightTopText = '${_twoDigits(daysLeftToPeriod)} Hari';
      rightBottomLabel = 'menuju menstruasi';
      phaseDetailDescription = 'Tubuh bersiap menyambut siklus berikutnya atau kemungkinan kehamilan setelah masa subur (hari ke-10 hingga hari ke-15) berlalu.';
    }

    final bool usePregnancyChanceLabel =
        widget.mode == AppMode.promil || widget.mode == AppMode.pencegahan;

    final String fertilityHeadline = usePregnancyChanceLabel
        ? (isHighFertility ? 'Peluang hamil tinggi' : 'Peluang hamil rendah')
        : (isHighFertility
              ? 'Tingkat kesuburan tinggi'
              : 'Tingkat kesuburan rendah');

    final stackedPhaseTitle = _formatStackedPhaseTitle(phaseTitle);

    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF9ACAF2),
            Color(0xFF7CB6EE),
            Color(0xFF5D98D6),
            Color(0xFF3E75B2),
          ],
          stops: [0.0, 0.35, 0.72, 1.0],
        ),
      ),
      child: SizedBox(
        width: double.infinity,
        child: SafeArea(
          bottom: false,
          child: Padding(
            // Bottom diperlebar menjadi 54 agar ada jarak yang lebih lega sebelum lengkungan sheet
            padding: const EdgeInsets.fromLTRB(18, 6, 18, 54),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: widget.onNotificationTap,
                        borderRadius: BorderRadius.circular(999),
                        child: const Padding(
                          padding: EdgeInsets.all(6),
                          child: Icon(
                            Icons.notifications_none_rounded,
                            size: 22,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                _buildTopEightDayCarousel(),
                const SizedBox(height: 18),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      flex: 6,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              stackedPhaseTitle,
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 30,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                                height: 1.08,
                                letterSpacing: -0.5,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              statusLineOne,
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w500,
                                color: Colors.white.withValues(alpha: 0.92),
                                height: 1.25,
                              ),
                            ),
                            Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: statusLineTwo,
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.white.withValues(
                                        alpha: 0.92,
                                      ),
                                      height: 1.25,
                                    ),
                                  ),
                                  WidgetSpan(
                                    alignment: PlaceholderAlignment.middle,
                                    child: GestureDetector(
                                      behavior: HitTestBehavior.opaque,
                                      onTap: () => _openPhaseDetail(
                                        context,
                                        phaseTitle: phaseTitle,
                                        description: phaseDetailDescription,
                                        cycleDay: cycleDay,
                                        ovulationDay: ovulationDay,
                                      ),
                                      child: const Padding(
                                        padding: EdgeInsets.only(left: 5),
                                        child: Icon(
                                          Icons.info_outline_rounded,
                                          size: 16,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      width: 1,
                      height: 114,
                      color: Colors.white.withValues(alpha: 0.38),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      flex: 5,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            rightTopText,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: rightTopText.contains('Hari') ? 27 : 21,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                              height: 1.08,
                              letterSpacing: -0.4,
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
                            ),
                          ),
                          if (rightBottomLabel != null) ...[
                            const SizedBox(height: 3),
                            Text(
                              rightBottomLabel,
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w500,
                                color: Colors.white.withValues(alpha: 0.92),
                                height: 1.25,
                              ),
                            ),
                          ],
                          const SizedBox(height: 8),
                          InkWell(
                            onTap: widget.onFertilityTap,
                            borderRadius: BorderRadius.circular(8),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 3),
                              child: Text.rich(
                                TextSpan(
                                  children: [
                                    TextSpan(
                                      text: fertilityHeadline,
                                      style: GoogleFonts.plusJakartaSans(
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.white,
                                        height: 1.3,
                                      ),
                                    ),
                                    const WidgetSpan(
                                      alignment: PlaceholderAlignment.middle,
                                      child: Padding(
                                        padding: EdgeInsets.only(left: 5),
                                        child: Icon(
                                          Icons.info_outline_rounded,
                                          size: 16,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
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
        ),
      ),
    );
  }
}

class _PhaseDetailPage extends StatelessWidget {
  final String phaseTitle;
  final String description;
  final int cycleDay;
  final int ovulationDay;

  const _PhaseDetailPage({
    required this.phaseTitle,
    required this.description,
    required this.cycleDay,
    required this.ovulationDay,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF3E75B2),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.white,
        title: Text(
          phaseTitle,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: Colors.white.withValues(alpha: 0.28)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$phaseTitle • Hari ke-$cycleDay',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  description,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 13.5,
                    height: 1.55,
                    color: Colors.white.withValues(alpha: 0.92),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Acuan siklus: hari ke-1 saat haid pertama, estimasi ovulasi sekitar hari ke-$ovulationDay, dan masa subur pada hari ke-10 hingga hari ke-15.',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12.5,
                    height: 1.5,
                    color: Colors.white.withValues(alpha: 0.8),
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
