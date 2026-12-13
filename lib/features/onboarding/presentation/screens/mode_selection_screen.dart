import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ovulla/core/enums/app_mode.dart';
import 'package:ovulla/features/onboarding/presentation/widgets/mode_card.dart';

class ModeSelectionScreen extends StatefulWidget {
  const ModeSelectionScreen({super.key});

  @override
  State<ModeSelectionScreen> createState() => _ModeSelectionScreenState();
}

class _ModeSelectionScreenState extends State<ModeSelectionScreen> {
  AppMode? selected;

  void _selectAndNavigate(AppMode mode) {
    setState(() => selected = mode);

    Navigator.pushNamed(context, '/questionnaire', arguments: mode);
  }

  @override
  Widget build(BuildContext context) {
    final bool isAnySelected = selected != null;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        // Gradasi putih ke biru pucat seperti Foto 1
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFFFFFF),
              Color(0xFFF3F8FD),
              Color(0xFFDCEAF7),
              Color(0xFFC5DDF2),
            ],
            stops: [0.0, 0.35, 0.72, 1.0],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 32),
                Text(
                  'Pilih Mode',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF1E3A5F),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Sesuaikan pengalamanmu dengan tujuan utama saat ini',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF5A7391),
                  ),
                ),
                const SizedBox(height: 24),

                // Daftar Kartu Mode
                Expanded(
                  child: ListView(
                    physics: const BouncingScrollPhysics(),
                    children: [
                      // Mode Promil -> Gambar Love + Gradasi Pink lembut seperti Foto 2
                      ModeCard(
                        title: 'Program Kehamilan',
                        subtitle: 'Kenali masa subur & tingkatkan peluang',
                        illustrationType: ModeIllustrationType.love,
                        gradientColors: const [
                          Color(0xFFFF7EB6),
                          Color(0xFFFFA8D2),
                          Color(0xFFFFD6EA),
                        ],
                        glowColor: const Color(0xFFFFF0F7),
                        accentTextColor: const Color(0xFFC92A6D),
                        isSelected: selected == AppMode.promil,
                        isAnySelected: isAnySelected,
                        onTap: () => _selectAndNavigate(AppMode.promil),
                      ),
                      const SizedBox(height: 16),

                      // Mode Pencegahan -> Gambar Matahari + Gradasi Kuning-Oranye lembut
                      ModeCard(
                        title: 'Pencegahan Kehamilan',
                        subtitle: 'Pantau ovulasi dengan peluang lebih rendah',
                        illustrationType: ModeIllustrationType.sun,
                        gradientColors: const [
                          Color(0xFFFFB547),
                          Color(0xFFFFCE73),
                          Color(0xFFFFEAB8),
                        ],
                        glowColor: const Color(0xFFFFF9E6),
                        accentTextColor: const Color(0xFFC46B00),
                        isSelected: selected == AppMode.pencegahan,
                        isAnySelected: isAnySelected,
                        onTap: () => _selectAndNavigate(AppMode.pencegahan),
                      ),
                      const SizedBox(height: 16),

                      // Mode Menstruasi -> Gambar Bulan + Gradasi Biru-Ungu lembut
                      ModeCard(
                        title: 'Siklus Menstruasi',
                        subtitle: 'Pantau siklus, pola tubuh, & gejala bulanan',
                        illustrationType: ModeIllustrationType.moon,
                        gradientColors: const [
                          Color(0xFF6C7BFF),
                          Color(0xFF93A5FF),
                          Color(0xFFD0D9FF),
                        ],
                        glowColor: const Color(0xFFF0F3FF),
                        accentTextColor: const Color(0xFF3A49B8),
                        isSelected: selected == AppMode.menstruasi,
                        isAnySelected: isAnySelected,
                        onTap: () => _selectAndNavigate(AppMode.menstruasi),
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
