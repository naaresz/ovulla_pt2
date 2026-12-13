import 'package:flutter/material.dart';
import 'package:ovulla/features/onboarding/presentation/screens/welcome_screen.dart';
import 'auth_shell.dart';


class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool rememberMe = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthShell(
      title: 'Selamat Datang!',
      subtitle: 'Masuk untuk mengetahui siklusmu.',
      children: [
        AuthField(
          label: 'Email',
          hint: 'Masukkan alamat email',
          icon: Icons.mail_outline_rounded,
          controller: emailController,
          keyboardType: TextInputType.emailAddress,
        ),
        AuthField(
          label: 'Password',
          hint: 'Masukkan kata sandi',
          icon: Icons.lock_outline_rounded,
          controller: passwordController,
          isPassword: true,
        ),
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Checkbox(
                  value: rememberMe,
                  activeColor: AppColors.blue,
                  onChanged: (v) => setState(() => rememberMe = v ?? false),
                ),
                Text('Remember Me', style: appFont(13, FontWeight.w700)),
              ],
            ),
            TextButton(
              onPressed: () =>
                  Navigator.pushNamed(context, 'forgot-password'),
              child: Text(
                'Forgot Password',
                style: appFont(13, FontWeight.w700, AppColors.blue),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        PrimaryButton(
          label: 'Login',
          onPressed: () =>
              Navigator.pushReplacementNamed(context, 'mode-selection'),
        ),
        GoogleSection(
          label: 'Masuk dengan Google',
          onPressed: () {
            // Tambahkan logika Google Sign-In di sini
          },
        ),
        const SizedBox(height: 10),
        FooterLink(
          question: 'Belum punya akun? ',
          action: 'Daftar',
          onTap: () => Navigator.pushReplacementNamed(context, 'register'),
        ),
      ],
    );
  }
}