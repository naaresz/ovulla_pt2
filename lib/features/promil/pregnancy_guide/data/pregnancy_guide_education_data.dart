import 'package:ovulla/features/promil/pregnancy_guide/models/pregnancy_guide_topic.dart';

class PregnancyGuideEducationData {
  static PregnancyGuideEducation getByType(PregnancyGuideTopicType type) {
    switch (type) {
      case PregnancyGuideTopicType.saranHariIni:
        return const PregnancyGuideEducation(
          type: PregnancyGuideTopicType.saranHariIni,
          title: 'Tentang Saran Harian Promil',
          subtitle: 'Panduan langkah kecil harian berdasarkan fase siklusmu.',
          whatIsIt:
              'Saran harian promil adalah ringkasan tindakan praktis yang disesuaikan dengan posisi hari siklusmu saat ini—mulai dari pencatatan suhu basal tubuh (BBT), pengamatan lendir serviks, hingga waktu tes hormon.',
          functions: [
            'Membantu mengenali tanda alami tubuh menjelang dan sesudah ovulasi.',
            'Memastikan kebiasaan pendukung promil dilakukan tepat pada waktunya.',
            'Mengurangi kebingungan tentang apa yang perlu dipantau setiap hari.',
          ],
          importanceLevel:
              'Cukup penting sebagai panduan ritme harian agar tanda-tanda kesuburan tubuh lebih mudah terbaca.',
          isItMandatory:
              'Tidak wajib dilakukan semua sekaligus; cukup pilih indikator yang paling nyaman seperti mencatat lendir serviks atau suhu pagi.',
          bestTimeAndTips:
              'Jika mengukur suhu basal tubuh, lakukan pagi hari sebelum beranjak dari tempat tidur dan setelah tidur minimal 3–4 jam.',
        );

      case PregnancyGuideTopicType.berhubungan:
        return const PregnancyGuideEducation(
          type: PregnancyGuideTopicType.berhubungan,
          title: 'Tentang Jadwal Berhubungan',
          subtitle: 'Memaksimalkan peluang pembuahan di masa subur.',
          whatIsIt:
              'Jadwal berhubungan pada program kehamilan berfokus pada jendela subur (fertile window), yaitu sekitar 5 hari sebelum ovulasi hingga 1 hari setelah ovulasi.',
          functions: [
            'Memastikan sel sperma sudah berada di saluran tuba saat sel telur dilepaskan.',
            'Meningkatkan peluang pertemuan sel sperma dan sel telur secara alami.',
            'Membantu pasangan mengatur frekuensi hubungan tanpa tekanan berlebih.',
          ],
          importanceLevel:
              'Sangat penting karena pembuahan hanya dapat terjadi pada rentang waktu singkat di sekitar ovulasi.',
          isItMandatory:
              'Sangat dianjurkan untuk diupayakan pada rentang tanggal masa subur, terutama saat hasil tes LH mulai positif.',
          bestTimeAndTips:
              'Berhubungan setiap 1–2 hari sekali di masa subur sudah memberikan peluang tertinggi tanpa menurunkan kualitas sperma.',
        );

      case PregnancyGuideTopicType.tesLh:
        return const PregnancyGuideEducation(
          type: PregnancyGuideTopicType.tesLh,
          title: 'Tentang Tes LH (Ovulation Test)',
          subtitle: 'Mendeteksi lonjakan hormon pemicu pelepasan sel telur.',
          whatIsIt:
              'Tes LH (Luteinizing Hormone) adalah alat uji strip urine untuk mendeteksi lonjakan hormon LH yang terjadi sekitar 24–36 jam sebelum ovarium melepaskan sel telur (ovulasi).',
          functions: [
            'Memberi sinyal paling akurat kapan ovulasi akan segera terjadi.',
            'Membantu menentukan 1–2 hari terbaik untuk berhubungan intim.',
            'Sangat membantu bagi pemilik siklus haid yang panjang atau sedikit bergeser.',
          ],
          importanceLevel:
              'Sangat membantu dan tinggi akurasinya untuk memetakan waktu ovulasi dibandingkan hanya mengandalkan hitungan kalender.',
          isItMandatory:
              'Tidak wajib secara medis, namun sangat direkomendasikan bagi pasangan yang ingin menargetkan waktu ovulasi dengan lebih presisi.',
          bestTimeAndTips:
              'Gunakan urine antara pukul 10.00–20.00 di jam yang konsisten setiap hari. Kurangi asupan cairan sekitar 2 jam sebelum tes agar urine tidak terlalu encer.',
        );

      case PregnancyGuideTopicType.tesHcg:
        return const PregnancyGuideEducation(
          type: PregnancyGuideTopicType.tesHcg,
          title: 'Tentang Tes hCG (Test Pack)',
          subtitle: 'Mendeteksi hormon kehamilan setelah implantasi.',
          whatIsIt:
              'Tes hCG (Human Chorionic Gonadotropin) adalah alat uji kehamilan yang mendeteksi hormon hCG dalam urine. Hormon ini mulai diproduksi setelah sel telur yang dibuahi menempel di dinding rahim (implantasi).',
          functions: [
            'Mendeteksi awal terjadinya kehamilan secara mandiri di rumah.',
            'Menjadi langkah awal sebelum pemeriksaan USG dan konsultasi ke dokter kandungan.',
            'Menghindari hasil negatif palsu akibat pengujian yang terlalu dini.',
          ],
          importanceLevel:
              'Penting sebagai langkah konfirmasi awal saat menstruasi terlambat datang.',
          isItMandatory:
              'Diperlukan apabila siklus haid sudah melewati tanggal perkiraan menstruasi berikutnya untuk memastikan status kehamilan.',
          bestTimeAndTips:
              'Lakukan tes pada hari pertama telat haid menggunakan urine pertama di pagi hari karena kadar hCG paling pekat setelah tidur malam.',
        );
    }
  }
}