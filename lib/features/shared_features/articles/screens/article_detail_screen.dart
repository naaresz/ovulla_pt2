import 'package:flutter/material.dart';

class ArtikelDetailPage extends StatelessWidget {
  final String judul;
  final String isi;
  final String gambar;

  const ArtikelDetailPage({
    super.key,
    required this.judul,
    required this.isi,
    required this.gambar,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Tombol kembali
              Padding(
                padding: const EdgeInsets.only(left: 16, top: 8),
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.arrow_back_ios,
                        size: 20,
                        color: Color(0xFFD74782),
                      ),
                      Text(
                        'Back',
                        style: TextStyle(
                          fontSize: 18,
                          color: Color(0xFFD74782),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Gambar artikel
              Container(
                width: double.infinity,
                height: 200,
                margin: const EdgeInsets.all(24),
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: const Color(0xFFF3E4F8),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Image.asset(
                  gambar,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const Center(
                    child: Icon(
                      Icons.auto_stories_rounded,
                      size: 48,
                      color: Color(0xFFD74782),
                    ),
                  ),
                ),
              ),

              // Judul
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  judul,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Isi artikel
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  isi,
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}