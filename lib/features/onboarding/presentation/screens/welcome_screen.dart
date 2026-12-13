import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const navy = Color(0xFF22283A);
  static const blue = Color(0xFF3F6390);
  static const sky = Color(0xFF7FB2E5);
  static const ice = Color(0xFFBADCFF);
}

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _float = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 3),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.of(context).disableAnimations) {
      _float.stop();
    } else if (!_float.isAnimating) {
      _float.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _float.dispose();
    super.dispose();
  }

  void _open(String route) => Navigator.pushNamed(context, route);

  TextStyle _font(double size, FontWeight weight, Color color) =>
      GoogleFonts.plusJakartaSans(
          fontSize: size, fontWeight: weight, color: color);

  @override
  Widget build(BuildContext context) {
    const soft = Color(0xCCDCEBFF);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.navy,
        body: CustomPaint(
          painter: SkyPainter(),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(26, 20, 26, 16),
              child: Column(
                children: [
                  Text('Ovulla',
                      style: _font(22, FontWeight.w800, Colors.white)),
                  const SizedBox(height: 16),

                  // Kartu siklus melayang di atas awan.
                  Expanded(
                    child: FittedBox(
                      child: SizedBox(
                        width: 390,
                        height: 480,
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Positioned(
                              top: -200,
                              left: 0,
                              width: 390,
                              height: 800,
                              child: CustomPaint(painter: CloudPainter()),
                            ),
                            Positioned(
                              top: 20,
                              left: 85,
                              child: AnimatedBuilder(
                                animation: _float,
                                child: const _CycleCard(),
                                builder: (_, child) {
                                  final t = Curves.easeInOut
                                      .transform(_float.value);
                                  return Transform.translate(
                                    offset: Offset(0, -10 * t),
                                    child: Transform.rotate(
                                      angle: 0.28 - 0.03 * t,
                                      child: child,
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text.rich(
                      const TextSpan(
                        text: 'Kenali ',
                        children: [
                          TextSpan(
                            text: 'siklusmu',
                            style: TextStyle(color: AppColors.ice),
                          ),
                          TextSpan(text: ',\ndengan lebih tenang.'),
                        ],
                      ),
                      textAlign: TextAlign.center,
                      style: _font(32, FontWeight.w800, Colors.white)
                          .copyWith(height: 1.18, letterSpacing: -0.6),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Ovulla membantu memantau siklus dan masa suburmu, tanpa perlu menebak-nebak lagi.',
                    textAlign: TextAlign.center,
                    style: _font(14, FontWeight.w500, soft)
                        .copyWith(height: 1.55),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () => _open('register'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.ice,
                        foregroundColor: AppColors.navy,
                        elevation: 0,
                        shape: const StadiumBorder(),
                      ),
                      child: Text('Mulai sekarang',
                          style: _font(
                              15.5, FontWeight.w800, AppColors.navy)),
                    ),
                  ),
                  const SizedBox(height: 4),
                  TextButton(
                    onPressed: () => _open('login'),
                    child: Text.rich(
                      TextSpan(
                        text: 'Sudah punya akun? ',
                        style: _font(14, FontWeight.w600, soft),
                        children: [
                          TextSpan(
                            text: 'Masuk',
                            style: _font(14, FontWeight.w800, Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CycleCard extends StatelessWidget {
  const _CycleCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      height: 330,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white.withValues(alpha: 0.35)),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.ice, AppColors.sky, AppColors.blue],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.sky.withValues(alpha: 0.45),
            blurRadius: 40,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'ovulla',
            style: TextStyle(
              color: AppColors.navy,
              fontSize: 26,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),
          const Spacer(),
          Center(
            child: CustomPaint(
              painter: _RingPainter(),
              child: const SizedBox(
                width: 160,
                height: 160,
                child: Center(
                  child: Text.rich(
                    TextSpan(
                      text: '14\n',
                      style: TextStyle(
                          fontSize: 42, fontWeight: FontWeight.w800),
                      children: [
                        TextSpan(
                          text: 'hari ovulasi',
                          style: TextStyle(
                              fontSize: 12, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, height: 1.1),
                  ),
                ),
              ),
            ),
          ),
          const Spacer(),
          const Text(
            'Kartu siklusku',
            style: TextStyle(color: Colors.white, fontSize: 13),
          ),
        ],
      ),
    );
  }
}

/// Cincin siklus 28 hari: menstruasi (1–5), masa subur (10–15), ovulasi (14).
class _RingPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.width / 2 - 8;

    for (var day = 1; day <= 28; day++) {
      final a = -math.pi / 2 + (day - 1) * 2 * math.pi / 28;
      final p = center + Offset(math.cos(a), math.sin(a)) * radius;
      final color = day <= 5
          ? AppColors.navy
          : (day >= 10 && day <= 15)
          ? Colors.white
          : Colors.white.withValues(alpha: 0.35);

      if (day == 14) {
        canvas.drawCircle(p, 9, Paint()..color = AppColors.navy);
      }
      canvas.drawCircle(p, day == 14 ? 5 : 5.5, Paint()..color = color);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class SkyPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.blue, Color(0xFF334A6E), AppColors.navy],
          stops: [0, 0.5, 1],
        ).createShader(rect),
    );

    // Sorot lampu dari atas.
    final beam = Path()
      ..moveTo(size.width * 0.38, -20)
      ..lineTo(size.width * 0.62, -20)
      ..lineTo(size.width * 0.9, size.height * 0.5)
      ..lineTo(size.width * 0.1, size.height * 0.5)
      ..close();
    canvas.drawPath(
      beam,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.center,
          colors: [
            AppColors.ice.withValues(alpha: 0.35),
            AppColors.ice.withValues(alpha: 0),
          ],
        ).createShader(rect)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 30),
    );

    // Bintang.
    final random = math.Random(7);
    final star = Paint()..color = Colors.white.withValues(alpha: 0.35);
    for (var i = 0; i < 60; i++) {
      canvas.drawCircle(
        Offset(random.nextDouble() * size.width,
            random.nextDouble() * size.height * 0.7),
        random.nextDouble() * 1.2 + 0.3,
        star,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Awan lembut berlapis, digambar langsung tanpa aset.
class CloudPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    void cloud(Rect r, double opacity) {
      final w = r.width;
      final h = r.height;
      Rect puff(double x, double y, double radius) => Rect.fromCircle(
        center: Offset(r.left + w * x, r.top + h * y),
        radius: h * radius,
      );

      final path = Path()
        ..addOval(puff(0.22, 0.62, 0.30))
        ..addOval(puff(0.43, 0.42, 0.42))
        ..addOval(puff(0.66, 0.50, 0.36))
        ..addOval(puff(0.82, 0.67, 0.26))
        ..addRRect(
          RRect.fromLTRBR(
            r.left,
            r.top + h * 0.55,
            r.right,
            r.bottom,
            Radius.circular(h * 0.23),
          ),
        );

      canvas.drawPath(
        path,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white.withValues(alpha: opacity),
              AppColors.sky.withValues(alpha: opacity * 0.55),
            ],
          ).createShader(r)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2),
      );
    }

    // Belakang (lebih transparan) lalu depan.
    cloud(const Rect.fromLTWH(-30, 505, 170, 105), 0.45);
    cloud(const Rect.fromLTWH(260, 520, 170, 100), 0.45);
    cloud(const Rect.fromLTWH(65, 535, 260, 130), 0.95);
    cloud(const Rect.fromLTWH(-45, 590, 180, 90), 0.75);
    cloud(const Rect.fromLTWH(255, 595, 180, 90), 0.75);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}