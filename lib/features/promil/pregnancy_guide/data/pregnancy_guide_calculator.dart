import 'package:ovulla/features/promil/pregnancy_guide/models/pregnancy_guide_schedule.dart';

class PregnancyGuideCalculator {
  static DateTime _normalize(DateTime d) => DateTime(d.year, d.month, d.day);

  static int _parseCycleDays(dynamic rawCycle) {
    if (rawCycle is int && rawCycle > 0) return rawCycle;
    final text = rawCycle?.toString() ?? '';
    if (text.contains('21-28')) return 28;
    if (text.contains('21')) return 21;
    if (text.contains('35')) return 35;
    return 28;
  }

  static int _parsePeriodDays(dynamic rawPeriod) {
    if (rawPeriod is int && rawPeriod > 0) return rawPeriod;
    final text = rawPeriod?.toString() ?? '';
    if (text.contains('1-2')) return 2;
    if (text.contains('3-5')) return 4;
    if (text.contains('6-7')) return 7;
    if (text.contains('7')) return 7;
    return 5;
  }

  static PregnancyGuideSchedule calculate({
    required DateTime selectedDate,
    Map<String, dynamic>? questionnaireData,
  }) {
    final now = DateTime.now();
    final today = _normalize(now);
    final activeDate = _normalize(selectedDate);

    final rawLastPeriod = questionnaireData?['lastPeriodDate'] is DateTime
        ? questionnaireData!['lastPeriodDate'] as DateTime
        : today;
    final lastPeriod = _normalize(rawLastPeriod);

    final cycleLength = _parseCycleDays(questionnaireData?['cycleLength']);
    final periodLength = _parsePeriodDays(questionnaireData?['periodDuration']);

    final diffDays = activeDate.difference(lastPeriod).inDays;
    final cycleDay =
        ((diffDays % cycleLength) + cycleLength) % cycleLength + 1;

    // Awal siklus berjalan untuk kalender tanggal konkret
    final cycleOffset = (diffDays / cycleLength).floor();
    final currentCycleStart = lastPeriod.add(
      Duration(days: cycleOffset * cycleLength),
    );

    final ovulationDay = 14.clamp(10, cycleLength - 2);

    // 1. Saran hari ini (cek suhu basal, cairan serviks, tes hormon)
    late final String todayShortAdvice;
    late final String todayDetailAdvice;

    if (cycleDay <= periodLength) {
      todayShortAdvice = 'Catat hari haid dan istirahat cukup';
      todayDetailAdvice =
          'Ukur suhu basal tiap pagi sebelum bangun dari tempat tidur untuk membangun grafik awal siklus.';
    } else if (cycleDay < 10) {
      todayShortAdvice = 'Cek suhu basal pagi & pantau lendir serviks';
      todayDetailAdvice =
          'Lendir serviks mulai berubah lebih bening menjelang masa subur. Siapkan strip tes LH di rumah.';
    } else if (cycleDay >= 10 && cycleDay <= 15) {
      todayShortAdvice = 'Cek tes LH siang hari & jadwalkan berhubungan';
      todayDetailAdvice =
          'Peluang hamil sedang tinggi. Ukur suhu basal pagi hari dan amati lendir serviks yang licin seperti putih telur.';
    } else if (cycleDay <= cycleLength - 3) {
      todayShortAdvice = 'Pantau kenaikan suhu basal pasca-ovulasi';
      todayDetailAdvice =
          'Suhu basal yang bertahan tinggi menandakan ovulasi sudah lewat. Jaga pola tidur dan kurangi stres.';
    } else {
      todayShortAdvice = 'Siapkan tes hCG pagi hari jika haid terlambat';
      todayDetailAdvice =
          'Gunakan urine pertama di pagi hari saat mengecek tes kehamilan agar kadar hormon hCG lebih pekat.';
    }

    // 2. Berhubungan: masa peluang kehamilan tinggi (hari ke-10 s/d hari ke-15)
    final intercourseDates = List.generate(
      6,
      (i) => currentCycleStart.add(Duration(days: 9 + i)),
    );
    final intercourseStartDate = intercourseDates.first;
    final intercourseEndDate = intercourseDates.last;

    // 3. Tes LH: dimulai 2 hari sebelum masa subur hingga puncak ovulasi (hari ke-8 s/d hari ke-15)
    final lhTestDates = List.generate(
      8,
      (i) => currentCycleStart.add(Duration(days: 7 + i)),
    );
    final lhStartDate = lhTestDates.first;
    final lhEndDate = lhTestDates.last;

    // 4. Tes hCG: mulai hari perkiraan telat haid (hari ke-cycleLength s/d +3 hari)
    final hcgStartDate = currentCycleStart.add(Duration(days: cycleLength));
    final hcgTestDates = List.generate(
      4,
      (i) => hcgStartDate.add(Duration(days: i)),
    );

    return PregnancyGuideSchedule(
      cycleDay: cycleDay,
      cycleLength: cycleLength,
      ovulationDay: ovulationDay,
      todayShortAdvice: todayShortAdvice,
      todayDetailAdvice: todayDetailAdvice,
      intercourseDates: intercourseDates,
      intercourseStartDate: intercourseStartDate,
      intercourseEndDate: intercourseEndDate,
      intercourseAdvice:
          'Mulai berhubungan saat memasuki jendela subur (hari ke-10 siklus) dan lanjutkan hingga 1 hari setelah ovulasi (hari ke-15 siklus) karena sel telur bertahan sekitar 12–24 jam setelah dilepas.',
      intercourseFrequencyAdvice:
          'Disarankan berhubungan setiap 1–2 hari sekali (selang sehari atau setiap hari saat tes LH positif) agar kualitas dan jumlah sperma tetap optimal.',
      lhTestDates: lhTestDates,
      lhStartDate: lhStartDate,
      lhEndDate: lhEndDate,
      lhFrequencyAdvice:
          'Lakukan tes 1 kali setiap hari di jam yang sama. Jika garis tes mulai menebal mendekati garis kontrol, tingkatkan menjadi 2 kali sehari agar lonjakan LH tidak terlewat.',
      lhBestTimeAdvice:
          'Waktu terbaik menguji tes LH adalah pukul 10.00 pagi hingga 20.00 malam (hindari urine pertama bangun tidur dan kurangi minum 2 jam sebelum tes agar urine tidak terlalu encer).',
      hcgTestDates: hcgTestDates,
      hcgStartDate: hcgStartDate,
      hcgAccuracyAdvice:
          'Tes hCG paling akurat diuji mulai hari ke-${cycleLength + 1} siklus (hari pertama telat haid) atau sekitar 14 hari setelah ovulasi, karena pada waktu tersebut plasenta awal sudah memproduksi hormon hCG dalam kadar yang cukup terbaca oleh test pack.',
      hcgUrineAdvice:
          'Gunakan urine pertama di pagi hari tepat setelah bangun tidur karena konsentrasi hormon hCG berada pada titik paling pekat.',
    );
  }
}