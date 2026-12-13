import 'package:ovulla/core/enums/app_mode.dart';

class ArticleItem {
  final String title;
  final String content;
  final String imageAsset;
  final String category;

  const ArticleItem({
    required this.title,
    required this.content,
    required this.imageAsset,
    required this.category,
  });
}

class ArticleRepository {
  static const Map<AppMode, Map<String, List<ArticleItem>>> _articlesByMode = {
    AppMode.menstruasi: {
      'Wawasan Siklus & Menstruasi': [
        ArticleItem(
          title: 'Mengenal 4 Fase Siklus Menstruasi',
          content:
              'Siklus menstruasi terdiri dari fase menstruasi, fase folikuler, ovulasi, dan fase luteal. Memahami tiap fase membantu kamu membaca perubahan energi, suasana hati, serta jadwal haid dan masa subur dengan lebih tenang.',
          imageAsset: 'assets/image/fase.jpg',
          category: 'Siklus',
        ),
        ArticleItem(
          title: 'Apa Itu Ovulasi & Cara Kerjanya?',
          content:
              'Ovulasi adalah proses pelepasan sel telur matang dari ovarium yang umumnya terjadi sekitar 12–16 hari sebelum haid berikutnya. Mengenali tanda tubuh saat ovulasi membantu memahami ritme siklus bulananmu.',
          imageAsset: 'assets/image/ovulasi.jpg',
          category: 'Ovulasi',
        ),
        ArticleItem(
          title: 'Apa yang Terjadi Saat Fase Menstruasi?',
          content:
              'Pada fase menstruasi, lapisan dinding rahim meluruh ketika tidak terjadi pembuahan. Kompres hangat, istirahat cukup, dan asupan zat besi membantu tubuh tetap nyaman selama masa haid.',
          imageAsset: 'assets/image/mens.jpg',
          category: 'Menstruasi',
        ),
      ],
    },
    AppMode.promil: {
      'Persiapan Kehamilan (Promil)': [
        ArticleItem(
          title: 'Mengenal Masa Subur & Jendela Fertilitas',
          content:
              'Masa subur mencakup hari-hari menjelang ovulasi hingga hari ovulasi itu sendiri. Memahami pola siklus membantu merencanakan waktu yang lebih tepat dalam program kehamilan.',
          imageAsset: 'assets/image/hamil.jpg',
          category: 'Masa Subur',
        ),
        ArticleItem(
          title: 'Hormon Utama & Kesiapan Tubuh',
          content:
              'Keseimbangan hormon reproduksi seperti FSH, LH, estrogen, dan progesteron berperan penting dalam pematangan sel telur dan kesiapan rahim. Pola tidur, nutrisi, dan pengelolaan stres ikut mendukung keseimbangan ini.',
          imageAsset: 'assets/image/ovulasi.jpg',
          category: 'Hormon',
        ),
      ],
    },
    AppMode.pencegahan: {
      'Pencegahan Kehamilan': [
        ArticleItem(
          title: 'Mengenal Metode Kontrasepsi',
          content:
              'Setiap metode kontrasepsi memiliki cara kerja, tingkat efektivitas, dan kecocokan yang berbeda bagi tiap individu. Diskusikan pilihan yang paling sesuai dengan kondisi kesehatan dan kenyamananmu.',
          imageAsset: 'assets/image/kontrasepsi.jpg',
          category: 'Kontrasepsi',
        ),
        ArticleItem(
          title: 'Memahami Masa Subur dalam Pencegahan',
          content:
              'Mengetahui cara kerja siklus dan masa subur membantu kamu lebih sadar terhadap perubahan tubuh serta pentingnya konsistensi penggunaan metode pencegahan yang dipilih.',
          imageAsset: 'assets/image/fase.jpg',
          category: 'Edukasi Siklus',
        ),
      ],
    },
  };

  static Map<String, List<ArticleItem>> sectionsForMode(AppMode mode) {
    return _articlesByMode[mode] ??
        _articlesByMode[AppMode.menstruasi] ??
        const {};
  }

  static List<ArticleItem> flatListForMode(AppMode mode) {
    final sections = sectionsForMode(mode);
    final List<ArticleItem> result = [];
    for (final list in sections.values) {
      result.addAll(list);
    }
    return result;
  }
}