import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ovulla/features/menstruation/pcos_screening/screens/pcos_screening_screen.dart';

class PcosScreeningHomeCard extends StatelessWidget {
  const PcosScreeningHomeCard({super.key});

  static const Color _pinkCard = Color(0xFFFEA7EC);
  static const Color _titleBlack = Color(0xFF111111);
  static const Color _bodyGrey = Color(0xFF4B5563);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const PcosScreeningScreen(),
            ),
          );
        },
        borderRadius: BorderRadius.circular(24),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: _pinkCard,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: _titleBlack.withValues(alpha: 0.08),
            ),
            boxShadow: [
              BoxShadow(
                color: _titleBlack.withValues(alpha: 0.05),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.85),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.health_and_safety_outlined,
                  color: _titleBlack,
                  size: 22,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Cek Risiko PCOS Kamu',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: _titleBlack,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Jawab pertanyaan singkat seputar siklus dan gejala tubuh untuk mengenali risiko sejak dini.',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 12.5,
                        height: 1.4,
                        fontWeight: FontWeight.w500,
                        color: _bodyGrey,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Container(
                width: 34,
                height: 34,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.arrow_forward_rounded,
                  size: 18,
                  color: _titleBlack,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}