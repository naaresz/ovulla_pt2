import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ovulla/core/enums/app_mode.dart';

class ProfileGoalCard extends StatelessWidget {
  final AppMode selectedMode;
  final ValueChanged<AppMode> onSelectMode;

  const ProfileGoalCard({
    super.key,
    required this.selectedMode,
    required this.onSelectMode,
  });

  static const Color _titleBlack = Color(0xFF111111);
  static const Color _pinkBox = Color(0xFFF9CBE9);
  static const Color _pinkActiveBorder = Color(0xFFD74782);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'My goal',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 14.5,
              fontWeight: FontWeight.w800,
              color: _titleBlack,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _GoalTile(
                  label: 'Program\nKehamilan',
                  icon: Icons.favorite_outline_rounded,
                  isSelected: selectedMode == AppMode.promil,
                  onTap: () => onSelectMode(AppMode.promil),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _GoalTile(
                  label: 'Pencegahan\nKehamilan',
                  icon: Icons.shield_outlined,
                  isSelected: selectedMode == AppMode.pencegahan,
                  onTap: () => onSelectMode(AppMode.pencegahan),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _GoalTile(
                  label: 'Siklus\nMenstruasi',
                  icon: Icons.water_drop_outlined,
                  isSelected: selectedMode == AppMode.menstruasi,
                  onTap: () => onSelectMode(AppMode.menstruasi),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _GoalTile extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _GoalTile({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  static const Color _titleBlack = Color(0xFF111111);
  static const Color _pinkBox = Color(0xFFF9CBE9);
  static const Color _pinkActiveBorder = Color(0xFFD74782);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Column(
        children: [
          Container(
            width: 68,
            height: 68,
            decoration: BoxDecoration(
              color: _pinkBox,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: isSelected ? _pinkActiveBorder : Colors.transparent,
                width: 2,
              ),
            ),
            child: Icon(
              icon,
              size: 28,
              color: isSelected ? _pinkActiveBorder : _titleBlack,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 11.5,
              height: 1.25,
              fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
              color: _titleBlack,
            ),
          ),
        ],
      ),
    );
  }
}