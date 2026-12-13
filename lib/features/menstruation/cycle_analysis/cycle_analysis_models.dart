import 'dart:math' as math;

import 'package:ovulla/features/menstruation/my_cycle/my_cycle_home_section.dart';

class MainFocusInsight {
  final String title;
  final String badgeText;
  final bool isAlert;
  final String detailedExplanation;
  final String? secondarySubheading;
  final String? secondaryExplanation;

  const MainFocusInsight({
    required this.title,
    required this.badgeText,
    required this.isAlert,
    required this.detailedExplanation,
    this.secondarySubheading,
    this.secondaryExplanation,
  });
}

class SymptomPatternItem {
  final String symptomName;
  final int occurrenceCount;
  final String typicalTiming;
  final String causeExplanation;
  final String practicalSolution;

  const SymptomPatternItem({
    required this.symptomName,
    required this.occurrenceCount,
    required this.typicalTiming,
    required this.causeExplanation,
    required this.practicalSolution,
  });
}

class CycleHistoryAnalysisData {
  final List<CycleSummaryRecord> sixMonthCycles;
  final double averageCycleDays;
  final int minCycleDays;
  final int maxCycleDays;
  final int irregularCycleCount;
  final int maxDelayDays;
  final bool isOverallNormal;
  final String chartEducationSummary;
  final List<MainFocusInsight> mainFocuses;
  final List<SymptomPatternItem> topSymptoms;

  const CycleHistoryAnalysisData({
    required this.sixMonthCycles,
    required this.averageCycleDays,
    required this.minCycleDays,
    required this.maxCycleDays,
    required this.irregularCycleCount,
    required this.maxDelayDays,
    required this.isOverallNormal,
    required this.chartEducationSummary,
    required this.mainFocuses,
    required this.topSymptoms,
  });
}

