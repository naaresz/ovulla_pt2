import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GuideSectionCard extends StatelessWidget {
  final String title;
  final Color backgroundColor;
  final VoidCallback onHelpTap;
  final Widget child;

  const GuideSectionCard({
    super.key,
    required this.title,
    required this.onHelpTap,
    required this.child,
    this.backgroundColor = Colors.white,
  });

  static const Color _titleBlack = Color(0xFF111111);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: _titleBlack.withValues(alpha: 0.08),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: _titleBlack,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              // Icon tanda tanya di dalam bulatan ala bubble text
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: onHelpTap,
                  borderRadius: BorderRadius.circular(999),
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: _titleBlack.withValues(alpha: 0.14),
                      ),
                    ),
                    child: const Icon(
                      Icons.help_outline_rounded,
                      size: 17,
                      color: _titleBlack,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}