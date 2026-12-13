import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ovulla/features/menstruation/cycle_analysis/cycle_analysis_models.dart';

class CycleMainFocusCard extends StatelessWidget {
  final CycleHistoryAnalysisData analysis;

  const CycleMainFocusCard({super.key, required this.analysis});

  static const Color _cardWhite = Color(0xFFFFFFFF);
  static const Color _textBlack = Color(0xFF111111);
  static const Color _textGrey = Color(0xFF6B7280);
  static const Color _ultraSoftDivider = Color(0xFFF1F4F9);
  static const Color _softNoteBg = Color(0xFFF8FAFF);
  static const Color _accentPink = Color(0xFFFF3B8D);
  static const Color _accentBlue = Color(0xFF2563EB);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _cardWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _ultraSoftDivider, width: 1),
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
          Text(
            'Fokus Utama',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: _textBlack,
            ),
          ),
          const SizedBox(height: 10),
          const Divider(height: 1, thickness: 0.8, color: _ultraSoftDivider),
          const SizedBox(height: 12),
          ...List.generate(analysis.mainFocuses.length, (index) {
            final MainFocusInsight item = analysis.mainFocuses[index];
            final Color badgeColor = item.isAlert ? _accentPink : _accentBlue;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 5),
                      child: Icon(Icons.circle, size: 7.5, color: badgeColor),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Text(
                                  item.title,
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w800,
                                    color: _textBlack,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 9,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: badgeColor.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  item.badgeText,
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w700,
                                    color: badgeColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            item.detailedExplanation,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 12.5,
                              height: 1.55,
                              fontWeight: FontWeight.w500,
                              color: _textGrey,
                            ),
                          ),
                          if (item.secondarySubheading != null &&
                              item.secondaryExplanation != null) ...[
                            const SizedBox(height: 10),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: _softNoteBg,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: _ultraSoftDivider,
                                  width: 0.8,
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.secondarySubheading!,
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w800,
                                      color: _textBlack,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    item.secondaryExplanation!,
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 12,
                                      height: 1.55,
                                      fontWeight: FontWeight.w500,
                                      color: _textGrey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
                if (index < analysis.mainFocuses.length - 1) ...[
                  const SizedBox(height: 14),
                  const Divider(
                    height: 1,
                    thickness: 0.8,
                    color: _ultraSoftDivider,
                  ),
                  const SizedBox(height: 14),
                ],
              ],
            );
          }),
        ],
      ),
    );
  }
}
