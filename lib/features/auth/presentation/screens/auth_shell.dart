import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ovulla/features/onboarding/presentation/screens/welcome_screen.dart';

TextStyle appFont(double size, FontWeight weight, [Color? color]) =>
    GoogleFonts.plusJakartaSans(
      fontSize: size,
      fontWeight: weight,
      color: color ?? AppColors.navy,
    );

/// Latar welcome screen + card putih yang muncul dari bawah.
class AuthShell extends StatelessWidget {
  const AuthShell({
    super.key,
    required this.title,
    required this.subtitle,
    required this.children,
  });

  final String title;
  final String subtitle;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final keyboardOpen = media.viewInsets.bottom > 0;
    final header = keyboardOpen ? 56.0 : 140.0;
    final animation =
        ModalRoute.of(context)?.animation ?? kAlwaysCompleteAnimation;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.navy,
        body: CustomPaint(
          painter: SkyPainter(),
          child: Stack(
            children: [
              Positioned(
                top: media.padding.top + header - 590,
                left: 0,
                right: 0,
                height: 800,
                child: Center(
                  child: SizedBox(
                    width: 390,
                    height: 800,
                    child: CustomPaint(painter: CloudPainter()),
                  ),
                ),
              ),
              Column(
                children: [
                  SizedBox(height: media.padding.top),
                  SizedBox(
                    height: header,
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: SizedBox(
                        height: 56,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Text(
                              'Ovulla',
                              style: appFont(22, FontWeight.w800, Colors.white),
                            ),
                            Positioned(
                              left: 12,
                              child: IconButton(
                                tooltip: 'Kembali',
                                onPressed: () => Navigator.maybePop(context),
                                icon: const Icon(
                                  Icons.arrow_back_ios_new_rounded,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: SlideTransition(
                      position: animation.drive(
                        Tween(
                          begin: const Offset(0, 1),
                          end: Offset.zero,
                        ).chain(CurveTween(curve: Curves.easeOutCubic)),
                      ),
                      child: Material(
                        color: Colors.white,
                        clipBehavior: Clip.antiAlias,
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(40),
                        ),
                        child: SizedBox(
                          width: double.infinity,
                          child: SingleChildScrollView(
                            padding: EdgeInsets.fromLTRB(
                              26,
                              30,
                              26,
                              24 + media.padding.bottom,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Text(
                                  title,
                                  textAlign: TextAlign.center,
                                  style: appFont(27, FontWeight.w800),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  subtitle,
                                  textAlign: TextAlign.center,
                                  style: appFont(
                                    13,
                                    FontWeight.w500,
                                    AppColors.blue,
                                  ).copyWith(height: 1.5),
                                ),
                                const SizedBox(height: 24),
                                ...children,
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AuthField extends StatefulWidget {
  const AuthField({
    super.key,
    required this.label,
    required this.hint,
    required this.icon,
    required this.controller,
    this.isPassword = false,
    this.keyboardType,
    this.capitalization = TextCapitalization.none,
  });

  final String label, hint;
  final IconData icon;
  final TextEditingController controller;
  final bool isPassword;
  final TextInputType? keyboardType;
  final TextCapitalization capitalization;

  @override
  State<AuthField> createState() => _AuthFieldState();
}

class _AuthFieldState extends State<AuthField> {
  bool _hidden = true;

  OutlineInputBorder _border(Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(20),
    borderSide: BorderSide(color: color, width: 1.5),
  );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.label, style: appFont(13.5, FontWeight.w800)),
          const SizedBox(height: 8),
          TextField(
            controller: widget.controller,
            obscureText: widget.isPassword && _hidden,
            keyboardType: widget.keyboardType,
            textCapitalization: widget.capitalization,
            style: appFont(14, FontWeight.w600),
            decoration: InputDecoration(
              hintText: widget.hint,
              hintStyle: appFont(13.5, FontWeight.w500, const Color(0xFF7D8799)),
              prefixIcon: Icon(widget.icon, color: AppColors.blue),
              suffixIcon: widget.isPassword
                  ? IconButton(
                      tooltip: _hidden ? 'Tampilkan' : 'Sembunyikan',
                      color: AppColors.blue,
                      icon: Icon(
                        _hidden
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                      ),
                      onPressed: () => setState(() => _hidden = !_hidden),
                    )
                  : null,
              filled: true,
              fillColor: const Color(0xFFF1F7FF),
              enabledBorder: _border(AppColors.ice),
              focusedBorder: _border(AppColors.blue),
            ),
          ),
        ],
      ),
    );
  }
}

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.loading = false,
  });

  final String label;
  final VoidCallback onPressed;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: ElevatedButton(
        onPressed: loading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.blue,
          elevation: 0,
          shape: const StadiumBorder(),
        ),
        child: loading
            ? const SizedBox.square(
                dimension: 22,
                child: CircularProgressIndicator(strokeWidth: 2.4),
              )
            : Text(label, style: appFont(15.5, FontWeight.w800, Colors.white)),
      ),
    );
  }
}

/// Garis "atau" + tombol Google.
class GoogleSection extends StatelessWidget {
  const GoogleSection({super.key, required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final line = Expanded(child: Divider(color: AppColors.ice));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 16),
        Row(
          children: [
            line,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text('atau', style: appFont(13, FontWeight.w600)),
            ),
            line,
          ],
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 50,
          child: OutlinedButton.icon(
            onPressed: onPressed,
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: AppColors.sky, width: 1.5),
              shape: const StadiumBorder(),
            ),
            icon: Image.asset(
              'assets/image/google.webp',
              width: 20,
              height: 20,
              errorBuilder: (_, _, _) => Icon(
                Icons.g_mobiledata_rounded,
                color: AppColors.navy,
              ),
            ),
            label: Text(label, style: appFont(14.5, FontWeight.w700)),
          ),
        ),
      ],
    );
  }
}

class FooterLink extends StatelessWidget {
  const FooterLink({
    super.key,
    required this.question,
    required this.action,
    required this.onTap,
  });

  final String question, action;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      child: Text.rich(
        TextSpan(
          text: question,
          style: appFont(14, FontWeight.w600),
          children: [
            TextSpan(
              text: action,
              style: appFont(14, FontWeight.w800, AppColors.blue),
            ),
          ],
        ),
      ),
    );
  }
}