import 'package:ovulla/features/contraception/daily_guide/model/pencegahan_daily_guidance.dart';

class PencegahanDailyGuidanceProvider {
  static PencegahanDailyGuidance forCycleDay({
    required int cycleDay,
    required int cycleLength,
    required int periodLength,
    required int ovulationDay,
  }) {
    final int fertileStart = (ovulationDay - 4).clamp(1, cycleLength);
    final int fertileEnd = (ovulationDay + 1).clamp(fertileStart, cycleLength);
    final int daysToNextCycle = (cycleLength - cycleDay).clamp(0, cycleLength);

    if (cycleDay <= periodLength) {
      return const PencegahanDailyGuidance(
        title: 'Jaga kenyamanan dan konsistensi perlindungan.',
        summary:
            'Peluang kehamilan saat haid tergolong rendah namun tetap mungkin terjadi. Pastikan jadwal kontrasepsi harian atau mingguan tetap rutin tanpa terlewat.',
      );
    }

    if (cycleDay < fertileStart) {
      return PencegahanDailyGuidance(
        title: 'Siapkan perlindungan sebelum masa subur tiba.',
        summary:
            'Masa subur diperkirakan mulai sekitar hari ke-$fertileStart. Cek ketersediaan kontrasepsi dan pastikan rutinitas perlindunganmu berjalan konsisten.',
      );
    }

    if (cycleDay >= fertileStart && cycleDay <= fertileEnd) {
      return PencegahanDailyGuidance(
        title: 'Waspada masa subur tinggi di fase ini.',
        summary:
            'Siklus berada di sekitar jendela subur (perkiraan ovulasi hari ke-$ovulationDay). Gunakan metode pencegahan kehamilan secara konsisten dan tepat sejak awal.',
      );
    }

    if (cycleDay <= cycleLength - 3) {
      return const PencegahanDailyGuidance(
        title: 'Pertahankan rutinitas pencegahan di fase luteal.',
        summary:
            'Jaga pola tidur dan hidrasi agar kondisi tubuh tetap stabil. Tetap jalankan perlindungan sesuai metode pilihanmu hingga siklus berikutnya.',
      );
    }

    return PencegahanDailyGuidance(
      title: 'Mendekati akhir siklus, tetap jaga rutinitas.',
      summary: daysToNextCycle == 0
          ? 'Hari perkiraan akhir siklus. Pantau jadwal haid berikutnya dan tetap gunakan perlindungan sesuai kebutuhan.'
          : 'Masih ada $daysToNextCycle hari menuju akhir siklus. Tetap patuhi jadwal kontrasepsi hingga jadwal haid berikutnya.',
    );
  }
}