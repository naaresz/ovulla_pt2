import 'package:ovulla/features/menstruation/pcos_screening/models/pcos_question.dart';
import 'package:ovulla/features/menstruation/pcos_screening/models/pcos_screening_result.dart';

class PcosScreeningData {
  static const String medicalDisclaimer =
      'Pengingat penting: Hasil skrining ini hanya bersifat edukasi awal dan bukan pengganti diagnosis medis, pemeriksaan darah/hormon, maupun USG dari dokter.';

  static const List<PcosQuestion> questions = [
    PcosQuestion(
      id: 'cycle_regularity',
      category: 'Siklus Menstruasi',
      question: 'Bagaimana pola siklus menstruasimu dalam 6 bulan terakhir?',
      options: [
        PcosOption(
          label: 'Teratur (jarak haid konsisten antara 21–35 hari)',
          score: 0,
        ),
        PcosOption(
          label: 'Kadang maju/mundur beberapa hari saja',
          score: 1,
        ),
        PcosOption(
          label: 'Sering tidak teratur, jarak > 35 hari, atau sering lewat',
          score: 3,
        ),
      ],
    ),
    PcosQuestion(
      id: 'ovulation_sign',
      category: 'Ovulasi & Kesuburan',
      question: 'Apakah kamu kesulitan mengenali masa subur atau hasil tes LH sering tidak jelas?',
      options: [
        PcosOption(
          label: 'Tanda masa subur cukup jelas / belum pernah memantau',
          score: 0,
        ),
        PcosOption(
          label: 'Kadang sulit diprediksi',
          score: 1,
        ),
        PcosOption(
          label: 'Sering tidak terdeteksi atau siklus ovulasi terasa jarang',
          score: 2,
        ),
      ],
    ),
    PcosQuestion(
      id: 'hair_growth',
      category: 'Tanda Hormon Androgen',
      question: 'Apakah tumbuh rambut lebih tebal/kasar di area seperti dagu, bibir atas, dada, atau perut bawah?',
      options: [
        PcosOption(
          label: 'Tidak ada',
          score: 0,
        ),
        PcosOption(
          label: 'Sedikit / hanya sesekali',
          score: 1,
        ),
        PcosOption(
          label: 'Ya, cukup terlihat dan berulang',
          score: 3,
        ),
      ],
    ),
    PcosQuestion(
      id: 'acne_skin',
      category: 'Kulit & Rambut',
      question: 'Apakah kamu mengalami jerawat membandel (terutama di rahang/dagu) atau rambut rontok menipis?',
      options: [
        PcosOption(
          label: 'Tidak / hanya saat menjelang haid ringan',
          score: 0,
        ),
        PcosOption(
          label: 'Kadang muncul dan cukup mengganggu',
          score: 1,
        ),
        PcosOption(
          label: 'Sering muncul / persisten atau kerontokan cukup banyak',
          score: 2,
        ),
      ],
    ),
    PcosQuestion(
      id: 'weight_metabolic',
      category: 'Metabolisme',
      question: 'Apakah berat badan terasa mudah naik, sulit turun, atau sering lemas setelah makan manis?',
      options: [
        PcosOption(
          label: 'Tidak mengalami keluhan tersebut',
          score: 0,
        ),
        PcosOption(
          label: 'Kadang terasa',
          score: 1,
        ),
        PcosOption(
          label: 'Ya, cukup sering dirasakan',
          score: 2,
        ),
      ],
    ),
  ];

  static int get maxScore => questions.fold<int>(
        0,
        (sum, q) =>
            sum + q.options.map((o) => o.score).reduce((a, b) => a > b ? a : b),
      );

  static PcosScreeningResult evaluate(Map<String, int> selectedScores) {
    final totalScore = selectedScores.values.fold<int>(0, (a, b) => a + b);

    if (totalScore >= 7) {
      return PcosScreeningResult(
        riskLevel: PcosRiskLevel.tinggi,
        totalScore: totalScore,
        maxScore: maxScore,
        headline: 'Indikasi Risiko PCOS Cukup Tinggi',
        summary:
            'Beberapa jawabanmu mengarah pada pola siklus atau tanda hormonal yang umum ditemui pada kondisi PCOS.',
        nextSteps: [
          'Jadwalkan konsultasi ke dokter spesialis kandungan (Sp.OG) untuk evaluasi menyeluruh.',
          'Catat tanggal haid, durasi, serta gejala harian selama 2–3 siklus ke depan sebagai bahan diskusi dokter.',
          'Tanyakan kemungkinan pemeriksaan pendukung yang relevan (seperti USG transvaginal atau cek hormon/gula darah sesuai anjuran dokter).',
          'Terapkan pola tidur cukup, makan seimbang tinggi serat & protein, serta olahraga rutin ringan-sedang.',
        ],
        disclaimer: medicalDisclaimer,
      );
    }

    if (totalScore >= 3) {
      return PcosScreeningResult(
        riskLevel: PcosRiskLevel.sedang,
        totalScore: totalScore,
        maxScore: maxScore,
        headline: 'Indikasi Risiko PCOS Menengah',
        summary:
            'Terdapat beberapa tanda ringan hingga sedang yang bisa dipengaruhi variasi siklus, stres, gaya hidup, atau ketidakseimbangan hormon.',
        nextSteps: [
          'Pantau konsistensi siklus haid dan gejala tubuhmu dalam beberapa bulan ke depan.',
          'Jaga rutinitas tidur, kelola stres, dan kurangi konsumsi gula berlebih.',
          'Pertimbangkan berkonsultasi ke dokter bila siklus makin tidak teratur atau keluhan bertambah.',
        ],
        disclaimer: medicalDisclaimer,
      );
    }

    return PcosScreeningResult(
      riskLevel: PcosRiskLevel.rendah,
      totalScore: totalScore,
      maxScore: maxScore,
      headline: 'Indikasi Risiko PCOS Rendah',
      summary:
          'Berdasarkan jawabanmu saat ini, tanda-tanda yang mengarah ke PCOS tergolong rendah.',
      nextSteps: [
        'Pertahankan kebiasaan sehat seperti tidur cukup, gizi seimbang, dan aktivitas fisik teratur.',
        'Tetap catat siklus menstruasi dan perubahan tubuhmu secara rutin.',
        'Segera periksa ke dokter jika di kemudian hari muncul perubahan siklus yang mencolok atau keluhan baru.',
      ],
      disclaimer: medicalDisclaimer,
    );
  }
}