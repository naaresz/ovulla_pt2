import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ovulla/core/enums/app_mode.dart';
import 'package:ovulla/features/shared_features/profile/models/user_profile_data.dart';
import 'package:ovulla/features/shared_features/profile/widgets/edit_profile_sheet.dart';
import 'package:ovulla/features/shared_features/profile/widgets/profile_goal_card.dart';
import 'package:ovulla/features/shared_features/profile/widgets/profile_header_card.dart';
import 'package:ovulla/features/shared_features/profile/widgets/profile_menu_card.dart';

class ProfileScreen extends StatefulWidget {
  final Map<String, dynamic>? questionnaireData;
  final AppMode currentMode;
  final ValueChanged<AppMode>? onModeChanged;
  final ValueChanged<Map<String, dynamic>>? onProfileDataUpdated;

  const ProfileScreen({
    super.key,
    this.questionnaireData,
    required this.currentMode,
    this.onModeChanged,
    this.onProfileDataUpdated,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const Color _titleBlack = Color(0xFF111111);
  static const Color _bodyGrey = Color(0xFF6B7280);
  static const Color _bgSoft = Color(0xFFFAF8FA);

  late UserProfileData _profile;

  @override
  void initState() {
    super.initState();
    _profile = UserProfileData.fromContext(
      questionnaireData: widget.questionnaireData,
      fallbackMode: widget.currentMode,
    );
  }

  @override
  void didUpdateWidget(covariant ProfileScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.currentMode != _profile.mode) {
      _profile = _profile.copyWith(mode: widget.currentMode);
    }
  }

  void _openEditSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => EditProfileSheet(
        profile: _profile,
        onSave: (updated) {
          setState(() => _profile = updated);
          widget.onProfileDataUpdated?.call(
            updated.toQuestionnaireMap(widget.questionnaireData),
          );
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              behavior: SnackBarBehavior.floating,
              content: Text('Data diri berhasil diperbarui.'),
            ),
          );
        },
      ),
    );
  }

  void _handleSelectMode(AppMode mode) {
    setState(() {
      _profile = _profile.copyWith(mode: mode);
    });
    widget.onModeChanged?.call(mode);
    widget.onProfileDataUpdated?.call(
      _profile.toQuestionnaireMap(widget.questionnaireData),
    );
  }

  void _showOptionInfo(String title, String message) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 22, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: _titleBlack,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                message,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13,
                  height: 1.5,
                  color: _bodyGrey,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final menuItems = [
      ProfileMenuItemData(
        icon: Icons.autorenew_rounded,
        title: 'Siklus dan Ovulasi',
        onTap: () => _showOptionInfo(
          'Siklus dan Ovulasi',
          'Panjang siklus saat ini: ${_profile.cycleLength} hari dengan durasi haid ${_profile.periodDuration} hari. Kamu bisa mengubahnya lewat tombol edit pada profil.',
        ),
      ),
      ProfileMenuItemData(
        icon: Icons.notifications_none_rounded,
        title: 'Notifikasi',
        onTap: () => _showOptionInfo(
          'Notifikasi',
          'Atur pengingat harian untuk pencatatan siklus, masa subur, jadwal tes hormon, dan waktu berhubungan.',
        ),
      ),
      ProfileMenuItemData(
        icon: Icons.show_chart_rounded,
        title: 'Grafik dan Laporan',
        onTap: () => _showOptionInfo(
          'Grafik dan Laporan',
          'Ringkasan riwayat siklus menstruasi, pola ovulasi, dan catatan harianmu tersusun otomatis berdasarkan data siklus.',
        ),
      ),
      ProfileMenuItemData(
        icon: Icons.help_outline_rounded,
        title: 'Bantuan',
        onTap: () => _showOptionInfo(
          'Bantuan',
          'Pusat informasi penggunaan aplikasi Ovulla serta panduan membaca fase siklus dan hasil skrining.',
        ),
      ),
      ProfileMenuItemData(
        icon: Icons.settings_outlined,
        title: 'Pengaturan Aplikasi',
        onTap: () => _showOptionInfo(
          'Pengaturan Aplikasi',
          'Kelola preferensi mode utama aplikasi, privasi akun, dan data profilmu di halaman ini.',
        ),
      ),
    ];

    return Scaffold(
      backgroundColor: _bgSoft,
      body: SafeArea(
        child: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(18, 16, 18, 112),
          children: [
            Center(
              child: Text(
                'Profil',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  color: _titleBlack,
                ),
              ),
            ),
            const SizedBox(height: 16),
            ProfileHeaderCard(
              name: _profile.name,
              email: _profile.email,
              onEditTap: _openEditSheet,
            ),
            const SizedBox(height: 14),
            ProfileGoalCard(
              selectedMode: _profile.mode,
              onSelectMode: _handleSelectMode,
            ),
            const SizedBox(height: 14),
            ProfileMenuCard(items: menuItems),
          ],
        ),
      ),
    );
  }
}