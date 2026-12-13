import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileHeaderCard extends StatelessWidget {
  final String name;
  final String email;
  final VoidCallback onEditTap;

  const ProfileHeaderCard({
    super.key,
    required this.name,
    required this.email,
    required this.onEditTap,
  });

  static const Color _titleBlack = Color(0xFF111111);
  static const Color _bodyGrey = Color(0xFF6B7280);
  static const Color _pinkSoft = Color(0xFFF9CBE9);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: _titleBlack.withValues(alpha: 0.06),
        ),
        boxShadow: [
          BoxShadow(
            color: _titleBlack.withValues(alpha: 0.04),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Material(
                color: const Color(0xFFF5F6FA),
                shape: const CircleBorder(),
                child: InkWell(
                  onTap: onEditTap,
                  customBorder: const CircleBorder(),
                  child: const Padding(
                    padding: EdgeInsets.all(8),
                    child: Icon(
                      Icons.edit_rounded,
                      size: 18,
                      color: _titleBlack,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Container(
            width: 86,
            height: 86,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _pinkSoft,
              border: Border.all(
                color: _titleBlack.withValues(alpha: 0.08),
                width: 2,
              ),
            ),
            child: const Icon(
              Icons.person_rounded,
              size: 44,
              color: Color(0xFF4A073A),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            name,
            textAlign: TextAlign.center,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 16.5,
              fontWeight: FontWeight.w800,
              color: _titleBlack,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            email,
            textAlign: TextAlign.center,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
              color: _bodyGrey,
            ),
          ),
        ],
      ),
    );
  }
}