class CycleHistoryAnalysisBuilder {
  static CycleHistoryAnalysisData build(
    Map<String, dynamic>? questionnaireData,
  ) {
    final List<CycleSummaryRecord> allCycles =
        MyCycleDataHelper.buildRecentCycles(questionnaireData);
    // Urutkan kronologis dari siklus terlama ke terbaru dalam 6 siklus terakhir
    final List<CycleSummaryRecord> recentSix =
        allCycles.take(6).toList().reversed.toList();

    final List<int> durations = recentSix
        .map((c) => c.cycleDurationDays > 0 ? c.cycleDurationDays : 28)
        .toList();
    final List<int> safeDurations = durations.isEmpty ? <int>[28] : durations;

    final double avgCycle =
        safeDurations.reduce((a, b) => a + b) / safeDurations.length;
    final int minCycle = safeDurations.reduce(math.min);
    final int maxCycle = safeDurations.reduce(math.max);
    final double roundedAvg = double.parse(avgCycle.toStringAsFixed(1));

    // 1. Evaluasi durasi siklus: pendek (< 21), panjang (> 35), atau cenderung normal (21-35)
    String durationCategoryBadge;
    String durationDetailedText;
    bool durationIsAlert = false;

    if (roundedAvg < 21.0) {
      durationCategoryBadge = 'Cenderung Pendek';
      durationIsAlert = true;
      durationDetailedText =
          'Rata-rata durasi siklusmu dalam 6 siklus terakhir adalah $roundedAvg hari (rentang $minCycle–$maxCycle hari), yang tergolong lebih pendek dari rentang umum siklus menstruasi dewasa (21–35 hari). Secara edukasi, siklus yang lebih pendek bisa terjadi karena fase folikuler yang lebih singkat sehingga ovulasi berlangsung lebih awal, atau karena variasi alami tubuh. Jika pola ini berlangsung konsisten dan disertai haid yang sangat sering atau keluhan yang mengganggu, ada baiknya dipantau lebih saksama.';
    } else if (roundedAvg > 35.0) {
      durationCategoryBadge = 'Cenderung Panjang';
      durationIsAlert = true;
      durationDetailedText =
          'Rata-rata durasi siklusmu dalam 6 siklus terakhir adalah $roundedAvg hari (rentang $minCycle–$maxCycle hari), yang lebih panjang dari rentang umum siklus menstruasi dewasa (21–35 hari). Sebagai edukasi, siklus yang lebih panjang umumnya berkaitan dengan waktu ovulasi yang datang lebih lambat dari rata-rata. Kondisi ini bisa dipengaruhi fluktuasi hormon, stres, perubahan pola hidup, atau faktor kesuburan tertentu; bila sangat panjang atau jarak antar haid makin jauh, berkonsultasi dengan tenaga medis dapat membantu memberi kepastian.';
    } else {
      durationCategoryBadge = 'Cenderung Normal';
      durationIsAlert = false;
      durationDetailedText =
          'Rata-rata durasi siklusmu dalam 6 siklus terakhir adalah $roundedAvg hari (rentang $minCycle–$maxCycle hari). Angka ini berada di dalam rentang umum siklus menstruasi dewasa (21–35 hari). Sebagai edukasi, berada di rentang normal bukan berarti setiap bulan harus persis sama harinya—selisih 1–3 hari antar siklus masih tergolong wajar karena tubuh merespons ritme hormon harian, tidur, dan aktivitas.';
    }

    // 2. Evaluasi keteraturan berdasarkan catatan 6 siklus terakhir
    int irregularCount = 0;
    int maxDelayDays = 0;
    final int baselineCycle = safeDurations.first;

    for (int i = 0; i < safeDurations.length; i++) {
      final int d = safeDurations[i];
      final bool outsideNormalRange = d < 21 || d > 35;
      final bool bigJump =
          i > 0 && (d - safeDurations[i - 1]).abs() >= 4;
      if (outsideNormalRange || bigJump) {
        irregularCount++;
      }

      final int refPrev = i > 0 ? safeDurations[i - 1] : baselineCycle;
      if (d > refPrev) {
        maxDelayDays = math.max(maxDelayDays, d - refPrev);
      }
      if (d > 35) {
        maxDelayDays = math.max(maxDelayDays, d - 35);
      }
    }

    // Jika ada input eksplisit jumlah hari telat di questionnaireData, prioritaskan bila tersedia
    final int? explicitDelay = _readExplicitDelayDays(questionnaireData);
    if (explicitDelay != null) {
      maxDelayDays = explicitDelay;
    }

    final bool hasDelayedPeriod = maxDelayDays > 0;
    final String regularityBadge = irregularCount == 0
        ? 'Teratur (6 siklus)'
        : '${irregularCount}x tidak teratur';

    final String regularityDetailedText = irregularCount == 0
        ? 'Berdasarkan catatan 6 siklus terakhir, panjang siklusmu terlihat cukup teratur tanpa lonjakan durasi yang mencolok maupun penyimpangan jauh dari rentang 21–35 hari. Keteraturan ini menandakan pola pelepasan sel telur (ovulasi) dan fase luteal relatif konsisten. Tetap catat tanggal mulai haid setiap bulan agar tren kestabilan ini mudah dipantau.'
        : 'Berdasarkan catatan 6 siklus terakhir, ditemukan ${irregularCount}x siklus yang kurang teratur—baik karena durasinya berada di luar rentang umum 21–35 hari maupun karena selisih harinya cukup jauh dibanding siklus sebelumnya. Sebagai edukasi, siklus yang tidak teratur membuat perkiraan masa subur dan tanggal haid berikutnya menjadi kurang presisi karena waktu ovulasi dapat bergeser dari satu siklus ke siklus lain.';

    // 3. Apakah pernah telat haid + berapa hari + penjelasan kenapa bisa telat haid
    final String delayBadge = hasDelayedPeriod
        ? 'Pernah telat ($maxDelayDays hari)'
        : 'Tidak tercatat telat';

    final String delayPrimaryText = hasDelayedPeriod
        ? 'Berdasarkan catatan siklusmu, haid pernah mengalami keterlambatan hingga sekitar $maxDelayDays hari dibanding patokan siklus sebelumnya/rentang umum. Telat haid dalam beberapa hari sering kali berkaitan dengan ovulasi yang tertunda sehingga fase sebelum menstruasi ikut bergeser.'
        : 'Berdasarkan catatan 6 siklus terakhir, tidak terlihat adanya keterlambatan haid yang menonjol dibanding pola siklusmu (keterlambatan tercatat 0 hari). Meski demikian, haid tetap bisa bergeser sewaktu-waktu bila terjadi perubahan kondisi fisik atau emosional.';

    const String delayEducationHeading = 'Kenapa Kadang Bisa Telat Haid?';
    const String delayEducationBody =
        'Sebagai edukasi, menstruasi umumnya terjadi sekitar 12–16 hari setelah ovulasi. Jika ovulasi mundur karena tubuh mengalami stres fisik maupun emosional, kelelahan berat, kurang tidur, perubahan jadwal harian atau perjalanan jauh, fluktuasi berat badan, atau penyesuaian hormon, maka haid pun ikut datang lebih lambat. Apabila telat haid berlangsung cukup lama, berulang sering, atau disertai keluhan yang tidak biasa, pemeriksaan ke dokter dapat membantu mengetahui penyebab pastinya.';

    final bool isOverallNormal = !durationIsAlert && irregularCount == 0;

    final String chartEducationSummary =
        'Rata-rata durasi siklusmu selama 6 siklus terakhir adalah $roundedAvg hari (rentang $minCycle–$maxCycle hari). ${isOverallNormal ? 'Pola durasi ini berada di rentang umum (21–35 hari) dan relatif konsisten.' : 'Terdapat variasi atau durasi di luar rentang umum 21–35 hari yang perlu diperhatikan.'} Sebagai edukasi, grafik 6 bulan membantu melihat gambaran besar pola tubuhmu dalam setengah tahun terakhir—bukan sekadar satu siklus saja—sehingga kamu bisa mengenali kebiasaan tubuh dan perubahan yang mungkin muncul.';

    final List<MainFocusInsight> focuses = <MainFocusInsight>[
      MainFocusInsight(
        title: '1. Durasi Siklus',
        badgeText: durationCategoryBadge,
        isAlert: durationIsAlert,
        detailedExplanation: durationDetailedText,
      ),
      MainFocusInsight(
        title: '2. Keteraturan 6 Siklus Terakhir',
        badgeText: regularityBadge,
        isAlert: irregularCount > 0,
        detailedExplanation: regularityDetailedText,
      ),
      MainFocusInsight(
        title: '3. Riwayat Telat Haid',
        badgeText: delayBadge,
        isAlert: hasDelayedPeriod,
        detailedExplanation: delayPrimaryText,
        secondarySubheading: delayEducationHeading,
        secondaryExplanation: delayEducationBody,
      ),
    ];

    final List<String> extractedSymptoms = _extractSymptomsFromData(
      questionnaireData,
    );
    final List<SymptomPatternItem> symptoms = _buildTopThreeSymptoms(
      extractedSymptoms,
    );

    return CycleHistoryAnalysisData(
      sixMonthCycles: recentSix,
      averageCycleDays: roundedAvg,
      minCycleDays: minCycle,
      maxCycleDays: maxCycle,
      irregularCycleCount: irregularCount,
      maxDelayDays: maxDelayDays,
      isOverallNormal: isOverallNormal,
      chartEducationSummary: chartEducationSummary,
      mainFocuses: focuses,
      topSymptoms: symptoms,
    );
  }

