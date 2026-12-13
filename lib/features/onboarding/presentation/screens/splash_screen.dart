import 'dart:async';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleXAnimation;

  @override
  void initState() {
    super.initState();

    // Durasi animasi splash screen (1.5 detik)
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    // Animasi teks bergerak dari bawah ke tengah/posisi pas
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0.0, 1.5), // Mulai dari bawah
      end: Offset.zero, // Berhenti di posisi normal tengah
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    ));

    // Animasi kemunculan (Fade In)
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    // Animasi samping-sampingnya "membuka" (Skala horizontal dari 0.2 ke 1.0 agar terasa melebar dari tengah)
    _scaleXAnimation = Tween<double>(begin: 0.2, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );

    // Jalankan animasi
    _controller.forward();

    // Timer setelah 3 detik, otomatis pindah ke Welcome Screen
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, "welcome");
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF042553), // Background gelap senada
      body: Center(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: ScaleTransition(
              scale: _scaleXAnimation,
              child: const Text(
                "Ovulla",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 52, // Ukuran teks dibuat lebih besar agar estetik sebagai pusat perhatian
                  fontWeight: FontWeight.bold,
                  letterSpacing: 4.0, // Spasi huruf renggang agar terlihat elegan
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}