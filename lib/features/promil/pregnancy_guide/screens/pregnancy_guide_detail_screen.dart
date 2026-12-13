import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ovulla/features/promil/pregnancy_guide/models/pregnancy_guide_topic.dart';

class PregnancyGuideDetailScreen extends StatelessWidget {
  final PregnancyGuideEducation education;

  const PregnancyGuideDetailScreen({
    super.key,
    required this.education,
  });

  static const Color _navyBg = Color(0xFF4942E4);
  static const Color _titleBlack = Color(0xFF111111);
  static const Color _bodyGrey = Color(0xFF6B7280);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _navyBg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.white,
        title: Text(
          education.title,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 17,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(18, 24, 18, 40),
          children: [
            Text(
              education.title,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: _titleBlack,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              education.subtitle,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 13,
                height: 1.45,
                fontWeight: FontWeight.w500,
                color: _bodyGrey,
              ),
            ),
            const SizedBox(height: 18),

            _DetailBlock(
              heading: 'Apa itu?',
              body: education.whatIsIt,
            ),
            const SizedBox(height: 14),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F7FF),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: _titleBlack.withValues(alpha: 0.06),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Fungsi & Manfaat Utama',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w800,
                      color: _titleBlack,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ...education.functions.map(
                    (fn) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(top: 5),
                            child: Icon(
                              Icons.circle,
                              size: 6,
                              color: _titleBlack,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              fn,
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 12.5,
                                height: 1.45,
                                fontWeight: FontWeight.w500,
                                color: _bodyGrey,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            _DetailBlock(
              heading: 'Seberapa Penting?',
              body: education.importanceLevel,
            ),
            const SizedBox(height: 14),

            _DetailBlock(
              heading: 'Apakah Harus Dilakukan?',
              body: education.isItMandatory,
            ),
            const SizedBox(height: 14),

            _DetailBlock(
              heading: 'Tips & Waktu Terbaik',
              body: education.bestTimeAndTips,
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailBlock extends StatelessWidget {
  final String heading;
  final String body;

  const _DetailBlock({
    required this.heading,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFF111111).withValues(alpha: 0.08),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            heading,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 14.5,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF111111),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            body,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 12.5,
              height: 1.5,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF6B7280),
            ),
          ),
        ],
      ),
    );
  }
}