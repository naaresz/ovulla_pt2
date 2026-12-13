import 'package:flutter/material.dart';
import 'package:ovulla/features/onboarding/presentation/screens/welcome_screen.dart';
import 'auth_shell.dart';


// Import firebase auth jika sudah pakai firebase:
// import 'package:firebase_auth/firebase_auth.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final emailController = TextEditingController();
  bool isLoading = false;

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  void _snack(String message) => ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(behavior: SnackBarBehavior.floating, content: Text(message)),
  );

  Future<void> _resetPassword() async {
    final email = emailController.text.trim();
    if (email.isEmpty) {
      _snack('Silakan masukkan email terlebih dahulu!');
      return;
    }

    setState(() => isLoading = true);
    try {
      // await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
      // Simulasi sukses (hapus jika sudah pakai firebase sungguhan):
      await Future.delayed(const Duration(seconds: 2));
      if (!mounted) return;

      await showDialog<void>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          backgroundColor: Colors.white,
          title: Text('Berhasil!', style: appFont(22, FontWeight.w800)),
          content: Text(
            'Link reset password telah dikirim ke email:\n$email',
            style: appFont(14, FontWeight.w500),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(
                'OK',
                style: appFont(14, FontWeight.w800, AppColors.blue),
              ),
            ),
          ],
        ),
      );
      if (mounted) Navigator.pop(context); // Kembali ke Login
    } catch (e) {
      if (mounted) _snack('Terjadi kesalahan: $e');
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthShell(
      title: 'Lupa kata sandi',
      subtitle:
          'Masukkan emailmu dan kami akan mengirimkan tautan untuk mengatur ulang kata sandi.',
      children: [
        AuthField(
          label: 'Email',
          hint: 'Masukkan alamat email',
          icon: Icons.mail_outline_rounded,
          controller: emailController,
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 8),
        PrimaryButton(
          label: 'Send Reset Link',
          onPressed: _resetPassword,
          loading: isLoading,
        ),
        const SizedBox(height: 12),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(
            'Kembali ke halaman masuk',
            style: appFont(13.5, FontWeight.w700, AppColors.blue),
          ),
        ),
      ],
    );
  }
}