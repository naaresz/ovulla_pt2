import 'package:ovulla/features/promil/daili_guide/models/promil_daily_guidance.dart';

class PromilDailyGuidanceProvider {
  static PromilDailyGuidance forCycleDay({
    required int cycleDay,
    required int cycleLength,
    required int periodLength,
    required int ovulationDay,
  }) {
    final int daysToTestHcg = (cycleLength - cycleDay).clamp(0, cycleLength);

    if (cycleDay <= periodLength) {
      return const PromilDailyGuidance(
        title: 'Fokus istirahat dan pemulihan tubuh.',
        summary:
            'Peluang hamil masih rendah. Jaga asupan zat besi dan tidur cukup. Tes LH, PDG, dan hCG belum diperlukan saat haid.',
      );
    }

    if (cycleDay < ovulationDay - 2) {
      return PromilDailyGuidance(
        title: 'Masa persiapan sel telur dimulai.',
        summary:
            'Peluang hamil masih rendah hingga sedang. Siapkan strip tes LH mulai hari ke-${ovulationDay - 2} agar tidak terlewat.',
      );
    }

    if (cycleDay >= ovulationDay - 2 && cycleDay < ovulationDay) {
      return const PromilDailyGuidance(
        title: 'Masa subur mendekat, peluang mulai naik.',
        summary:
            'Berhubungan rutin tiap 1–2 hari sekali dan cek tes LH di siang atau sore hari untuk menangkap lonjakan hormon.',
      );
    }

    if (cycleDay == ovulationDay) {
      return const PromilDailyGuidance(
        title: 'Peluang besar untuk hamil hari ini, berhubunganlah.',
        summary:
            'Puncak ovulasi saat sel telur siap dibuahi. Jika tes LH positif, ovulasi biasanya terjadi dalam 24–36 jam.',
      );
    }

    if (cycleDay == ovulationDay + 1) {
      return const PromilDailyGuidance(
        title: 'Masih di jendela subur, berhubunganlah jika sempat.',
        summary:
            'Peluang hamil masih cukup tinggi setelah ovulasi. Lonjakan LH mulai turun dan progesteron (PDG) mulai naik.',
      );
    }

    if (cycleDay <= cycleLength - 3) {
      return const PromilDailyGuidance(
        title: 'Fase penantian setelah ovulasi.',
        summary:
            'Jaga pola tidur dan hindari stres. Tes PDG sekitar 6–8 hari setelah ovulasi membantu memastikan ovulasi terjadi.',
      );
    }

    return PromilDailyGuidance(
      title: 'Mendekati akhir siklus, jaga kondisi tubuh.',
      summary: daysToTestHcg == 0
          ? 'Hari perkiraan siklus berakhir. Jika haid telat, cek tes hCG (paling akurat mulai hari telat haid atau ~14 hari setelah ovulasi).'
          : 'Masih ada $daysToTestHcg hari menuju akhir siklus. Jika haid telat nanti, cek tes hCG saat mulai terlambat haid.',
    );
  }
}