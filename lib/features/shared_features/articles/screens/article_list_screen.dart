import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ovulla/core/enums/app_mode.dart';
import 'package:ovulla/features/shared_features/articles/data/article_data.dart';
import 'package:ovulla/features/shared_features/articles/screens/article_detail_screen.dart';

/// Card yang dipasang di bagian paling bawah home_screen (3 mode).
/// Tampilan: pill indicator kiri + judul "Wawasan untuk anda" + arrow kanan ke ArtikelPage,
/// serta daftar kartu horizontal yang membuka ArtikelDetailPage saat diklik.
class WawasanUntukAndaCard extends StatelessWidget {
  final AppMode mode;

  const WawasanUntukAndaCard({super.key, required this.mode});

  static const Color _cardWhite = Color(0xFFFFFFFF);
  static const Color _textBlack = Color(0xFF111111);
  static const Color _ultraSoftDivider = Color(0xFFF1F4F9);
  static const Color _pillPurple = Color(0xFF8B5CF6);

  void _goToDetail(BuildContext context, ArticleItem item) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ArtikelDetailPage(
          judul: item.title,
          isi: item.content,
          gambar: item.imageAsset,
        ),
      ),
    );
  }

  void _goToArticleList(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ArtikelPage(mode: mode)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<ArticleItem> items = ArticleRepository.flatListForMode(mode);

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: _cardWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _ultraSoftDivider, width: 1),
        boxShadow: [
          BoxShadow(
            color: _textBlack.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: indikator pill + judul "Wawasan untuk anda" + arrow ke kanan
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: InkWell(
              borderRadius: BorderRadius.circular(10),
              onTap: () => _goToArticleList(context),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(
                  children: [
                    Container(
                      width: 5,
                      height: 18,
                      decoration: BoxDecoration(
                        color: _pillPurple,
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                    const SizedBox(width: 10),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 14),

          // Kartu artikel horizontal sesuai tampilan gambar
          SizedBox(
            height: 212,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: items.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final ArticleItem item = items[index];
                final Color fallbackBg = index.isEven
                    ? const Color(0xFFDCEAFB)
                    : const Color(0xFFF3DEC0);

                return GestureDetector(
                  onTap: () => _goToDetail(context, item),
                  child: Container(
                    width: 170,
                    decoration: BoxDecoration(
                      color: fallbackBg,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: _textBlack.withValues(alpha: 0.06),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(
                          item.imageAsset,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            color: fallbackBg,
                            alignment: Alignment.center,
                            child: Icon(
                              Icons.auto_stories_rounded,
                              size: 44,
                              color: _textBlack.withValues(alpha: 0.22),
                            ),
                          ),
                        ),
                        Positioned.fill(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                stops: const [0.35, 1.0],
                                colors: [
                                  Colors.transparent,
                                  Colors.black.withValues(alpha: 0.75),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          left: 12,
                          right: 12,
                          bottom: 12,
                          child: Text(
                            item.title,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 14,
                              height: 1.25,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// Halaman kumpulan artikel ketika arrow di kanan "Wawasan untuk anda" ditekan.
class ArtikelPage extends StatelessWidget {
  final AppMode mode;

  const ArtikelPage({super.key, required this.mode});

  @override
  Widget build(BuildContext context) {
    final Map<String, List<ArticleItem>> artikelMode =
        ArticleRepository.sectionsForMode(mode);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // HEADER
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: Color(0xFFD74782),
                      size: 22,
                    ),
                  ),
                  const Text(
                    'Artikel',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const Icon(
                    Icons.nightlight_round,
                    color: Color(0xFFD74782),
                    size: 24,
                  ),
                ],
              ),
            ),

            // DAFTAR BAGIAN ARTIKEL
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),
                children: [
                  for (final judulBagian in artikelMode.keys) ...[
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 16, 24, 12),
                      child: Text(
                        judulBagian,
                        style: const TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 212,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        physics: const BouncingScrollPhysics(),
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        itemCount: artikelMode[judulBagian]!.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 12),
                        itemBuilder: (context, index) {
                          final ArticleItem artikel =
                              artikelMode[judulBagian]![index];
                          final Color fallbackBg = index.isEven
                              ? const Color(0xFFDCEAFB)
                              : const Color(0xFFF3DEC0);

                          return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => ArtikelDetailPage(
                                    judul: artikel.title,
                                    isi: artikel.content,
                                    gambar: artikel.imageAsset,
                                  ),
                                ),
                              );
                            },
                            child: Container(
                              width: 170,
                              decoration: BoxDecoration(
                                color: fallbackBg,
                                borderRadius: BorderRadius.circular(18),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.08),
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              clipBehavior: Clip.antiAlias,
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  Image.asset(
                                    artikel.imageAsset,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) => Container(
                                      color: fallbackBg,
                                      alignment: Alignment.center,
                                      child: Icon(
                                        Icons.auto_stories_rounded,
                                        size: 44,
                                        color: const Color(0xFF111111)
                                            .withValues(alpha: 0.22),
                                      ),
                                    ),
                                  ),
                                  Positioned.fill(
                                    child: DecoratedBox(
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          begin: Alignment.topCenter,
                                          end: Alignment.bottomCenter,
                                          stops: const [0.35, 1.0],
                                          colors: [
                                            Colors.transparent,
                                            Colors.black.withValues(
                                              alpha: 0.75,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    left: 12,
                                    right: 12,
                                    bottom: 12,
                                    child: Text(
                                      artikel.title,
                                      maxLines: 3,
                                      overflow: TextOverflow.ellipsis,
                                      style: GoogleFonts.plusJakartaSans(
                                        fontSize: 14,
                                        height: 1.25,
                                        fontWeight: FontWeight.w800,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
