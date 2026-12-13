import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ovulla/features/contraception/daily_guide/model/pencegahan_daily_guidance.dart';

class PencegahanDailyGuidanceCard extends StatelessWidget {
  final PencegahanDailyGuidance guidance;

  const PencegahanDailyGuidanceCard({super.key, required this.guidance});

  static const Color _cardBlue = Color(0xFFE6EEFF);
  static const Color _titleBlack = Color(0xFF111111);
  static const Color _bodyGrey = Color(0xFF6B7280);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _cardBlue,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: _titleBlack.withValues(alpha: 0.06)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            guidance.title,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: _titleBlack,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            guidance.summary,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
              color: _bodyGrey,
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }
}