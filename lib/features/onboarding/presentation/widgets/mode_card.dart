import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

enum ModeIllustrationType { love, sun, moon }

class ModeCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final ModeIllustrationType illustrationType;
  final List<Color> gradientColors;
  final Color glowColor;
  final Color accentTextColor;
  final bool isSelected;
  final bool isAnySelected;
  final VoidCallback onTap;

  const ModeCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.illustrationType,
    required this.gradientColors,
    required this.glowColor,
    required this.accentTextColor,
    required this.isSelected,
    required this.isAnySelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final double cardOpacity = (isAnySelected && !isSelected) ? 0.45 : 1.0;

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 250),
      opacity: cardOpacity,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 132,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: gradientColors,
            ),
            border: isSelected
                ? Border.all(color: Colors.white, width: 2.5)
                : Border.all(
                    color: Colors.white.withValues(alpha: 0.45),
                    width: 1.2,
                  ),
            boxShadow: [
              BoxShadow(
                color: gradientColors.last.withValues(
                  alpha: isSelected ? 0.36 : 0.18,
                ),
                blurRadius: isSelected ? 18 : 12,
                offset: const Offset(0, 7),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(26),
            child: Stack(
              children: [
                // Ilustrasi gradasi lembut di sisi kanan seperti Foto 2 & Foto 3
                Positioned(
                  right: -14,
                  bottom: -14,
                  child: SizedBox(
                    width: 148,
                    height: 148,
                    child: CustomPaint(
                      painter: _ModeIllustrationPainter(
                        type: illustrationType,
                        primaryColor: gradientColors.first,
                        secondaryColor: gradientColors.last,
                        highlightColor: glowColor,
                      ),
                    ),
                  ),
                ),

                // Konten teks di sisi kiri
                Padding(
                  padding: const EdgeInsets.fromLTRB(22, 18, 132, 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (isSelected)
                        Container(
                          margin: const EdgeInsets.only(bottom: 6),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.92),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.check_circle_rounded,
                                size: 13,
                                color: accentTextColor,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                'Dipilih',
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w700,
                                  color: accentTextColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 19,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        subtitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Colors.white.withValues(alpha: 0.94),
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ModeIllustrationPainter extends CustomPainter {
  final ModeIllustrationType type;
  final Color primaryColor;
  final Color secondaryColor;
  final Color highlightColor;

  _ModeIllustrationPainter({
    required this.type,
    required this.primaryColor,
    required this.secondaryColor,
    required this.highlightColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Rect rect = Offset.zero & size;

    switch (type) {
      case ModeIllustrationType.love:
        _drawHeart(canvas, size, rect);
        break;
      case ModeIllustrationType.sun:
        _drawSun(canvas, size, rect);
        break;
      case ModeIllustrationType.moon:
        _drawMoon(canvas, size, rect);
        break;
    }
  }

  void _drawHeart(Canvas canvas, Size size, Rect rect) {
    final double w = size.width;
    final double h = size.height;

    final Path path = Path();
    path.moveTo(w * 0.52, h * 0.86);
    path.cubicTo(
      w * 0.14,
      h * 0.62,
      w * 0.06,
      h * 0.30,
      w * 0.28,
      h * 0.20,
    );
    path.cubicTo(
      w * 0.41,
      h * 0.14,
      w * 0.50,
      h * 0.23,
      w * 0.52,
      h * 0.31,
    );
    path.cubicTo(
      w * 0.54,
      h * 0.23,
      w * 0.65,
      h * 0.14,
      w * 0.79,
      h * 0.20,
    );
    path.cubicTo(
      w * 1.02,
      h * 0.30,
      w * 0.92,
      h * 0.62,
      w * 0.52,
      h * 0.86,
    );
    path.close();

    final Paint fillPaint = Paint()
      ..shader = RadialGradient(
        center: const Alignment(0.2, -0.35),
        radius: 0.95,
        colors: [
          highlightColor,
          primaryColor.withValues(alpha: 0.9),
          secondaryColor.withValues(alpha: 0.55),
        ],
      ).createShader(rect);

    canvas.drawPath(path, fillPaint);
  }

  void _drawSun(Canvas canvas, Size size, Rect rect) {
    final Offset center = Offset(size.width * 0.56, size.height * 0.56);
    final double outerRadius = size.width * 0.46;
    final double innerRadius = size.width * 0.31;
    const int rays = 10;

    final Path path = Path();
    for (int i = 0; i < rays * 2; i++) {
      final double angle = (i * math.pi / rays) - (math.pi / 2);
      final double r = i.isEven ? outerRadius : innerRadius;
      final double x = center.dx + r * math.cos(angle);
      final double y = center.dy + r * math.sin(angle);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();

    final Paint paint = Paint()
      ..shader = RadialGradient(
        center: const Alignment(0.1, -0.2),
        radius: 0.9,
        colors: [
          highlightColor,
          primaryColor.withValues(alpha: 0.92),
          secondaryColor.withValues(alpha: 0.6),
        ],
      ).createShader(rect);

    canvas.drawPath(path, paint);
  }

  void _drawMoon(Canvas canvas, Size size, Rect rect) {
    final Rect outerCircle = Rect.fromCircle(
      center: Offset(size.width * 0.58, size.height * 0.52),
      radius: size.width * 0.38,
    );
    final Rect innerCircle = Rect.fromCircle(
      center: Offset(size.width * 0.74, size.height * 0.44),
      radius: size.width * 0.31,
    );

    final Path outerPath = Path()..addOval(outerCircle);
    final Path innerPath = Path()..addOval(innerCircle);
    final Path crescent = Path.combine(
      PathOperation.difference,
      outerPath,
      innerPath,
    );

    final Paint paint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          highlightColor,
          primaryColor.withValues(alpha: 0.88),
          secondaryColor.withValues(alpha: 0.65),
        ],
      ).createShader(rect);

    canvas.drawPath(crescent, paint);
  }

  @override
  bool shouldRepaint(covariant _ModeIllustrationPainter oldDelegate) {
    return oldDelegate.type != type ||
        oldDelegate.primaryColor != primaryColor ||
        oldDelegate.secondaryColor != secondaryColor ||
        oldDelegate.highlightColor != highlightColor;
  }
}