  static int? _readExplicitDelayDays(Map<String, dynamic>? data) {
    if (data == null) return null;
    for (final String key in <String>[
      'late_days',
      'lateDays',
      'delay_days',
      'delayDays',
      'hari_telat_haid',
      'telat_haid_hari',
    ]) {
      final dynamic raw = data[key];
      if (raw is int && raw >= 0) return raw;
      if (raw is double && raw >= 0) return raw.round();
      if (raw is String) {
        final match = RegExp(r'\d+').firstMatch(raw);
        if (match != null) {
          final parsed = int.tryParse(match.group(0)!);
          if (parsed != null && parsed >= 0) return parsed;
        }
      }
    }
    return null;
  }

  static List<String> _extractSymptomsFromData(Map<String, dynamic>? data) {
    if (data == null) return const <String>[];
    final List<String> results = <String>[];
    for (final String key in <String>[
      'symptoms',
      'gejala',
      'recurring_symptoms',
      'selectedSymptoms',
      'keluhan',
    ]) {
      final dynamic raw = data[key];
      if (raw is List) {
        for (final dynamic item in raw) {
          final String? text = item?.toString().trim();
          if (text != null && text.isNotEmpty && !results.contains(text)) {
            results.add(text);
          }
        }
      } else if (raw is String && raw.trim().isNotEmpty) {
        for (final String part in raw.split(',')) {
          final String text = part.trim();
          if (text.isNotEmpty && !results.contains(text)) {
            results.add(text);
          }
        }
      }
    }
    return results;
  }

