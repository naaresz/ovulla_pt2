import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ovulla/core/enums/app_mode.dart';
import 'package:ovulla/features/home/presentation/widgets/cycle_hero_header.dart';
import 'package:ovulla/features/menstruation/cycle_analysis/cycle_history_analysis_screen.dart';
import 'package:ovulla/features/menstruation/cycle_analysis/my_cycle_home_section.dart';
import 'package:ovulla/features/menstruation/my_cycle/my_cycle_home_section.dart';
import 'package:ovulla/features/shared_features/articles/screens/article_list_screen.dart';

class MenstruationHomeScreen extends StatefulWidget {
  final Map<String, dynamic>? questionnaireData;
  final VoidCallback? onStartSymptomTap;
  final VoidCallback? onNotificationTap;
  final VoidCallback? onFertilityTap;
  final VoidCallback? onStretchingTap;
  final VoidCallback? onMealMenuTap;

  const MenstruationHomeScreen({
    super.key,
    this.questionnaireData,
    this.onStartSymptomTap,
    this.onNotificationTap,
    this.onFertilityTap,
    this.onStretchingTap,
    this.onMealMenuTap,
  });

  static const Color _topGradDeep = Color(0xFF3E75B2);
  static const Color _sheetIceBlue = Color(0xFFF3F8FF);

  @override
  State<MenstruationHomeScreen> createState() => _MenstruationHomeScreenState();
}

class _MenstruationHomeScreenState extends State<MenstruationHomeScreen> {
  void _openAnalysisDetail(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CycleHistoryAnalysisScreen(
          questionnaireData: widget.questionnaireData,
        ),
      ),
    );
  }

  void _openArticleDetail(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ArtikelPage(mode: AppMode.menstruasi),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: MenstruationHomeScreen._topGradDeep,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CycleHeroHeader(
              mode: AppMode.menstruasi,
              questionnaireData: widget.questionnaireData,
              onFertilityTap: widget.onFertilityTap,
              onNotificationTap: widget.onNotificationTap,
            ),

            Transform.translate(
              offset: const Offset(0, -30),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: MenstruationHomeScreen._sheetIceBlue,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: MenstruationHomeScreen._topGradDeep.withValues(
                        alpha: 0.12,
                      ),
                      blurRadius: 20,
                      offset: const Offset(0, -4),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(18, 24, 18, 82),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MyCycleHomeSection(
                        questionnaireData: widget.questionnaireData,
                      ),

                      const SizedBox(height: 18),

                      // Header Analisis Siklus Saya
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Analisis Siklus Saya',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: MyCycleDataHelper.primaryPurple,
                            ),
                          ),
                          Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () => _openAnalysisDetail(context),
                              borderRadius: BorderRadius.circular(999),
                              child: const Padding(
                                padding: EdgeInsets.all(6),
                                child: Icon(
                                  Icons.arrow_forward_ios_rounded,
                                  size: 16,
                                  color: MyCycleDataHelper.primaryPurple,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),

                      CycleHistoryAnalysisInviteCard(
                        questionnaireData: widget.questionnaireData,
                      ),

                      const SizedBox(height: 18),

                      // Header Wawasan untuk Anda
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Wawasan untuk Anda',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: MyCycleDataHelper.primaryPurple,
                            ),
                          ),
                          Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () => _openArticleDetail(context),
                              borderRadius: BorderRadius.circular(999),
                              child: const Padding(
                                padding: EdgeInsets.all(6),
                                child: Icon(
                                  Icons.arrow_forward_ios_rounded,
                                  size: 16,
                                  color: MyCycleDataHelper.primaryPurple,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),

                      const WawasanUntukAndaCard(mode: AppMode.menstruasi),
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