  static List<SymptomPatternItem> _buildTopThreeSymptoms(
    List<String> extracted,
  ) {
    final List<SymptomPatternItem> defaults = <SymptomPatternItem>[
      const SymptomPatternItem(
        symptomName: 'Kram Perut Bawah',
        occurrenceCount: 5,
        typicalTiming:
            'Biasanya dirasakan 1–2 hari sebelum haid hingga hari ke-1 sampai ke-3 menstruasi.',
        causeExplanation:
            'Dipicu pelepasan prostaglandin yang membuat otot rahim berkontraksi untuk meluruhkan lapisan dinding rahim.',
        practicalSolution:
            'Kompres hangat di perut bagian bawah, minum air hangat, lakukan peregangan ringan, dan batasi kafein menjelang haid.',
      ),
      const SymptomPatternItem(
        symptomName: 'Kelelahan & Mudah Mengantuk',
        occurrenceCount: 4,
        typicalTiming:
            'Sering muncul pada fase luteal akhir (menjelang haid) dan 1–2 hari awal menstruasi.',
        causeExplanation:
            'Terkait penurunan kadar hormon estrogen dan progesteron serta potensi berkurangnya zat besi saat aliran darah haid cukup banyak.',
        practicalSolution:
            'Jaga waktu tidur 7–8 jam, penuhi asupan makanan kaya zat besi dan protein, serta selingi aktivitas padat dengan istirahat singkat.',
      ),
      const SymptomPatternItem(
        symptomName: 'Perubahan Suasana Hati (Mood Swing)',
        occurrenceCount: 4,
        typicalTiming:
            'Paling sering terasa pada fase luteal (sekitar 4–7 hari sebelum tanggal prediksi haid berikutnya).',
        causeExplanation:
            'Berkaitan dengan fluktuasi hormon reproduksi yang memengaruhi aktivitas neurotransmitter serotonin di otak.',
        practicalSolution:
            'Latihan napas dalam atau jalan kaki santai, kurangi gula berlebih, dan beri ruang waktu istirahat mental saat fase pramenstruasi.',
      ),
    ];

    if (extracted.isEmpty) return defaults;

    return List<SymptomPatternItem>.generate(3, (int index) {
      if (index < extracted.length) {
        final String name = extracted[index];
        final SymptomPatternItem base = defaults[index];
        return SymptomPatternItem(
          symptomName: name,
          occurrenceCount: math.max(2, 5 - index),
          typicalTiming: base.typicalTiming,
          causeExplanation:
              'Keluhan "$name" umumnya berkaitan dengan perubahan dinamika hormon sepanjang siklus menstruasi atau respons tubuh terhadap kelelahan dan stres.',
          practicalSolution: base.practicalSolution,
        );
      }
      return defaults[index];
    });
  }
}